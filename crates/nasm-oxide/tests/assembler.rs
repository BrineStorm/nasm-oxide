//! The call from a source in memory to the bytes.

use nasm_oxide::{Assembler, Budget, Severity};

#[test]
fn bytes() {
    let bin = Assembler::new("bin");
    let program = bin.assemble("bits 64\nmov eax, 1\nret\n").unwrap();
    assert_eq!(program.bytes, [0xb8, 1, 0, 0, 0, 0xc3]);
    assert!(program.messages.is_empty());
    assert!(program.files.is_empty());
    assert!(program.printed.is_empty());
    // The same settings work again.
    assert_eq!(bin.assemble(b"db 1").unwrap().bytes, [1]);
    assert_eq!(bin.assemble("").unwrap().bytes, []);
    let object = Assembler::new("elf64").assemble("ret").unwrap();
    assert!(object.bytes.starts_with(b"\x7fELF"));
}

#[test]
fn options_and_files() {
    let program = Assembler::new("bin")
        .arg("-dONE=1")
        .arg("-d")
        .arg("TWO=2")
        .arg("-Iinc/")
        .arg("-llist")
        .file("inc/a.inc", "db ONE\n")
        .file("b.bin", [7, 8, 9])
        .assemble("%include 'a.inc'\ndb TWO\nincbin 'b.bin', 1\n")
        .unwrap();
    assert_eq!(program.bytes, [1, 2, 8, 9]);
    let names: Vec<_> = program.files.keys().collect();
    assert_eq!(names, [b"list"]);
    let list = String::from_utf8_lossy(&program.files[&b"list"[..]]);
    assert!(list.contains("db TWO"), "{list}");
}

#[test]
fn rules_for_make() {
    let program = Assembler::new("bin")
        .arg("-M")
        .file("a.inc", "")
        .assemble("%include 'a.inc'\n")
        .unwrap();
    assert_eq!(program.printed, b"output : source.asm a.inc\n\n");
    assert!(program.bytes.is_empty());
}

/// A message looks like in the program `nasm`.
#[test]
fn messages() {
    let source = "%warning \"a\\b\"\nmov eax,\n%error 'tab\there'\ndb 300\n";
    let error = Assembler::new("bin").assemble(source).unwrap_err();
    assert_eq!(
        error.to_string(),
        "source.asm:1: warning: a\\b [-w+user]\n\
         source.asm:2: error: invalid combination of opcode and operands\n\
         source.asm:3: error: tab\there\n\
         source.asm:4: warning: byte exceeds bounds [-w+number-overflow]"
    );
    let message = &error.messages[0];
    assert_eq!(message.file.as_deref(), Some("source.asm"));
    assert_eq!(message.line, Some(1));
    assert_eq!(message.severity, Severity::Warning);
    assert_eq!(message.text, "a\\b");
    assert_eq!(message.warning.as_deref(), Some("user"));
    assert_eq!(error.messages[2].warning, None);

    let program = Assembler::new("bin").assemble("db 300\n").unwrap();
    assert_eq!(program.bytes, [44]);
    assert_eq!(
        program.messages[0].to_string(),
        "source.asm:1: warning: byte exceeds bounds [-w+number-overflow]"
    );
    let error = Assembler::new("bin").arg("-Werror").assemble("db 300\n");
    assert_eq!(
        error.unwrap_err().to_string(),
        "source.asm:1: error: byte exceeds bounds [-w+error=number-overflow]"
    );
}

/// Every attribute after the bracket is read once.
#[test]
fn attributes_after_the_bracket() {
    let elf = Assembler::new("elf32").arg("-w-directive-garbage-eol");
    let count = |source: &str| elf.assemble(source).unwrap().messages.len();
    assert_eq!(count("[section].foo comdat=\nnop\n"), 1);
    assert_eq!(count("[section].foo first last=\nnop\n"), 2);
    assert_eq!(count("[section .foo align=] 16\nnop\n"), 0);
}

#[test]
fn missing_files() {
    let source = "%include 'a.inc'\n";
    let error = Assembler::new("bin").assemble(source).unwrap_err();
    let message = error.messages.last().unwrap();
    assert_eq!(message.severity, Severity::Error);
    assert_eq!(message.line, Some(1));
    assert!(message.text.contains("a.inc"), "{error}");
}

#[test]
fn wrong_options() {
    for args in [&["-fnope"][..], &["-o", "b"], &["-d"], &["b.asm"]] {
        let bin = Assembler::new("bin");
        let bin = args.iter().fold(bin, |bin, arg| bin.arg(*arg));
        let error = bin.assemble("ret").unwrap_err();
        let severity = error.messages.last().unwrap().severity;
        assert!(severity >= Severity::Error, "{args:?}: {error}");
    }
    let error = Assembler::new("nope").assemble("ret").unwrap_err();
    assert_eq!(error.messages[0].file, None);
    assert_eq!(error.messages[0].line, None);
}

