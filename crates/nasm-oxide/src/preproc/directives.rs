//! Names of the directives of the preprocessor.

use crate::bytes::{from, starts_with_nocase};

/// What `%if` and its relatives ask.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Cond {
    Expr,
    Ctx,
    Def,
    DefAlias,
    Difi,
    Directive,
    Empty,
    Env,
    File,
    Id,
    Idn,
    Idni,
    Macro,
    Num,
    Str,
    Token,
    Usable,
    Using,
    /// Not a known condition.
    Bogus,
}

/// The names after `%if` and `%elif`.
pub(super) static CONDITIONS: [(&str, Cond); 18] = [
    ("", Cond::Expr),
    ("ctx", Cond::Ctx),
    ("def", Cond::Def),
    ("defalias", Cond::DefAlias),
    ("difi", Cond::Difi),
    ("directive", Cond::Directive),
    ("empty", Cond::Empty),
    ("env", Cond::Env),
    ("file", Cond::File),
    ("id", Cond::Id),
    ("idn", Cond::Idn),
    ("idni", Cond::Idni),
    ("macro", Cond::Macro),
    ("num", Cond::Num),
    ("str", Cond::Str),
    ("token", Cond::Token),
    ("usable", Cond::Usable),
    ("using", Cond::Using),
];

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Op {
    /// The flag is set for the opposite question.
    If(Cond, bool),
    Elif(Cond, bool),
    Aliases,
    Arg,
    Assign,
    Clear,
    Defalias,
    Define,
    Defstr,
    Deftok,
    Depend,
    Else,
    Endif,
    Endm,
    Endmacro,
    Endrep,
    Error,
    Exitmacro,
    Exitrep,
    Fatal,
    Include,
    Line,
    Local,
    Macro,
    Note,
    Null,
    Pathsearch,
    Pop,
    Pragma,
    Push,
    Rep,
    Repl,
    Require,
    Rmacro,
    Rotate,
    Stacksize,
    Strcat,
    Strlen,
    Substr,
    Undef,
    Undefalias,
    Unmacro,
    Use,
    Warning,
    Xdefine,
}

impl Op {
    pub(super) fn is_condition(self) -> bool {
        matches!(self, Op::If(..) | Op::Elif(..) | Op::Else | Op::Endif)
    }

    /// Whether the name with a parenthesis after it is a call of a function.
    pub(super) fn may_be_function(self) -> bool {
        matches!(
            self,
            Op::Depend | Op::Null | Op::Pathsearch | Op::Strcat | Op::Strlen | Op::Substr
        )
    }
}

/// A directive and whether it makes names that match in any case.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Directive {
    pub(super) op: Op,
    pub(super) nocase: bool,
}

fn condition(name: &[u8]) -> Option<(Cond, bool)> {
    let find = |name: &[u8]| {
        let found = CONDITIONS.iter().find(|(text, _)| text.as_bytes() == name);
        found.map(|(_, cond)| *cond)
    };
    if let Some(cond) = find(name) {
        return Some((cond, false));
    }
    let name = name.strip_prefix(b"n")?;
    find(name).map(|cond| (cond, true))
}

