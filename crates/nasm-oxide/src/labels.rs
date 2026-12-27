//! Labels.

use crate::budget::Meter;
use crate::bytes::{at, bfmt};
use crate::error::{ERR_HERE, ERR_NO_SEVERITY, ERR_NONFATAL, ERR_UNDEAD, ERR_WARNING, Halt};
use crate::exprlib::NO_SEG;
use crate::generated::directives::Directive;
use crate::generated::warnings::{WARN_LABEL_REDEF, WARN_LABEL_REDEF_LATE};
use crate::output::{Backend, Symbol, SymbolKind};
use crate::session::{Core, Pass};
use crate::srcfile::SrcLocation;
use std::collections::HashMap;

/// Text that is added to the names of labels in the output.
#[derive(Default)]
pub(crate) struct Mangle {
    pub(crate) gprefix: Option<Vec<u8>>,
    pub(crate) gsuffix: Option<Vec<u8>>,
    pub(crate) lprefix: Option<Vec<u8>>,
    pub(crate) lsuffix: Option<Vec<u8>>,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) enum LabelType {
    #[default]
    Local,
    Static,
    Global,
    Extern,
    /// Goes into the output even if nothing refers to it.
    Required,
    Common,
    /// Special symbols such as `..start`.
    Special,
    /// Special symbols that the output format defines.
    Backend,
}

impl LabelType {
    fn name(self) -> &'static str {
        match self {
            LabelType::Local => "local",
            LabelType::Static => "static",
            LabelType::Global => "global",
            LabelType::Extern => "extern",
            LabelType::Required => "required",
            LabelType::Common => "common",
            LabelType::Special => "special",
            LabelType::Backend => "output format special",
        }
    }

    pub(crate) fn is_extern(self) -> bool {
        matches!(self, LabelType::Extern | LabelType::Required)
    }

    fn is_global(self) -> bool {
        matches!(self, LabelType::Global | LabelType::Common)
    }
}

#[derive(Default)]
struct Label {
    name: Vec<u8>,
    kind: LabelType,
    segment: i32,
    /// The output format uses it.
    subsection: i32,
    offset: i64,
    size: i64,
    /// The pass that saw the definition plus one, or zero.
    defined: i64,
    /// The last pass that saw a reference, plus one.
    lastref: i64,
    /// The name in the output and the type that it was made for.
    mangled: Option<(LabelType, Vec<u8>)>,
    special: Option<Vec<u8>>,
    /// Where the definition is.
    place: SrcLocation,
}

#[derive(Default)]
pub(crate) struct Labels {
    pub(crate) mangle: Mangle,
    numbers: HashMap<Vec<u8>, usize>,
    list: Vec<Label>,
    /// The label that names with a leading dot belong to.
    previous: Vec<u8>,
}

fn is_local(name: &[u8], tasm: bool) -> bool {
    if at(name, 0) == b'.' {
        at(name, 1) != b'.'
    } else {
        tasm && name.starts_with(b"@@")
    }
}

fn is_magic(name: &[u8]) -> bool {
    name.starts_with(b"..") && at(name, 2) != b'@'
}

/// Whether later names with a leading dot belong to this label.
fn sets_previous(name: &[u8], tasm: bool) -> bool {
    at(name, 0) != b'.' && !(tasm && name.starts_with(b"@@"))
}

impl Labels {
    pub(crate) fn set_mangle(&mut self, how: Directive, what: &[u8]) {
        let mangle = &mut self.mangle;
        let place = match how {
            Directive::D_PREFIX | Directive::D_GPREFIX => &mut mangle.gprefix,
            Directive::D_SUFFIX
            | Directive::D_GSUFFIX
            | Directive::D_POSTFIX
            | Directive::D_GPOSTFIX => &mut mangle.gsuffix,
            Directive::D_LPREFIX => &mut mangle.lprefix,
            Directive::D_LSUFFIX | Directive::D_LPOSTFIX => &mut mangle.lsuffix,
            _ => return,
        };
        // The first one stays.
        place.get_or_insert_with(|| what.to_vec());
    }

    /// What comes before a name with a leading dot.
    pub(crate) fn local_scope(&self, name: &[u8], tasm: bool) -> &[u8] {
        if is_local(name, tasm) {
            &self.previous
        } else {
            b""
        }
    }