/// A message about an option has no file, but a file may have the same name as the output.
#[test]
fn messages_without_a_file() {
    let bin = Assembler::new("bin").arg("-w+all").arg("-w+nope");
    let program = bin.assemble("nop\n").unwrap();
    assert_eq!(program.messages[0].text, "unknown warning name: nope");
    assert_eq!(program.messages[0].severity, Severity::Warning);
    assert_eq!(program.messages[0].file, None);
    assert_eq!(program.messages[0].line, None);

    let source = "%include 'output'\n%line 0+0 output\nmov eax,\n";
    let bin = Assembler::new("bin").file("output", "mov eax,\n");
    let error = bin.assemble(source).unwrap_err();
    let places = error.messages.iter();
    let places: Vec<_> = places.map(|m| (m.file.as_deref(), m.line)).collect();
    assert_eq!(places, [(Some("output"), Some(1)), (Some("output"), None)]);
}

/// The number after `%line` has 32 bits and a sign.
#[test]
fn line_below_zero() {
    let bin = Assembler::new("bin");
    let error = bin.assemble("%line 4000000000\nmov eax,\n").unwrap_err();
    assert_eq!(
        error.to_string(),
        "source.asm: error: invalid combination of opcode and operands"
    );
    assert_eq!(error.messages[0].line, None);
    let program = bin.assemble("%line 4000000000\ndb 300\n").unwrap();
    assert!(program.printed.is_empty());
    assert_eq!(program.messages.len(), 1);
    assert_eq!(program.messages[0].severity, Severity::Warning);
}

/// With the option `-Z` an error still has its messages.
#[test]
fn messages_in_a_file() {
    let bin = Assembler::new("bin").arg("-Zerr.txt").arg("-llist");
    let error = bin.assemble("db 300\nmov eax,\n").unwrap_err();
    assert_eq!(
        error.to_string(),
        "source.asm:1: warning: byte exceeds bounds [-w+number-overflow]\n\
         source.asm:2: error: invalid combination of opcode and operands"
    );
    let error = bin.clone().arg("-Xgnu").assemble("mov eax,\n");
    assert_eq!(
        error.unwrap_err().messages[0].text,
        "source.asm:1: error: invalid combination of opcode and operands"
    );

    let program = bin.assemble("db 300\n").unwrap();
    assert_eq!(program.bytes, [44]);
    assert!(program.messages.is_empty());
    let text = String::from_utf8_lossy(&program.files[&b"err.txt"[..]]);
    assert!(text.contains("byte exceeds bounds"), "{text}");
}

/// Another file with the name of the output does not take its place.
#[test]
fn messages_in_the_output() {
    let bin = Assembler::new("bin").arg("-Zoutput");
    // The option `-M` makes no output of its own.
    let rules = bin.clone().arg("-M");
    for (bin, source) in [
        (&bin, "db 300\n"),
        (&bin, "mov eax,\n"),
        (&rules, "db 1\n"),
        (&rules.clone().arg("-MG"), "db 1\n"),
    ] {
        let error = bin.assemble(source);
        let messages = error.unwrap_err().messages;
        assert_eq!(messages.len(), 1, "{messages:?}");
        assert_eq!(messages[0].severity, Severity::Fatal);
        let text = &messages[0].text;
        assert!(text.contains("output file `output'"), "{text}");
    }
    // An error of the source is still there.
    let error = rules.assemble("%fatal one\n").unwrap_err();
    assert_eq!(error.messages[0].text, "one", "{error}");
    let bin = Assembler::new("bin");
    let listing = bin.clone().arg("-loutput");
    for (bin, source, file) in [
        (&listing, "db 1\n", "listing file `output'"),
        (
            &listing.clone().arg("-Lp"),
            "db 1\n",
            "listing file `output'",
        ),
        (&bin, "[map all output]\ndb 1\n", "map file `output'"),
        (
            &bin.clone().arg("-MD").arg("output"),
            "db 1\n",
            "dependency file `output'",
        ),
        (
            &bin.clone().arg("-M").arg("-MF").arg("output"),
            "db 1\n",
            "dependency file `output'",
        ),
        (
            &bin.clone().arg("-MG").arg("-MF").arg("output"),
            "db 1\n",
            "dependency file `output'",
        ),
    ] {
        let error = bin.assemble(source).unwrap_err().to_string();
        assert!(error.contains(file), "{error}");
    }
    // The listing of every pass has another name, so the output is there.
    let program = bin.arg("-llist").arg("-Lp").assemble("db 1\n").unwrap();
    assert_eq!(program.bytes, [1]);
    assert!(program.files.contains_key(&b"list"[..]));
}

/// Messages in another form still end up in the error.
#[test]
fn another_form_of_messages() {
    let error = Assembler::new("bin").arg("-Xgnu").assemble("mov eax,\n");
    let error = error.unwrap_err();
    assert_eq!(error.messages.len(), 1);
    assert_eq!(
        error.messages[0].text,
        "source.asm:1: error: invalid combination of opcode and operands"
    );
}

#[test]
fn limits() {
    let mut budget = Budget::default();
    budget.steps = 1_000_000;
    let bin = Assembler::new("bin").budget(budget);
    assert!(bin.assemble("ret").is_ok());
    let error = bin.assemble("%rep 900000\nnop\n%endrep\n").unwrap_err();
    let severity = error.messages.last().unwrap().severity;
    assert_eq!(severity, Severity::Fatal, "{error}");
}