fn find(name: &[u8]) -> Option<Directive> {
    let plain = |op| Some(Directive { op, nocase: false });
    let nocase = |op| Some(Directive { op, nocase: true });
    match name {
        b"aliases" => plain(Op::Aliases),
        b"arg" => plain(Op::Arg),
        b"assign" => plain(Op::Assign),
        b"clear" => plain(Op::Clear),
        b"defalias" => plain(Op::Defalias),
        b"define" => plain(Op::Define),
        b"defstr" => plain(Op::Defstr),
        b"deftok" => plain(Op::Deftok),
        b"depend" => plain(Op::Depend),
        b"else" => plain(Op::Else),
        b"endif" => plain(Op::Endif),
        b"endm" => plain(Op::Endm),
        b"endmacro" => plain(Op::Endmacro),
        b"endrep" => plain(Op::Endrep),
        b"error" => plain(Op::Error),
        b"exitmacro" => plain(Op::Exitmacro),
        b"exitrep" => plain(Op::Exitrep),
        b"fatal" => plain(Op::Fatal),
        b"iassign" => nocase(Op::Assign),
        b"idefalias" => nocase(Op::Defalias),
        b"idefine" => nocase(Op::Define),
        b"idefstr" => nocase(Op::Defstr),
        b"ideftok" => nocase(Op::Deftok),
        b"imacro" => nocase(Op::Macro),
        b"include" => plain(Op::Include),
        b"ipathsearch" => nocase(Op::Pathsearch),
        b"irmacro" => nocase(Op::Rmacro),
        b"istrcat" => nocase(Op::Strcat),
        b"istrlen" => nocase(Op::Strlen),
        b"isubstr" => nocase(Op::Substr),
        b"ixdefine" => nocase(Op::Xdefine),
        b"line" => plain(Op::Line),
        b"local" => plain(Op::Local),
        b"macro" => plain(Op::Macro),
        b"note" => plain(Op::Note),
        b"null" => plain(Op::Null),
        b"pathsearch" => plain(Op::Pathsearch),
        b"pop" => plain(Op::Pop),
        b"pragma" => plain(Op::Pragma),
        b"push" => plain(Op::Push),
        b"rep" => plain(Op::Rep),
        b"repl" => plain(Op::Repl),
        b"require" => plain(Op::Require),
        b"rmacro" => plain(Op::Rmacro),
        b"rotate" => plain(Op::Rotate),
        b"stacksize" => plain(Op::Stacksize),
        b"strcat" => plain(Op::Strcat),
        b"strlen" => plain(Op::Strlen),
        b"substr" => plain(Op::Substr),
        b"undef" => plain(Op::Undef),
        b"undefalias" => plain(Op::Undefalias),
        b"unimacro" => nocase(Op::Unmacro),
        b"unmacro" => plain(Op::Unmacro),
        b"use" => plain(Op::Use),
        b"warning" => plain(Op::Warning),
        b"xdefine" => plain(Op::Xdefine),
        _ => {
            if let Some(rest) = name.strip_prefix(b"elif") {
                let (cond, negative) = condition(rest)?;
                plain(Op::Elif(cond, negative))
            } else {
                let (cond, negative) = condition(name.strip_prefix(b"if")?)?;
                plain(Op::If(cond, negative))
            }
        }
    }
}

/// No directive is longer than this.
const LONGEST: usize = 24;

/// Finds a directive by its name with the percent sign.
pub(super) fn nasm_directive(name: &[u8]) -> Option<Directive> {
    let name = name.strip_prefix(b"%")?;
    let mut buffer = [0; LONGEST];
    let lower = buffer.get_mut(..name.len())?;
    lower.copy_from_slice(name);
    lower.make_ascii_lowercase();
    find(lower)
}

/// Like [`nasm_directive`], but a word that begins like a condition is an unknown condition.
pub(super) fn directive_or_bogus(name: &[u8]) -> Option<Directive> {
    let bogus = |op| Some(Directive { op, nocase: false });
    nasm_directive(name).or_else(|| {
        if starts_with_nocase(name, "%if") {
            bogus(Op::If(Cond::Bogus, false))
        } else if starts_with_nocase(name, "%elif") {
            bogus(Op::Elif(Cond::Bogus, false))
        } else {
            None
        }
    })
}

/// Finds a directive that needs no percent sign in the TASM mode.
pub(super) fn tasm_directive(name: &[u8]) -> Option<Directive> {
    #[rustfmt::skip]
    static NAMES: [&str; 10] = [
        "arg", "elif", "else", "endif", "if", "ifdef", "ifdifi", "ifndef", "include", "local",
    ];
    let name = NAMES
        .iter()
        .find(|known| known.as_bytes().eq_ignore_ascii_case(name))?;
    find(name.as_bytes())
}

/// The name of the function that asks the same as a condition.
pub(super) fn is_function(condition: &str, negative: bool) -> String {
    format!("%is{}{condition}", if negative { "n" } else { "" })
}

/// How a message calls a directive that is named after what it exits.
pub(super) fn exited(name: &[u8]) -> &[u8] {
    from(name, "%exit".len())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names() {
        let op = |name: &str| nasm_directive(name.as_bytes()).map(|found| found.op);
        assert_eq!(op("%IfNum"), Some(Op::If(Cond::Num, false)));
        assert_eq!(op("%ifn"), Some(Op::If(Cond::Expr, true)));
        assert_eq!(op("%elifnidni"), Some(Op::Elif(Cond::Idni, true)));
        assert_eq!(op("%ifnnum"), Some(Op::If(Cond::Num, true)));
        assert_eq!(op("%ifx"), None);
        assert_eq!(op("define"), None);
        assert_eq!(op("%a_very_long_name_of_a_directive"), None);
        assert!(nasm_directive(b"%iDefine").is_some_and(|found| found.nocase));
        assert!(directive_or_bogus(b"%ifx").is_some());
        assert!(tasm_directive(b"IFNDEF").is_some());
        assert!(tasm_directive(b"define").is_none());
    }
}
