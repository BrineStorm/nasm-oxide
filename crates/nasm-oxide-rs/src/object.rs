//! Finds the symbols that an object file defines, for the index of a static library.

fn bytes<const N: usize>(data: &[u8], at: usize) -> Option<[u8; N]> {
    data.get(at..)?.first_chunk().copied()
}

fn u16_at(data: &[u8], at: usize) -> Option<usize> {
    bytes(data, at).map(|bytes| u16::from_le_bytes(bytes).into())
}

fn u32_at(data: &[u8], at: usize) -> Option<usize> {
    usize::try_from(u32::from_le_bytes(bytes(data, at)?)).ok()
}

fn u64_at(data: &[u8], at: usize) -> Option<usize> {
    usize::try_from(u64::from_le_bytes(bytes(data, at)?)).ok()
}

/// The text up to the next zero.
fn text(data: &[u8], at: usize) -> Option<Vec<u8>> {
    data.get(at..)?
        .split(|byte| *byte == 0)
        .next()
        .map(<[u8]>::to_vec)
}

/// The parts of `size` bytes, `count` of them.
fn records(
    data: &[u8],
    at: usize,
    count: usize,
    size: usize,
) -> Option<std::slice::Chunks<'_, u8>> {
    let end = at.checked_add(count.checked_mul(size)?)?;
    Some(data.get(at..end)?.chunks(size.max(1)))
}

fn elf(data: &[u8]) -> Option<Vec<Vec<u8>>> {
    let wide = *data.get(4)? == 2;
    // The places of the fields in the header of the file and in that of a section.
    let (offset, size, number) = if wide {
        (u64_at(data, 40)?, 64, u16_at(data, 60)?)
    } else {
        (u32_at(data, 32)?, 40, u16_at(data, 48)?)
    };
    // A file with too many sections has their count in the first of them.
    let number = match number {
        0 if wide => u64_at(data, offset.checked_add(32)?)?,
        0 => u32_at(data, offset.checked_add(20)?)?,
        number => number,
    };
    let place = |header: &[u8]| {
        if wide {
            Some((u64_at(header, 24)?, u64_at(header, 32)?))
        } else {
            Some((u32_at(header, 16)?, u32_at(header, 20)?))
        }
    };
    let headers = || records(data, offset, number, size);
    let Some(table) = headers()?.find(|header| u32_at(header, 4) == Some(2)) else {
        return Some(Vec::new());
    };
    let (start, length) = place(table)?;
    let strings = headers()?.nth(u32_at(table, if wide { 40 } else { 24 })?)?;
    let (names, _) = place(strings)?;
    let size = if wide { 24 } else { 16 };
    let mut found = Vec::new();
    for symbol in records(data, start, length.checked_div(size)?, size)? {
        let (info, section) = if wide { (4, 6) } else { (12, 14) };
        if symbol.get(info)? >> 4 != 0 && u16_at(symbol, section)? != 0 {
            found.push(text(data, names.checked_add(u32_at(symbol, 0)?)?)?);
        }
    }
    Some(found)
}

fn macho(data: &[u8], wide: bool) -> Option<Vec<Vec<u8>>> {
    let mut at = if wide { 32 } else { 28 };
    let mut found = Vec::new();
    for _ in 0..u32_at(data, 16)? {
        if u32_at(data, at)? == 2 {
            let start = u32_at(data, at.checked_add(8)?)?;
            let count = u32_at(data, at.checked_add(12)?)?;
            let names = u32_at(data, at.checked_add(16)?)?;
            for symbol in records(data, start, count, if wide { 16 } else { 12 })? {
                let kind = *symbol.get(4)?;
                let value = if wide {
                    u64_at(symbol, 8)?
                } else {
                    u32_at(symbol, 8)?
                };
                let external = kind & 0xe0 == 0 && kind & 1 != 0;
                // An undefined symbol with a value is a common one.
                if external && (kind & 0x0e != 0 || value != 0) {
                    found.push(text(data, names.checked_add(u32_at(symbol, 0)?)?)?);
                }
            }
        }
        at = at.checked_add(u32_at(data, at.checked_add(4)?)?)?;
    }
    Some(found)
}

fn coff(data: &[u8]) -> Option<Vec<Vec<u8>>> {
    let start = u32_at(data, 8)?;
    let count = u32_at(data, 12)?;
    let names = start.checked_add(count.checked_mul(18)?)?;
    let mut found = Vec::new();
    let mut extra = 0;
    for symbol in records(data, start, count, 18)? {
        if extra > 0 {
            extra = u8::saturating_sub(extra, 1);
            continue;
        }
        extra = *symbol.get(17)?;
        let external = matches!(symbol.get(16)?, 2 | 105);
        // An undefined symbol with a value is a common one.
        if !external || u16_at(symbol, 12)? == 0 && u32_at(symbol, 8)? == 0 {
            continue;
        }
        found.push(if u32_at(symbol, 0)? == 0 {
            text(data, names.checked_add(u32_at(symbol, 4)?)?)?
        } else {
            text(symbol.get(..8)?, 0)?
        });
    }
    Some(found)
}

/// The names of the global symbols that the file defines. Nothing for a file of another kind.
pub(crate) fn defined_symbols(data: &[u8]) -> Vec<Vec<u8>> {
    let symbols = match bytes::<4>(data, 0) {
        Some([0x7f, b'E', b'L', b'F']) => elf(data),
        Some([0xce, 0xfa, 0xed, 0xfe]) => macho(data, false),
        Some([0xcf, 0xfa, 0xed, 0xfe]) => macho(data, true),
        Some([0x64, 0x86, ..] | [0x4c, 0x01, ..]) => coff(data),
        _ => None,
    };
    symbols.unwrap_or_default()
}
