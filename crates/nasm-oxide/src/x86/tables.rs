//! Access to the tables of instructions, keywords and registers.

use crate::generated::disasm::MAPS;
use crate::generated::iflags::{IF_ANY, IF_CPU_FIELD, IF_FIELD_COUNT};
use crate::generated::keywords::KEYWORDS;
use crate::generated::opcodes::{I_DB, I_INCBIN, I_RESB};
use crate::generated::registers::REGISTERS;
use crate::generated::tables::{DECOFLAGS, OPFLAGS};
use crate::token::{R_ZERO, TOKEN_ID, TOKEN_INSN};
use crate::x86::opflags::is_class;

pub(crate) const MAX_OPERANDS: usize = 5;

static COMMANDS: &[u8] = include_bytes!("../generated/commands.bin");
static TEMPLATES: &[u8] = include_bytes!("../generated/templates.bin");
static OPERANDS: &[u8] = include_bytes!("../generated/operands.bin");
static BYTECODES: &[u8] = include_bytes!("../generated/bytecodes.bin");
static IFLAGS: &[u8] = include_bytes!("../generated/iflags.bin");
static DISASM: &[u8] = include_bytes!("../generated/disasm.bin");
static NAMES: &[u8] = include_bytes!("../generated/names.bin");
static NAME_OFFSETS: &[u8] = include_bytes!("../generated/name_offsets.bin");
static NAME_ORDER: &[u8] = include_bytes!("../generated/name_order.bin");

/// The number of an instruction. Data such as `DB` and `RESB` are instructions too.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) struct Opcode(pub(crate) u16);

/// The line has no instruction.
pub(crate) const I_NONE: Opcode = Opcode(u16::MAX);

impl Opcode {
    /// The name in lower case.
    pub(crate) fn name(self) -> &'static [u8] {
        let (offsets, _) = NAME_OFFSETS.as_chunks::<2>();
        offsets
            .get(usize::from(self.0))
            .and_then(|offset| NAMES.get(usize::from(u16::from_le_bytes(*offset))..))
            .and_then(|rest| rest.split_first())
            .and_then(|(length, rest)| rest.get(..usize::from(*length)))
            .unwrap_or_default()
    }

    /// `DB`, `DW` and the others that write data.
    pub(crate) fn is_db(self) -> bool {
        self >= I_DB && self < I_RESB
    }

    /// `RESB`, `RESW` and the others that reserve space.
    pub(crate) fn is_resb(self) -> bool {
        self >= I_RESB && self < I_INCBIN
    }

    /// The templates in the order in which the original tries them.
    pub(crate) fn templates(self) -> impl ExactSizeIterator<Item = Template> {
        let (commands, _) = COMMANDS.as_chunks::<4>();
        let [first, count] = match commands.get(usize::from(self.0)) {
            Some([a, b, c, d]) => [u16::from_le_bytes([*a, *b]), u16::from_le_bytes([*c, *d])],
            None => [0, 0],
        };
        let (templates, _) = TEMPLATES.as_chunks::<12>();
        templates
            .get(usize::from(first)..)
            .and_then(|rest| rest.get(..usize::from(count)))
            .unwrap_or_default()
            .iter()
            .map(Template::decode)
    }
}

/// The templates that the disassembler tries for the first byte of an opcode in a map.
pub(crate) fn disasm_templates(map: u32, byte: u8) -> impl Iterator<Item = (Opcode, Template)> {
    let (words, _) = DISASM.as_chunks::<2>();
    let word = |index: usize| words.get(index).map_or(0, |word| u16::from_le_bytes(*word));
    let map = if map < MAPS as u32 {
        map as usize
    } else {
        MAPS
    };
    let list = match (map < MAPS).then(|| usize::from(word(map))) {
        Some(start @ 1..) => usize::from(word(start.wrapping_add(usize::from(byte)))),
        _ => 0,
    };
    let count = if list == 0 { 0 } else { word(list) };
    let (pairs, _) = words
        .get(list.wrapping_add(1)..)
        .unwrap_or_default()
        .as_chunks::<2>();
    let (templates, _) = TEMPLATES.as_chunks::<12>();
    let pairs = pairs.get(..usize::from(count)).unwrap_or_default();
    pairs.iter().filter_map(|[opcode, template]| {
        let template = templates.get(usize::from(u16::from_le_bytes(*template)))?;
        Some((
            Opcode(u16::from_le_bytes(*opcode)),
            Template::decode(template),
        ))
    })
}

/// The flags of a template, one bit for each `IF_` number.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) struct Iflags(pub(crate) [u32; IF_FIELD_COUNT]);

impl Iflags {
    pub(crate) fn has(&self, flag: u32) -> bool {
        self.0
            .get((flag / 32) as usize)
            .is_some_and(|field| field & (1 << (flag % 32)) != 0)
    }

    pub(crate) fn set(&mut self, flag: u32, on: bool) {
        let bit = 1 << (flag % 32);
        if let Some(field) = self.0.get_mut((flag / 32) as usize) {
            *field = if on { *field | bit } else { *field & !bit };
        }
    }

