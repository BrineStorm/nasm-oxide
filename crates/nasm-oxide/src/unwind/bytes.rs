//! Instructions that the source writes as data, such as the space before a loop.

/// Bytes in one piece that the source writes as data.
pub(super) struct Bytes {
    pub(super) start: i64,
    pub(super) end: i64,
    /// The start of an instruction that is not complete.
    rest: Vec<u8>,
    /// There is something else than instructions without an effect.
    other: bool,
    /// One of them is `int3`, the usual space after a function.
    pub(super) stop: bool,
}

/// What the first bytes are.
enum First {
    /// An instruction without an effect.
    Nothing,
    Incomplete,
    Other,
}

/// The most bytes of an instruction.
const MOST: usize = 15;

impl Bytes {
    pub(super) fn new(start: i64) -> Bytes {
        Bytes {
            start,
            end: start,
            rest: Vec::new(),
            other: false,
            stop: false,
        }
    }

    /// Adds bytes up to a place. They are not known if they depend on an address.
    pub(super) fn add(&mut self, end: i64, bytes: Option<&[u8]>) {
        self.end = end;
        for byte in bytes.unwrap_or_default() {
            if self.other {
                return;
            }
            self.rest.push(*byte);
            match first(&self.rest) {
                First::Nothing => {
                    self.stop |= self.rest == [0xCC];
                    self.rest.clear();
                }
                First::Incomplete if self.rest.len() < MOST => {}
                _ => self.other = true,
            }
        }
        self.other |= bytes.is_none();
    }

    /// Whether the last instruction is complete.
    pub(super) fn are_whole(&self) -> bool {
        self.rest.is_empty()
    }

    /// Whether these are instructions without an effect, or prefixes of the one at `next`.
    pub(super) fn are_code(&self, next: Option<i64>) -> bool {
        let prefix = |byte: &u8| {
            matches!(
                byte,
                0xF0 | 0xF2 | 0xF3 | 0x26 | 0x2E | 0x36 | 0x3E | 0x64 | 0x65
            )
        };
        let follows = next == Some(self.end) && self.rest.iter().all(prefix);
        !self.other && (self.rest.is_empty() || follows)
    }
}

/// Looks for `nop` in all its forms, `int3`, `pause` and `endbr64`.
fn first(bytes: &[u8]) -> First {
    let prefixes = bytes.iter().take_while(|byte| matches!(byte, 0x66 | 0x2E));
    let start = prefixes.count();
    let end = |length: usize| {
        let length = start.saturating_add(length);
        if bytes.len() < length {
            First::Incomplete
        } else {
            First::Nothing
        }
    };
    match bytes.get(start..).unwrap_or_default() {
        [] | [0x0F] => First::Incomplete,
        [0x90 | 0xCC, ..] => end(1),
        [0xF3, 0x90, ..] => end(2),
        [0xF3, rest @ ..] if [0x0F, 0x1E, 0xFA].starts_with(rest) => {
            if rest.len() < 3 {
                First::Incomplete
            } else {
                end(4)
            }
        }
        [0x0F, 0x1F, rest @ ..] => {
            let (Some(modrm), sib) = (rest.first(), rest.get(1)) else {
                return First::Incomplete;
            };
            let (mode, register) = (modrm >> 6, modrm & 7);
            let long = match (mode, register, sib) {
                (0, 4, None) => return First::Incomplete,
                (0, 4, Some(sib)) => sib & 7 == 5,
                _ => mode == 0 && register == 5,
            };
            let distance = match mode {
                1 => 1,
                2 => 4,
                _ if long => 4,
                _ => 0,
            };
            let short = if mode != 3 && register == 4 {
                4_usize
            } else {
                3
            };
            end(short.saturating_add(distance))
        }
        // Any other prefix belongs to the next instruction.
        rest if rest
            .iter()
            .all(|byte| matches!(byte, 0xF0 | 0xF2 | 0xF3 | 0x26 | 0x36 | 0x3E | 0x64 | 0x65)) =>
        {
            First::Incomplete
        }
        _ => First::Other,
    }
}
