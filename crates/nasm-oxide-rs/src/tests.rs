use super::{Build, archive, get_output, object, parse_nasm_version, parse_triple};
use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

#[test]
fn arguments() {
    let mut build = Build::new();
    build.include("./").include("dir");
    build.define("foo", Some("1")).define("bar", None);
    build.flag("-test").debug(false);
    let args = ["-felf32", "-I./", "-Idir/", "-Dfoo=1", "-Dbar", "-test"];
    assert_eq!(build.get_args("i686-unknown-linux-musl"), args);
    build.debug(true);
    assert_eq!(build.get_args("i686-unknown-linux-musl")[1], "-gdwarf");
}

#[test]
fn unwind_tables() {
    let mut build = Build::new();
    build.debug(false).unwind(true);
    let windows = "x86_64-pc-windows-msvc";
    assert_eq!(build.get_args(windows), ["-fwin64", "--unwind"]);
    assert_eq!(build.get_args("i686-pc-windows-msvc"), ["-fwin32"]);
    let linux = "x86_64-unknown-linux-gnu";
    assert_eq!(build.get_args(linux), ["-felf64", "--unwind"]);
    assert_eq!(build.get_args("x86_64-apple-darwin"), ["-fmacho64"]);
    // Another program does not have to know the option.
    assert_eq!(build.nasm("nasm").get_args(windows), ["-fwin64"]);
    assert_eq!(build.get_args(linux), ["-felf64"]);
}

#[test]
fn names_of_sources() {
    let current = std::env::current_dir().unwrap();
    let mut build = Build::new();
    let path = current.join("src/a.asm");
    assert_eq!(build.source(path.clone()), path);
    build.reproducible(true);
    assert_eq!(build.source(path), Path::new("src/a.asm"));
    for name in ["-a.asm", "@a.asm"] {
        let source = build.source(current.join(name));
        let source = source.to_str().unwrap().replace('\\', "/");
        assert_eq!(source, format!("./{name}"));
    }
    let other = current.with_file_name("other").join("a.asm");
    assert_eq!(build.source(other.clone()), other);
}

#[test]
fn objects_without_the_directory() {
    let dir = directory("reproducible");
    fs::write(dir.join("one.asm"), SOURCE).unwrap();
    let current = std::env::current_dir().unwrap();
    let current = current.to_str().unwrap().as_bytes();
    let object = |target, reproducible| {
        let mut build = Build::new();
        build.file(dir.join("one.asm")).target(target).debug(false);
        build.out_dir(dir.join(target)).reproducible(reproducible);
        fs::read(&build.compile_objects().unwrap()[0]).unwrap()
    };
    let named = |data: &[u8]| data.windows(current.len()).any(|part| part == current);
    assert!(named(&object("x86_64-unknown-linux-gnu", false)));
    for target in [
        "i686-unknown-linux-gnu",
        "x86_64-unknown-linux-gnu",
        "i686-pc-windows-msvc",
        "x86_64-pc-windows-msvc",
        "x86_64-apple-darwin",
    ] {
        let data = object(target, true);
        assert!(!named(&data), "{target}");
        if target.contains("windows") {
            assert_eq!(data[4..8], [0; 4], "the time in {target}");
        }
    }
}

#[test]
fn versions() {
    for (text, version) in [
        ("NASM version 2.14.02 compiled on Jan 22 2019", (2, 14, 2)),
        ("NASM version 2.14.02", (2, 14, 2)),
        ("NASM version 2.14 compiled on Jan 22 2019", (2, 14, 0)),
        ("NASM version 2.14\n", (2, 14, 0)),
        ("NASM version 2.14rc2", (2, 14, 0)),
    ] {
        assert_eq!(parse_nasm_version(text).unwrap(), version);
    }
    assert!(parse_nasm_version("NASM").is_err());
    assert!(parse_nasm_version("NASM version x").is_err());
    let build = |major, minor| Build::new().min_version(major, minor, 0).check_version();
    assert!(build(3, 2).is_ok());
    assert!(build(3, 3).is_err());
}

/// The build script compiles this program itself, so it has to know the version of the package too.
#[test]
fn version_of_the_program() {
    if let Some(program) = nasm_oxide::PROGRAM {
        let version = get_output(Command::new(program).arg("-v")).unwrap();
        assert_eq!(parse_nasm_version(&version).unwrap(), (3, 2, 0));
        let port = concat!("(nasm-oxide ", env!("CARGO_PKG_VERSION"), ")");
        assert!(version.trim_end().ends_with(port), "{version}");
    }
}

#[test]
fn triples() {
    for (triple, flags) in [
        ("x86_64-unknown-linux-gnux32", ("-felfx32", "-gdwarf")),
        ("x86_64-unknown-linux", ("-felf64", "-gdwarf")),
        ("x86_64-pc-windows-msvc", ("-fwin64", "-g")),
        ("x86_64-apple-darwin", ("-fmacho64", "-g")),
        ("i686-pc-windows-gnu", ("-fwin32", "-g")),
        ("aarch64-unknown-linux-gnu", ("", "-g")),
        ("x86_64", ("", "-g")),
    ] {
        assert_eq!(parse_triple(triple), flags, "{triple}");
    }
}

fn directory(name: &str) -> PathBuf {
    let target = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../target");
    let dir = target.join("tmp/nasm-oxide-rs").join(name);
    fs::create_dir_all(&dir).unwrap();
    dir
}