    fn find(&self, name: &[u8], tasm: bool) -> Option<usize> {
        if is_local(name, tasm) {
            return self.numbers.get(&bfmt!(self.previous, name)).copied();
        }
        self.numbers.get(name).copied()
    }

    /// The label and whether it is new.
    fn find_or_create(&mut self, name: &[u8], tasm: bool) -> (usize, bool) {
        if let Some(number) = self.find(name, tasm) {
            return (number, false);
        }
        let name = bfmt!(self.local_scope(name, tasm), name);
        let number = self.list.len();
        self.numbers.insert(name.clone(), number);
        self.list.push(Label {
            name,
            subsection: NO_SEG,
            ..Label::default()
        });
        (number, true)
    }
}

impl Label {
    /// The name in the output.
    fn mangle(&mut self, mangle: &Mangle, meter: &mut Meter) -> &[u8] {
        let kind = self.kind;
        if self.mangled.as_ref().is_none_or(|(old, _)| *old != kind) {
            let (prefix, suffix) = match kind {
                LabelType::Global | LabelType::Static | LabelType::Extern | LabelType::Required => {
                    (&mangle.gprefix, &mangle.gsuffix)
                }
                LabelType::Backend | LabelType::Special => (&None, &None),
                LabelType::Local | LabelType::Common => (&mangle.lprefix, &mangle.lsuffix),
            };
            let prefix = prefix.as_deref().unwrap_or_default();
            let suffix = suffix.as_deref().unwrap_or_default();
            let name = bfmt!(prefix, self.name, suffix);
            // The output formats have copies of the name. Its own length is counted already.
            let counted = self.name.len().max(self.mangled_name().len());
            let added = name.len().saturating_sub(counted);
            meter.keep(added.saturating_mul(6));
            self.mangled = Some((kind, name));
        }
        self.mangled_name()
    }

    fn mangled_name(&self) -> &[u8] {
        self.mangled.as_ref().map_or(b"", |(_, name)| name)
    }
}

