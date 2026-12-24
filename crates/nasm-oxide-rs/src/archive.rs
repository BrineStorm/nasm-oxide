//! Writes static libraries, so that no archiver is necessary.

use crate::object::defined_symbols;

const TOO_BIG: &str = "the static library is too big";

pub(crate) struct Member {
    pub(crate) name: String,
    pub(crate) data: Vec<u8>,
}

fn number(value: usize) -> Result<u32, String> {
    u32::try_from(value).map_err(|_| TOO_BIG.to_string())
}

/// The header of a member. The time and the owner are zero, so equal sources give equal files.
fn put_header(out: &mut Vec<u8>, name: &str, mode: &str, size: usize) {
    // The field for the name has 16 bytes, so padding by characters is wrong.
    let end = out.len().saturating_add(16);
    out.extend_from_slice(name.as_bytes());
    out.resize(end, b' ');
    let rest = format!("{:<12}{:<6}{:<6}{mode:<8}{size:<10}`\n", 0, 0, 0);
    out.extend_from_slice(rest.as_bytes());
}

fn pad(out: &mut Vec<u8>, align: usize, byte: u8) {
    out.resize(out.len().next_multiple_of(align), byte);
}

/// The numbers of the members with their symbols.
fn symbols(members: &[Member]) -> Vec<(usize, Vec<u8>)> {
    let symbols = members.iter().enumerate().flat_map(|(number, member)| {
        let names = defined_symbols(&member.data).into_iter();
        names.map(move |name| (number, name))
    });
    symbols.collect()
}

/// The names of all symbols, each with a zero after it.
fn texts(symbols: &[(usize, Vec<u8>)]) -> Vec<u8> {
    let texts = symbols
        .iter()
        .flat_map(|(_, name)| name.iter().copied().chain([0]));
    texts.collect()
}

/// The kind that Linux and Windows use.
pub(crate) fn gnu(members: &[Member]) -> Result<Vec<u8>, String> {
    let symbols = symbols(members);
    let texts = texts(&symbols);
    let mut long_names = String::new();
    let names: Vec<String> = members
        .iter()
        .map(|member| {
            if member.name.len() < 16 {
                return format!("{}/", member.name);
            }
            let name = format!("/{}", long_names.len());
            long_names.push_str(&member.name);
            long_names.push_str("/\n");
            name
        })
        .collect();

    // The members, with their places from the start of the first one.
    let mut body = Vec::new();
    let mut places = Vec::new();
    for (member, name) in members.iter().zip(names) {
        places.push(body.len());
        put_header(&mut body, &name, "100644", member.data.len());
        body.extend_from_slice(&member.data);
        pad(&mut body, 2, b'\n');
    }
    let mut long = Vec::new();
    if !long_names.is_empty() {
        put_header(&mut long, "//", "", long_names.len());
        long.extend_from_slice(long_names.as_bytes());
        pad(&mut long, 2, b'\n');
    }

    let mut out = b"!<arch>\n".to_vec();
    let size = symbols.len().saturating_mul(4).saturating_add(4);
    let size = size.saturating_add(texts.len()).next_multiple_of(2);
    put_header(&mut out, "/", "", size);
    let start = out.len().saturating_add(size).saturating_add(long.len());
    out.extend_from_slice(&number(symbols.len())?.to_be_bytes());
    for (member, _) in &symbols {
        let place = places.get(*member).copied().unwrap_or(0);
        out.extend_from_slice(&number(start.saturating_add(place))?.to_be_bytes());
    }
    out.extend_from_slice(&texts);
    pad(&mut out, 2, 0);
    out.extend_from_slice(&long);
    out.extend_from_slice(&body);
    Ok(out)
}