const SOURCE: &str = "section .text
extern other
global first, a_symbol_with_a_long_name
common shared 8
first: ret
local: nop
a_symbol_with_a_long_name: call other
";

#[test]
fn symbols_of_all_formats() {
    let dir = directory("symbols");
    fs::write(dir.join("one.asm"), SOURCE).unwrap();
    for target in [
        "i686-unknown-linux-gnu",
        "x86_64-unknown-linux-gnu",
        "x86_64-unknown-linux-gnux32",
        "i686-pc-windows-msvc",
        "x86_64-pc-windows-msvc",
        "i686-apple-darwin",
        "x86_64-apple-darwin",
    ] {
        for debug in [false, true] {
            let mut build = Build::new();
            build.file(dir.join("one.asm")).target(target).debug(debug);
            let objects = build.out_dir(dir.join(target)).compile_objects().unwrap();
            let data = fs::read(&objects[0]).unwrap();
            let mut symbols = object::defined_symbols(&data);
            symbols.sort();
            let names: [&[u8]; 3] = [b"a_symbol_with_a_long_name", b"first", b"shared"];
            assert_eq!(symbols, names, "{target}");
            // A damaged file has no effect except for missing symbols.
            for length in 0..data.len() {
                object::defined_symbols(&data[..length]);
            }
        }
    }
}

#[test]
fn errors_are_returned() {
    let dir = directory("errors");
    fs::write(dir.join("good.asm"), SOURCE).unwrap();
    fs::write(dir.join("bad.asm"), "bogus eax\n").unwrap();
    let mut build = Build::new();
    build.target("x86_64-unknown-linux-gnu").out_dir(&dir);
    let error = build
        .files([dir.join("good.asm"), dir.join("bad.asm")])
        .compile_objects()
        .unwrap_err();
    assert!(
        error.ends_with("bad.asm: nasm failed with code 1"),
        "{error}"
    );
}

#[test]
fn sources_with_the_same_object() {
    let mut build = Build::new();
    // The same source twice is harmless.
    build.files(["a/x.asm", "b/y.asm", "a/x.asm"]);
    assert_eq!(build.check_names(), Ok(()));
    let error = build.file("b/x.s").check_names().unwrap_err();
    assert!(error.contains("a/x.asm and b/x.s"), "{error}");
}

#[test]
fn included_files() {
    let dir = directory("included files");
    fs::write(dir.join("a.asm"), "%include 'b.inc'\nincbin 'd.bin'\n").unwrap();
    fs::write(dir.join("b.inc"), "%include 'c $#.inc'\n").unwrap();
    fs::write(dir.join("c $#.inc"), "nop\n").unwrap();
    fs::write(dir.join("d.bin"), "data").unwrap();
    let object = |rerun| {
        let mut build = Build::new();
        build.target("x86_64-unknown-linux-gnu").out_dir(&dir);
        build.include(&dir).rerun_if_changed(rerun);
        let args = build.get_args("x86_64-unknown-linux-gnu");
        let object = build.compile_file(&dir.join("a.asm"), &args, &dir, &dir);
        let (path, files) = object.unwrap();
        (fs::read(path).unwrap(), files)
    };
    let (plain, none) = object(false);
    assert!(none.is_empty());
    let (same, files) = object(true);
    assert_eq!(plain, same);
    assert!(
        files.iter().all(|file| Path::new(file).exists()),
        "{files:?}"
    );
    let names = ["a.asm", "b.inc", "c $#.inc", "d.bin"];
    assert_eq!(files.len(), names.len(), "{files:?}");
    for (file, name) in files.iter().zip(names) {
        assert!(file.ends_with(name), "{file}");
    }
}

/// The index has to give the place of the header of the right member.
#[test]
fn places_in_the_index() {
    let dir = directory("index");
    let names = ["a.asm", "a_file_with_a_long_name.asm", "odd.asm"];
    for (number, name) in names.iter().enumerate() {
        let text = format!("global s{number}, t{number}\ns{number}: ret\nt{number}: ret\n");
        fs::write(dir.join(name), text).unwrap();
    }
    for target in ["x86_64-unknown-linux-gnu", "x86_64-apple-darwin"] {
        let mut build = Build::new();
        build.files(names.map(|name| dir.join(name)));
        let objects = build
            .target(target)
            .out_dir(&dir)
            .compile_objects()
            .unwrap();
        let members: Vec<_> = objects
            .iter()
            .map(|path| archive::Member {
                name: path.file_name().unwrap().to_str().unwrap().to_string(),
                data: fs::read(path).unwrap(),
            })
            .collect();
        let apple = target.contains("apple");
        let library = if apple {
            archive::bsd(&members).unwrap()
        } else {
            archive::gnu(&members).unwrap()
        };
        let word = |at: usize| <[u8; 4]>::try_from(&library[at..at + 4]).unwrap();
        for symbol in 0..6 {
            let place = if apple {
                u32::from_le_bytes(word(8 + 60 + 12 + 4 + symbol * 8 + 4))
            } else {
                u32::from_be_bytes(word(8 + 60 + 4 + symbol * 4))
            };
            let member = &library[place as usize..];
            assert_eq!(&member[58..60], b"`\n", "{target}");
            let size: usize = std::str::from_utf8(&member[48..58])
                .unwrap()
                .trim()
                .parse()
                .unwrap();
            let data = &members[symbol / 2].data;
            let content = &member[60..60 + size];
            let content = content.windows(data.len()).any(|part| part == data);
            assert!(content, "{target} {symbol}");
        }
    }
}