impl Core<'_> {
    /// Counts the memory of a new label. The backends have the name too.
    fn count_label(&mut self, number: usize, created: bool) {
        if created {
            if let Some(label) = self.labels.list.get(number) {
                self.meter.keep(label.name.len().saturating_mul(4));
                self.meter.keep(400);
            }
        }
    }

    /// The type, the segment and the offset of a defined label.
    pub(crate) fn lookup_label(&mut self, name: &[u8]) -> Option<(LabelType, i32, i64)> {
        let number = self.labels.find(name, self.cmd.tasm)?;
        let lpass = self.pass_count().wrapping_add(1);
        let label = self.labels.list.get_mut(number)?;
        if label.defined == 0 {
            return None;
        }
        label.lastref = lpass;
        Some((label.kind, label.segment, label.offset))
    }

    /// Changes the special text of a label as the scanner did. The next declaration is compared
    /// with this text. Returns the text if it is another one.
    fn update_special(&mut self, number: usize) -> Option<Vec<u8>> {
        let (length, end) = self.scanned.take()?;
        let special = self.labels.list.get_mut(number)?.special.as_mut()?;
        special.truncate(special.len().saturating_sub(length));
        special.extend_from_slice(&end);
        Some(special.clone())
    }

    /// The same for a string that the scanner has read in this text after the size.
    pub(crate) fn update_label_text(&mut self, place: usize) {
        let Some((number, start)) = self.scan.label else {
            return;
        };
        let label = self.labels.list.get_mut(number);
        if let Some(special) = label.and_then(|label| label.special.as_mut()) {
            // The text ends after the first string, so the later ones do not change it.
            if place < special.len().saturating_sub(start) {
                special.truncate(start);
                special.extend_from_slice(self.scan.text(0));
            }
        }
    }

    /// Tells the output format about a label.
    fn out_symdef(&mut self, be: &mut dyn Backend, number: usize) -> Result<(), Halt> {
        let pass_count = self.pass_count();
        let Labels { mangle, list, .. } = &mut self.labels;
        let Some(label) = list.get_mut(number) else {
            return Ok(());
        };
        if self.pass == Pass::Final {
            let named = matches!(
                label.kind,
                LabelType::Global | LabelType::Required | LabelType::Common
            );
            if let Some(special) = label.special.clone().filter(|_| named) {
                let length = special.len();
                let symbol = Symbol {
                    name: label.mangled_name().to_vec(),
                    segment: 0,
                    offset: 0,
                    kind: SymbolKind::Fixup,
                    special: Some(special),
                };
                be.symdef(self, &symbol)?;
                self.update_special(number);
                // The rest of the line is read from the place after the size.
                if let Some(size) = self.scan.size.take() {
                    self.scan.label = Some((number, length.saturating_sub(size)));
                }
            }
            return Ok(());
        }
        if self.pass != Pass::Stab && label.kind != LabelType::Backend {
            return Ok(());
        }
        let (kind, offset) = match label.kind {
            LabelType::Extern if label.lastref < pass_count => return Ok(()),
            LabelType::Extern | LabelType::Global | LabelType::Required => {
                (SymbolKind::Global, label.offset)
            }
            LabelType::Common => (SymbolKind::Common, label.size),
            _ => (SymbolKind::Local, label.offset),
        };
        if label.kind == LabelType::Extern {
            label.kind = LabelType::Required;
        }
        let symbol = Symbol {
            name: label.mangle(mangle, &mut self.meter).to_vec(),
            segment: label.segment,
            offset,
            kind,
            special: label.special.clone(),
        };
        let place = label.offset;
        let hidden = matches!(label.kind, LabelType::Special | LabelType::Backend);
        be.symdef(self, &symbol)?;
        let changed = self.update_special(number);
        if self.debug.on && !hidden {
            let symbol = Symbol {
                offset: place,
                special: changed.or(symbol.special),
                ..symbol
            };
            be.debug_deflabel(self, &symbol)?;
        }
        Ok(())
    }

    /// Lets the output format move a label at the current place to another segment.
    fn handle_herelabel(
        &mut self,
        be: &mut dyn Backend,
        number: usize,
        segment: &mut i32,
        offset: &mut i64,
    ) {
        let here = &self.location;
        if here.segment == NO_SEG || here.segment != *segment || here.offset != *offset {
            return;
        }
        let Some(label) = self.labels.list.get(number) else {
            return;
        };
        let (kind, mut subsection) = (label.kind, label.subsection);
        let name = if self.cmd.ofmt.traces {
            label.mangled_name().to_vec()
        } else {
            Vec::new()
        };
        let (new, copy_offset) = be.herelabel(self, &name, kind, *segment, &mut subsection);
        if let Some(label) = self.labels.list.get_mut(number) {
            label.subsection = subsection;
        }
        if new == *segment {
            return;
        }
        *segment = new;
        let start = self.switch_segment(new);
        if copy_offset {
            self.location.offset = *offset;
        } else {
            *offset = start;
        }
    }

    /// Sets the type of a label. Returns whether the label may be defined now.
    pub(crate) fn declare_label(
        &mut self,
        name: &[u8],
        kind: LabelType,
        special: Option<&[u8]>,
    ) -> Result<bool, Halt> {
        let special = special.filter(|text| !text.is_empty());
        let (number, created) = self.labels.find_or_create(name, self.cmd.tasm);
        if let Some(special) = special {
            if let Some(label) = self.labels.list.get(number) {
                if label.special.is_none() {
                    self.meter.keep(special.len().saturating_mul(2));
                }
            }
        }
        self.count_label(number, created);
        let Some(label) = self.labels.list.get_mut(number) else {
            return Ok(false);
        };
        if self.pass < Pass::Stab && label.kind == LabelType::Local {
            label.kind = if kind.is_extern() && label.defined != 0 {
                LabelType::Global
            } else {
                kind
            };
        }
        let old = label.kind;
        if old == kind || old == LabelType::Extern && kind == LabelType::Required {
            label.kind = kind;
            if let Some(special) = special {
                match &label.special {
                    None => label.special = Some(special.to_vec()),
                    Some(old) if !old.eq_ignore_ascii_case(special) => {
                        let msg = bfmt!(
                            "symbol `",
                            label.name,
                            "' has inconsistent attributes `",
                            old,
                            "' and `",
                            special,
                            "'"
                        );
                        self.nonfatal(msg)?;
                    }
                    Some(_) => {}
                }
            }
            return Ok(true);
        }
        if old.is_extern() && kind.is_global() {
            label.kind = kind;
            label.defined = 0;
            if let Some(special) = special {
                let counted = label.special.as_ref().map_or(special.len(), Vec::len);
                let added = special.len().saturating_sub(counted);
                self.meter.keep(added.saturating_mul(2));
                label.special = Some(special.to_vec());
            }
            return Ok(true);
        }
        if kind.is_extern() && (old.is_global() || old.is_extern()) {
            if label.special.is_none() {
                label.special = special.map(<[u8]>::to_vec);
            }
            return Ok(false);
        }
        let msg = bfmt!(
            "symbol `",
            label.name,
            "' declared both as ",
            old.name(),
            " and ",
            kind.name()
        );
        self.nonfatal(msg)?;
        Ok(false)
    }

    /// Defines a label. The segment is zero for labels from other files. With `normal`, names
    /// with a leading dot belong to this label from now on.
    pub(crate) fn define_label(
        &mut self,
        be: &mut dyn Backend,
        name: &[u8],
        mut segment: i32,
        mut offset: i64,
        normal: bool,
    ) -> Result<(), Halt> {
        let lpass = self.pass_count().wrapping_add(1);
        let tasm = self.cmd.tasm;
        let (number, created) = self.labels.find_or_create(name, tasm);
        self.count_label(number, created);
        let Labels { mangle, list, .. } = &mut self.labels;
        let Some(label) = list.get_mut(number) else {
            return Ok(());
        };
        let mut lastdef = label.defined;
        if segment != 0 {
            if label.kind.is_extern() {
                label.kind = LabelType::Global;
                lastdef = 0;
            }
        } else if label.segment != 0 {
            segment = label.segment;
        }
        let known = lastdef != 0 || label.kind == LabelType::Backend;
        if known {
            label.mangle(mangle, &mut self.meter);
        }
        if segment == 0 {
            segment = self.seg_alloc();
        }
        if known {
            self.handle_herelabel(be, number, &mut segment, &mut offset);
        }

        let Labels { list, previous, .. } = &mut self.labels;
        let Some(label) = list.get_mut(number) else {
            return Ok(());
        };
        if is_magic(name) && label.kind == LabelType::Local {
            label.kind = LabelType::Special;
        }
        if normal && sets_previous(name, tasm) {
            previous.clone_from(&label.name);
        }
        let mut size = 0;
        if label.kind == LabelType::Common {
            size = offset;
            offset = 0;
        }

        // Anything other than a new offset.
        let large = created || lastdef == 0 || label.segment != segment || label.size != size;
        let changed = large || label.offset != offset;
        let old_offset = label.offset;
        let old_place = label.place;
        let special = label.kind == LabelType::Special;
        let quoted = bfmt!("label `", label.name, "'");
        self.global_offset_changed = self.global_offset_changed.wrapping_add(u64::from(changed));
        if lastdef == lpass {
            let note = if changed {
                self.nonfatal(bfmt!(quoted, " inconsistently redefined"))?;
                ERR_NONFATAL
            } else {
                let msg = bfmt!("info: ", quoted, " redefined to an identical value");
                self.warn(WARN_LABEL_REDEF, msg)?;
                ERR_WARNING | WARN_LABEL_REDEF
            };
            let place = self.src.place();
            self.src.update(old_place);
            let msg = bfmt!("info: ", quoted, " originally defined");
            self.error(note | ERR_HERE | ERR_NO_SEVERITY, msg)?;
            self.src.update(place);
        } else if changed && self.pass == Pass::Final && !special {
            if large {
                let how = if created { "defined" } else { "changed" };
                let msg = bfmt!(quoted, " ", how, " during code generation");
                self.warn(WARN_LABEL_REDEF_LATE | ERR_UNDEAD, msg)?;
            } else {
                let offsets = format!(" (offset 0x{old_offset:x} -> 0x{offset:x})");
                let msg = bfmt!(quoted, " changed during code generation", offsets.as_str());
                self.warn(WARN_LABEL_REDEF_LATE, msg)?;
            }
        }

        let place = self.src.place();
        let Some(label) = self.labels.list.get_mut(number) else {
            return Ok(());
        };
        label.segment = segment;
        label.offset = offset;
        label.size = size;
        label.defined = lpass;
        if changed || lastdef != lpass {
            label.place = place;
        }
        if lastdef != lpass {
            self.out_symdef(be, number)?;
        }
        Ok(())
    }

    /// Defines a special symbol of the output format.
    pub(crate) fn backend_label(
        &mut self,
        be: &mut dyn Backend,
        name: &[u8],
        segment: i32,
        offset: i64,
    ) -> Result<(), Halt> {
        if self.declare_label(name, LabelType::Backend, None)? {
            self.define_label(be, name, segment, offset, false)?;
        }
        Ok(())
    }
}
