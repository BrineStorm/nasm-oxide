//! The files in the rule that `nasm -MD` writes for `make`.

/// The names after the colon, without the quoting.
pub(crate) fn files(rule: &[u8]) -> Vec<String> {
    // An empty line ends the rule. The rules of the option `-MP` follow it.
    let text = String::from_utf8_lossy(rule).replace("\r\n", "\n");
    let rule = text.split("\n\n").next().unwrap_or_default();
    // The target may contain a colon too, but no space comes before it.
    let Some((_, names)) = rule.split_once(" :") else {
        return Vec::new();
    };
    let names = names.replace("\\\n", " ");
    let mut files = Vec::new();
    let mut name = String::new();
    let mut backslashes = 0usize;
    let mut letters = names.chars().peekable();
    while let Some(letter) = letters.next() {
        match letter {
            '\\' => {
                backslashes = backslashes.saturating_add(1);
                continue;
            }
            ' ' | '\t' | '\n' => {
                // Backslashes are doubled before a space and at the end, and one more of them
                // makes the space a part of the name.
                name.extend(std::iter::repeat_n('\\', backslashes / 2));
                if backslashes % 2 == 1 {
                    name.push(letter);
                } else if !name.is_empty() {
                    files.push(std::mem::take(&mut name));
                }
            }
            '#' => {
                // This one has a single backslash of its own.
                let own = backslashes.saturating_sub(1);
                name.extend(std::iter::repeat_n('\\', own));
                name.push(letter);
            }
            _ => {
                name.extend(std::iter::repeat_n('\\', backslashes));
                name.push(letter);
                if letter == '$' {
                    letters.next_if_eq(&'$');
                }
            }
        }
        backslashes = 0;
    }
    name.extend(std::iter::repeat_n('\\', backslashes / 2));
    if !name.is_empty() {
        files.push(name);
    }
    files
}

#[cfg(test)]
mod tests {
    use super::files;

    #[test]
    fn quoting() {
        let rule = b"C:\\out\\a.o : C:\\src\\a.asm \\\n a\\ b.inc $$c.inc \\#d.inc \\\r\n e\\\\ f\\\\\\ g\n\nx :\n";
        let expected = [
            "C:\\src\\a.asm",
            "a b.inc",
            "$c.inc",
            "#d.inc",
            "e\\",
            "f\\ g",
        ];
        assert_eq!(files(rule), expected);
        assert!(files(b"").is_empty());
        assert!(files(b"a.o :\n\n").is_empty());
    }
}