    /// The level of the processor, as a number that only compares.
    pub(crate) fn cpu_level(&self) -> u32 {
        const LEVELS: u32 = (2 << (IF_ANY % 32)) - 1;
        self.0.get(IF_CPU_FIELD).copied().unwrap_or(0) & LEVELS
    }

    /// Whether the level of the processor is at least this one.
    pub(crate) fn cpu_level_ok(&self, level: u32) -> bool {
        self.cpu_level() >= 1 << (level % 32)
    }

    fn numbered(number: u16) -> Iflags {
        let (words, _) = IFLAGS.as_chunks::<4>();
        let (sets, _) = words.as_chunks::<IF_FIELD_COUNT>();
        match sets.get(usize::from(number)) {
            Some(set) => Iflags(set.map(u32::from_le_bytes)),
            None => Iflags::default(),
        }
    }
}

/// One form of an instruction.
#[derive(Clone, Debug)]
pub(crate) struct Template {
    /// Number of operands.
    pub(crate) operands: u8,
    /// Flags of the operands.
    pub(crate) opd: [u64; MAX_OPERANDS],
    /// Decorators of the operands.
    pub(crate) deco: [u16; MAX_OPERANDS],
    /// The program that writes the instruction. It ends with a zero, and the slice goes on
    /// to the end of the table.
    pub(crate) code: &'static [u8],
    pub(crate) flags: Iflags,
    /// The line of the preprocessed list of instructions, printed by `-LX`.
    pub(crate) xda_line: u16,
}

impl Template {
    fn decode(bytes: &[u8; 12]) -> Template {
        let [n0, n1, o0, o1, c0, c1, c2, c3, f0, f1, x0, x1] = *bytes;
        let (sets, _) = OPERANDS.as_chunks::<{ 2 * MAX_OPERANDS }>();
        let set = sets.get(usize::from(u16::from_le_bytes([o0, o1])));
        let [a, b, c, d, e, da, db, dc, dd, de] = set.copied().unwrap_or_default();
        let code = u32::from_le_bytes([c0, c1, c2, c3]) as usize;
        Template {
            operands: u16::from_le_bytes([n0, n1]) as u8,
            opd: [a, b, c, d, e].map(|n| OPFLAGS.get(usize::from(n)).copied().unwrap_or(0)),
            deco: [da, db, dc, dd, de].map(|n| DECOFLAGS.get(usize::from(n)).copied().unwrap_or(0)),
            code: BYTECODES.get(code..).unwrap_or_default(),
            flags: Iflags::numbered(u16::from_le_bytes([f0, f1])),
            xda_line: u16::from_le_bytes([x0, x1]),
        }
    }
}

/// What the scanner knows about a word.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct Keyword {
    pub(crate) kind: i32,
    /// A second number, such as the place of a prefix.
    pub(crate) second: u32,
    pub(crate) flags: u32,
    pub(crate) number: i32,
}

/// Looks up a word in lower case. Unknown words are identifiers.
pub(crate) fn find_keyword(word: &[u8]) -> Keyword {
    let found = KEYWORDS
        .binary_search_by(|(name, ..)| name.as_bytes().cmp(word))
        .ok()
        .and_then(|index| KEYWORDS.get(index));
    if let Some((_, kind, second, flags, number)) = found {
        return Keyword {
            kind: *kind,
            second: *second,
            flags: *flags,
            number: *number,
        };
    }
    let (order, _) = NAME_ORDER.as_chunks::<2>();
    let opcode = |entry: &[u8; 2]| Opcode(u16::from_le_bytes(*entry));
    let found = order
        .binary_search_by(|entry| opcode(entry).name().cmp(word))
        .ok()
        .and_then(|index| order.get(index));
    let (kind, number) = match found {
        Some(entry) => (TOKEN_INSN, i32::from(opcode(entry).0)),
        None => (TOKEN_ID, 0),
    };
    Keyword {
        kind,
        second: 0,
        flags: 0,
        number,
    }
}

fn register(number: i32) -> Option<&'static (&'static str, u64, u8)> {
    let index = usize::try_from(number).ok()?.checked_sub(1)?;
    REGISTERS.get(index)
}

pub(crate) fn is_register(number: i32) -> bool {
    register(number).is_some()
}

/// The name of a register in lower case.
pub(crate) fn register_name(number: i32) -> Option<&'static str> {
    register(number).map(|(name, ..)| *name)
}

/// The operand flags of a register, zero for a number that is not a register.
pub(crate) fn register_flags(number: i32) -> u64 {
    register(number).map_or(0, |(_, flags, _)| *flags)
}

/// The number of a register in the encoding of an instruction.
pub(crate) fn register_value(number: i32) -> Option<u8> {
    register(number).map(|(_, _, value)| *value)
}