/// The kind that macOS uses.
pub(crate) fn bsd(members: &[Member]) -> Result<Vec<u8>, String> {
    // The name goes before the data, which has to start at a multiple of eight.
    fn put_member(out: &mut Vec<u8>, name: &str, mode: &str, data: &[u8]) {
        let start = out.len().saturating_add(60);
        let named = start.saturating_add(name.len()).saturating_add(1);
        let length = named.next_multiple_of(8).saturating_sub(start);
        let size = length.saturating_add(data.len().next_multiple_of(8));
        put_header(out, &format!("#1/{length}"), mode, size);
        out.extend_from_slice(name.as_bytes());
        out.resize(start.saturating_add(length), 0);
        out.extend_from_slice(data);
        pad(out, 8, 0);
    }
    let symbols = symbols(members);
    let mut texts = texts(&symbols);
    pad(&mut texts, 8, 0);

    let mut body = Vec::new();
    let mut places = Vec::new();
    // Everything before the first member has a size that is a multiple of eight.
    for member in members {
        places.push(body.len());
        put_member(&mut body, &member.name, "100644", &member.data);
    }
    let index = |start: usize| {
        let mut index = Vec::new();
        index.extend_from_slice(&number(symbols.len().saturating_mul(8))?.to_le_bytes());
        let mut text = 0usize;
        for (member, name) in &symbols {
            let place = places.get(*member).copied().unwrap_or(0);
            index.extend_from_slice(&number(text)?.to_le_bytes());
            index.extend_from_slice(&number(start.saturating_add(place))?.to_le_bytes());
            text = text.saturating_add(name.len()).saturating_add(1);
        }
        index.extend_from_slice(&number(texts.len())?.to_le_bytes());
        index.extend_from_slice(&texts);
        Ok::<_, String>(index)
    };
    let whole = |start: usize| {
        let mut out = b"!<arch>\n".to_vec();
        put_member(&mut out, "__.SYMDEF", "100644", &index(start)?);
        Ok::<_, String>(out)
    };
    // The size of the index does not depend on the places in it.
    let mut out = whole(whole(0)?.len())?;
    out.extend_from_slice(&body);
    Ok(out)
}

#[cfg(test)]
mod tests {
    use super::{Member, bsd, gnu};

    /// Reads the members back by their headers, like a linker does.
    fn read(archive: &[u8]) -> Vec<(Vec<u8>, Vec<u8>)> {
        let mut rest = archive.strip_prefix(b"!<arch>\n").unwrap();
        let mut long = Vec::new();
        let mut found = Vec::new();
        while !rest.is_empty() {
            let (header, tail) = rest.split_at(60);
            assert_eq!(&header[58..], b"`\n");
            let field = |from: usize, to: usize| header[from..to].trim_ascii_end().to_vec();
            let number = |text: &[u8]| std::str::from_utf8(text).unwrap().parse::<usize>();
            let name = field(0, 16);
            let size = number(&field(48, 58)).unwrap();
            let (data, tail) = tail.split_at(size);
            rest = tail.get(size % 2..).unwrap_or_default();
            if name == b"//" {
                long = data.to_vec();
            } else if let Some(length) = name.strip_prefix(b"#1/") {
                let (name, data) = data.split_at(number(length).unwrap());
                let end = name.iter().position(|&byte| byte == 0).unwrap();
                found.push((name[..end].to_vec(), data.to_vec()));
            } else if name.len() > 1 && name[0] == b'/' {
                let name = &long[number(&name[1..]).unwrap()..];
                let end = name.iter().position(|&byte| byte == b'/').unwrap();
                found.push((name[..end].to_vec(), data.to_vec()));
            } else {
                found.push((name.strip_suffix(b"/").unwrap().to_vec(), data.to_vec()));
            }
        }
        found
    }

    #[test]
    fn names_of_all_lengths() {
        let mut names: Vec<String> = (1..=40).map(|length| "n".repeat(length)).collect();
        names.push("\u{434}\u{43e}\u{43c}.o".to_string());
        let member = |name: &String| Member {
            name: name.clone(),
            data: name.as_bytes().repeat(8),
        };
        let members: Vec<Member> = names.iter().map(member).collect();
        for archive in [gnu(&members), bsd(&members)] {
            let found = read(&archive.unwrap());
            // The first one is the index.
            assert_eq!(found.len(), members.len() + 1);
            for (found, member) in found[1..].iter().zip(&members) {
                assert_eq!(found.0, member.name.as_bytes());
                assert_eq!(found.1, member.data);
            }
        }
    }
}