pub(crate) fn is_register_class(class: u64, number: i32) -> bool {
    number > R_ZERO && is_register(number) && is_class(class, register_flags(number))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::generated::iflags::*;
    use crate::generated::keywords::MAX_KEYWORD;
    use crate::generated::registers::*;
    use crate::generated::tables as size;
    use crate::token::*;
    use crate::x86::opflags::*;

    fn opcode(name: &str) -> Opcode {
        let keyword = find_keyword(name.as_bytes());
        assert_eq!(keyword.kind, TOKEN_INSN, "{name}");
        Opcode(u16::try_from(keyword.number).unwrap())
    }

    #[test]
    fn sizes() {
        // Counted in the output of the scripts of NASM 3.02.
        assert_eq!(size::INSTRUCTIONS, 2640);
        assert_eq!(size::TEMPLATES, 12320);
        assert_eq!(size::BYTECODES, 73487);
        assert_eq!(size::FLAG_SETS, 655);
        assert_eq!(COMMANDS.len(), size::INSTRUCTIONS * 4);
        assert_eq!(TEMPLATES.len(), size::TEMPLATES * 12);
        assert_eq!(BYTECODES.len(), size::BYTECODES);
        assert_eq!(IFLAGS.len(), size::FLAG_SETS * 4 * IF_FIELD_COUNT);
        assert_eq!(OPERANDS.len(), size::OPERAND_SETS * 2 * MAX_OPERANDS);
        assert_eq!(NAME_OFFSETS.len(), size::INSTRUCTIONS * 2);
        assert_eq!(NAME_ORDER.len(), size::INSTRUCTIONS * 2);
    }

    #[test]
    fn every_instruction() {
        let mut templates = 0;
        for number in 0..size::INSTRUCTIONS {
            let opcode = Opcode(u16::try_from(number).unwrap());
            assert!(!opcode.name().is_empty() && opcode.name().len() <= MAX_KEYWORD);
            let keyword = find_keyword(opcode.name());
            assert_eq!((keyword.kind, keyword.number), (TOKEN_INSN, number as i32));
            for template in opcode.templates() {
                templates += 1;
                let used = usize::from(template.operands);
                assert!(used <= MAX_OPERANDS);
                assert!(template.opd[..used].iter().all(|flags| *flags != 0));
                assert!(template.opd[used..].iter().all(|flags| *flags == 0));
                assert!(template.code.contains(&0));
            }
        }
        assert_eq!(templates, size::TEMPLATES);
        assert!(I_NONE.name().is_empty());
        assert_eq!(I_NONE.templates().len(), 0);
        assert!(!I_NONE.is_db() && !I_NONE.is_resb());
    }

    #[test]
    fn templates() {
        assert_eq!(opcode("shl").templates().len(), 136);
        assert_eq!(opcode("db").templates().len(), 0);
        // AAA is `[ 37] 8086,NOLONG`.
        let aaa = opcode("aaa").templates().next().unwrap();
        assert_eq!(aaa.operands, 0);
        assert_eq!(aaa.code[..3], [1, 0x37, 0]);
        assert!(aaa.flags.has(IF_NOLONG) && !aaa.flags.has(IF_LONG));
    }

    #[test]
    fn keywords() {
        assert!(KEYWORDS.is_sorted_by(|a, b| a.0.as_bytes() < b.0.as_bytes()));
        let keyword = |kind, second, flags, number| Keyword {
            kind,
            second,
            flags,
            number,
        };
        assert_eq!(
            find_keyword(b"lock"),
            keyword(TOKEN_PREFIX, PPS_LOCK, 0, P_LOCK)
        );
        assert_eq!(find_keyword(b"tword"), keyword(TOKEN_SIZE, 10, 0, S_TWORD));
        assert_eq!(find_keyword(b"foo"), keyword(TOKEN_ID, 0, 0, 0));
        assert_eq!(find_keyword(b""), keyword(TOKEN_ID, 0, 0, 0));
        // The scanner passes words in lower case.
        assert_eq!(find_keyword(b"LOCK"), keyword(TOKEN_ID, 0, 0, 0));
    }

    #[test]
    fn registers() {
        assert_eq!(R_AH, 1);
        assert_eq!(usize::try_from(REG_ENUM_LIMIT), Ok(REGISTERS.len() + 1));
        for (index, (name, ..)) in REGISTERS.iter().enumerate() {
            let keyword = find_keyword(name.as_bytes());
            let number = i32::try_from(index).unwrap() + 1;
            assert_eq!((keyword.kind, keyword.number), (TOKEN_REG, number));
            assert_eq!(register_name(number), Some(*name));
        }
        assert_eq!(register_value(R_R15D), Some(15));
        assert_eq!(register_flags(R_EAX), REG_EAX);
        assert!(is_register_class(REG_SREG, R_FS));
        assert!(!is_register_class(REG_SREG, R_AX));
        for number in [R_NONE, R_ZERO, REG_ENUM_LIMIT, i32::MIN, i32::MAX] {
            assert!(!is_register(number) && !is_register_class(0, number));
        }
    }

    #[test]
    fn flags() {
        assert_eq!(REG_CLASS_SHIFT, 7);
        assert_eq!(SUBCLASS_SHIFT, 18);
        assert_eq!(SIZE_SHIFT, 32);
        assert_eq!(REGSET_SHIFT, 48);
        assert_eq!(brsize_to_size(B32), BITS32);
        assert_eq!(TOKEN_SHL, 256);
        assert_eq!(BRC_1TO2, SPECIAL_ENUM_LIMIT);
    }
}
