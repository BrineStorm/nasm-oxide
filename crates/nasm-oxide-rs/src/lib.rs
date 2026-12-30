#![doc = include_str!("../README.md")]
#![forbid(unsafe_code)]
#![cfg_attr(
    not(test),
    deny(
        clippy::arithmetic_side_effects,
        clippy::indexing_slicing,
        clippy::panic,
        clippy::unwrap_used
    )
)]

mod archive;
mod depend;
mod object;

use archive::Member;
use nasm_oxide::{StdHost, os_bytes};
use std::collections::{BTreeSet, HashMap};
use std::env;
use std::ffi::OsString;
use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

/// The flags for the object format and for debug information.
type Flags = (&'static str, &'static str);

fn x86_triple(os: &str) -> Flags {
    match os {
        "darwin" | "ios" => ("-fmacho32", "-g"),
        "windows" | "uefi" => ("-fwin32", "-g"),
        _ => ("-felf32", "-gdwarf"),
    }
}

fn x86_64_triple(os: &str) -> Flags {
    match os {
        "darwin" | "ios" => ("-fmacho64", "-g"),
        "windows" | "uefi" => ("-fwin64", "-g"),
        _ => ("-felf64", "-gdwarf"),
    }
}

fn parse_triple(triple: &str) -> Flags {
    let mut parts = triple.split('-');
    let (Some(arch), Some(_), Some(os)) = (parts.next(), parts.next(), parts.next()) else {
        return ("", "-g");
    };
    match arch {
        "x86_64" if parts.next() == Some("gnux32") => ("-felfx32", "-gdwarf"),
        "x86_64" => x86_64_triple(os),
        "x86" | "i386" | "i586" | "i686" => x86_triple(os),
        _ => ("", "-g"),
    }
}

/// # Example
///
/// ```no_run
/// nasm_oxide_rs::compile_library("libfoo.a", &["foo.s", "bar.s"]).unwrap();
/// ```
pub fn compile_library(output: &str, files: &[&str]) -> Result<(), String> {
    compile_library_args(output, files, &[])
}

/// # Example
///
/// ```no_run
/// nasm_oxide_rs::compile_library_args("libfoo.a", &["foo.s", "bar.s"], &["-Fdwarf"]).unwrap();
/// ```
pub fn compile_library_args<P: AsRef<Path>>(
    output: &str,
    files: &[P],
    args: &[&str],
) -> Result<(), String> {
    let mut build = Build::new();
    build.files(files);
    for arg in args {
        build.flag(arg);
    }
    build.compile(output)
}

/// An object and the files that went into it, if they were asked for.
type Object = (PathBuf, Vec<String>);

/// The sources and the options of one library.
pub struct Build {
    files: Vec<PathBuf>,
    flags: Vec<String>,
    target: Option<String>,
    out_dir: Option<PathBuf>,
    archiver: Option<PathBuf>,
    archiver_is_msvc: Option<bool>,
    nasm: Option<PathBuf>,
    debug: bool,
    min_version: (usize, usize, usize),
    rerun_if_changed: bool,
    unwind: bool,
    reproducible: bool,
}

impl Default for Build {
    fn default() -> Self {
        Self::new()
    }
}

impl Build {
    pub fn new() -> Self {
        Self {
            files: Vec::new(),
            flags: Vec::new(),
            target: None,
            out_dir: None,
            archiver: None,
            archiver_is_msvc: None,
            nasm: env::var("NASM").ok().map(PathBuf::from),
            debug: env::var("DEBUG").is_ok_and(|debug| debug != "false"),
            min_version: (1, 0, 0),
            rerun_if_changed: false,
            unwind: false,
            reproducible: false,
        }
    }

    /// Adds a file to assemble, such as `"foo.s"`.
    pub fn file<P: AsRef<Path>>(&mut self, p: P) -> &mut Self {
        self.files.push(p.as_ref().to_owned());
        self
    }

    /// Adds several files.
    pub fn files<P: AsRef<Path>, I: IntoIterator<Item = P>>(&mut self, files: I) -> &mut Self {
        for file in files {
            self.file(file);
        }
        self
    }

    /// Adds a directory to the `-I` include path.
    pub fn include<P: AsRef<Path>>(&mut self, dir: P) -> &mut Self {
        let mut flag = format!("-I{}", dir.as_ref().display());
        // NASM requires the slash at the end, but a `Path` may omit it.
        if !flag.ends_with('/') {
            flag.push('/');
        }
        self.flags.push(flag);
        self
    }

    /// Defines a macro with an optional value.
    pub fn define<'a, V: Into<Option<&'a str>>>(&mut self, var: &str, val: V) -> &mut Self {
        self.flags.push(match val.into() {
            Some(val) => format!("-D{var}={val}"),
            None => format!("-D{var}"),
        });
        self
    }

    /// Whether to write debug information. By default the variable `DEBUG` decides, which Cargo
    /// sets for build scripts.
    pub fn debug(&mut self, enable: bool) -> &mut Self {
        self.debug = enable;
        self
    }

    /// Adds any other option of NASM, such as `"-Fdwarf"`.
    pub fn flag(&mut self, flag: &str) -> &mut Self {
        self.flags.push(flag.to_owned());
        self
    }

    /// Sets the target. By default it is the variable `TARGET`, which Cargo sets for build scripts.
    pub fn target(&mut self, target: &str) -> &mut Self {
        self.target = Some(target.to_owned());
        self
    }

    /// Sets the directory for the objects and the library. By default it is the variable
    /// `OUT_DIR`, which Cargo sets for build scripts.
    pub fn out_dir<P: AsRef<Path>>(&mut self, out_dir: P) -> &mut Self {
        self.out_dir = Some(out_dir.as_ref().to_owned());
        self
    }

    /// Sets an archiver program that writes the library. By default the crate does it itself.
    pub fn archiver<P: AsRef<Path>>(&mut self, archiver: P) -> &mut Self {
        self.archiver = Some(archiver.as_ref().to_owned());
        self
    }

    /// Whether the archiver takes the options of `lib.exe` of MSVC.
    pub fn archiver_is_msvc(&mut self, is_msvc: bool) -> &mut Self {
        self.archiver_is_msvc = Some(is_msvc);
        self
    }

    /// Sets a NASM program that assembles the files in place of the built-in assembler. The
    /// variable `NASM` does the same.
    pub fn nasm<P: AsRef<Path>>(&mut self, nasm: P) -> &mut Self {
        self.nasm = Some(nasm.as_ref().to_owned());
        self
    }

    /// Sets the oldest version of NASM that suits the sources. The built-in one is 3.02.
    pub fn min_version(&mut self, major: usize, minor: usize, micro: usize) -> &mut Self {
        self.min_version = (major, minor, micro);
        self
    }

    /// Makes Cargo run the build script again after a change of a source or of any file that it
    /// includes. `nasm-rs` does not have this method.
    ///
    /// It is off by default, and Cargo then watches every file of the package. Once it is on, Cargo
    /// watches only the named files, so the build script has to name its other files itself.
    pub fn rerun_if_changed(&mut self, enable: bool) -> &mut Self {
        self.rerun_if_changed = enable;
        self
    }

    /// Adds unwind tables for the functions on 64-bit Windows and UEFI, and on Linux and other
    /// systems with ELF, so that debuggers, profilers and crash reports see the callers of
    /// assembly. `nasm-rs` does not have this method.
    ///
    /// It is the option `--unwind` of the built-in assembler. It is off by default, and it changes
    /// nothing for other targets or with a program from [`Build::nasm`].
    pub fn unwind(&mut self, enable: bool) -> &mut Self {
        self.unwind = enable;
        self
    }

    /// Makes the objects the same in every directory and at any time. `nasm-rs` does not have this
    /// method.
    ///
    /// It adds the option `--reproducible` and names the sources relative to the current directory.
    /// A program from [`Build::nasm`] needs the version 2.15.05 for it. It is off by default. Debug
    /// information still has the directory of the build.
    pub fn reproducible(&mut self, enable: bool) -> &mut Self {
        self.reproducible = enable;
        self
    }

    /// Assembles the files and writes a static library.
    ///
    /// The name is that of the library, without an extension and without `lib` at the start. The
    /// file is `lib*.a`, or `*.lib` for MSVC.
    pub fn compile(&mut self, lib_name: &str) -> Result<(), String> {
        // `nasm-rs` accepts the names of files too.
        let lib_name = lib_name
            .strip_prefix("lib")
            .and_then(|name| name.strip_suffix(".a"))
            .unwrap_or_else(|| lib_name.trim_end_matches(".lib"));
        let target = self.get_target();
        let output = if target.ends_with("-msvc") {
            format!("{lib_name}.lib")
        } else {
            format!("lib{lib_name}.a")
        };
        let dst = self.get_out_dir();
        let objects = self.compile_objects()?;
        self.archive(&dst.join(output), &target, &objects)?;
        println!("cargo:rustc-link-search={}", dst.display());
        Ok(())
    }

    /// Assembles the files into objects.
    ///
    /// Another tool may link them, such as `cc`.
    pub fn compile_objects(&mut self) -> Result<Vec<PathBuf>, String> {
        let target = self.get_target();
        self.check_version()?;
        self.check_names()?;
        let args = self.get_args(&target);
        let src = env::var_os("CARGO_MANIFEST_DIR").expect("CARGO_MANIFEST_DIR must be set");
        let src = PathBuf::from(src);
        let dst = self.get_out_dir();
        let objects = self.compile_all(|file| self.compile_file(file, &args, &src, &dst))?;
        if self.rerun_if_changed {
            println!("cargo:rerun-if-env-changed=NASM");
            println!("cargo:rerun-if-env-changed=NASMENV");
            let files: BTreeSet<_> = objects.iter().flat_map(|(_, files)| files).collect();
            for file in files {
                println!("cargo:rerun-if-changed={file}");
            }
        }
        Ok(objects.into_iter().map(|(object, _)| object).collect())
    }

    #[cfg(not(feature = "parallel"))]
    fn compile_all(
        &self,
        compile: impl Fn(&Path) -> Result<Object, String>,
    ) -> Result<Vec<Object>, String> {
        self.files.iter().map(|file| compile(file)).collect()
    }

    /// The objects are in the order of the files.
    #[cfg(feature = "parallel")]
    fn compile_all(
        &self,
        compile: impl Fn(&Path) -> Result<Object, String> + Sync,
    ) -> Result<Vec<Object>, String> {
        use std::sync::atomic::{AtomicUsize, Ordering};
        let jobs = env::var("NUM_JOBS").ok().and_then(|jobs| jobs.parse().ok());
        let jobs = jobs.unwrap_or(1).clamp(1, self.files.len().max(1));
        let next = AtomicUsize::new(0);
        let work = || {
            let mut done = Vec::new();
            loop {
                let number = next.fetch_add(1, Ordering::Relaxed);
                let Some(file) = self.files.get(number) else {
                    return done;
                };
                done.push((number, compile(file)));
            }
        };
        let mut results = std::thread::scope(|scope| {
            let threads: Vec<_> = (1..jobs).map(|_| scope.spawn(work)).collect();
            let mut results = work();
            for thread in threads {
                match thread.join() {
                    Ok(done) => results.extend(done),
                    Err(panic) => std::panic::resume_unwind(panic),
                }
            }
            results
        });
        results.sort_by_key(|(number, _)| *number);
        results.into_iter().map(|(_, result)| result).collect()
    }

    fn get_args(&self, target: &str) -> Vec<&str> {
        let (format, debug) = parse_triple(target);
        let mut args = vec![format];
        args.extend(self.debug.then_some(debug));
        let unwind = self.unwind && self.nasm.is_none();
        let unwind = unwind && matches!(format, "-fwin64" | "-felf64");
        args.extend(unwind.then_some("--unwind"));
        args.extend(self.reproducible.then_some("--reproducible"));
        args.extend(self.flags.iter().map(String::as_str));
        args
    }

    fn compile_file(
        &self,
        file: &Path,
        flags: &[&str],
        src: &Path,
        dst: &Path,
    ) -> Result<Object, String> {
        let name = file.file_name();
        let name = name.ok_or_else(|| format!("{} is not a file", file.display()))?;
        let object = dst.join(name).with_extension("o");
        fs::create_dir_all(dst).map_err(|e| format!("{}: {e}", dst.display()))?;

        let mut args: Vec<OsString> = flags.iter().map(OsString::from).collect();
        let list = object.with_extension("d");
        if self.rerun_if_changed {
            args.extend(["-MD", "-MF"].map(OsString::from));
            args.push(list.clone().into());
        }
        let files = || -> Result<Vec<String>, String> {
            if !self.rerun_if_changed {
                return Ok(Vec::new());
            }
            let text = fs::read(&list).map_err(|e| format!("{}: {e}", list.display()))?;
            Ok(depend::files(&text))
        };
        args.push(self.source(src.join(file)).into());
        args.push("-o".into());
        args.push(object.clone().into());
        if let Some(nasm) = &self.nasm {
            run(Command::new(nasm).args(args))?;
            return Ok((object, files()?));
        }
        // The optimized program, or the library if the program is absent or cannot start.
        let program = nasm_oxide::PROGRAM.map(|program| Command::new(program).args(&args).status());
        let result = if let Some(Ok(status)) = program {
            match status.code() {
                Some(0) => Ok(()),
                Some(code) => Err(format!("code {code}")),
                None => Err(status.to_string()),
            }
        } else {
            let args: Vec<_> = std::iter::once(OsString::from("nasm"))
                .chain(args)
                .map(os_bytes)
                .collect();
            let code = nasm_oxide::run(&args, &mut StdHost::default());
            match code {
                0 => Ok(()),
                code => Err(format!("code {code}")),
            }
        };
        match result {
            Ok(()) => Ok((object, files()?)),
            Err(error) => Err(format!("{}: nasm failed with {error}", file.display())),
        }
    }

    /// The name of a source for the assembler, which writes it into many objects.
    fn source(&self, path: PathBuf) -> PathBuf {
        if !self.reproducible {
            return path;
        }
        let Ok(current) = env::current_dir() else {
            return path;
        };
        match path.strip_prefix(current) {
            Ok(name) => match name.as_os_str().as_encoded_bytes().first() {
                // Such a name would be an option or a file with options.
                Some(b'-' | b'@') => Path::new(".").join(name),
                _ => name.to_owned(),
            },
            Err(_) => path,
        }
    }

    /// Fails if two sources would write the same object.
    fn check_names(&self) -> Result<(), String> {
        let mut objects = HashMap::new();
        for file in &self.files {
            let mut object = file.file_stem().unwrap_or_default().to_owned();
            // The file systems of these two ignore the case of letters.
            if cfg!(any(windows, target_os = "macos")) {
                object.make_ascii_lowercase();
            }
            if let Some(other) = objects.insert(object, file) {
                if other != file {
                    let (other, file) = (other.display(), file.display());
                    return Err(format!("{other} and {file} would write the same object"));
                }
            }
        }
        Ok(())
    }

    fn archive(&self, output: &Path, target: &str, objects: &[PathBuf]) -> Result<(), String> {
        if let Some(archiver) = &self.archiver {
            let mut command = Command::new(archiver);
            if self.archiver_is_msvc.unwrap_or(cfg!(target_env = "msvc")) {
                let mut out = OsString::from("/OUT:");
                out.push(output);
                command.arg(out);
            } else {
                command.arg("crus").arg(output);
            }
            return run(command.args(objects));
        }
        let mut members = Vec::new();
        for object in objects {
            let data = fs::read(object).map_err(|e| format!("{}: {e}", object.display()))?;
            let name = object.file_name().unwrap_or_default();
            let name = name.to_string_lossy().into_owned();
            members.push(Member { name, data });
        }
        let library = if target.contains("-apple-") {
            archive::bsd(&members)?
        } else {
            archive::gnu(&members)?
        };
        fs::write(output, library).map_err(|e| format!("{}: {e}", output.display()))
    }

    fn get_out_dir(&self) -> PathBuf {
        let variable = || env::var_os("OUT_DIR").expect("OUT_DIR must be set").into();
        self.out_dir.clone().unwrap_or_else(variable)
    }

    fn get_target(&self) -> String {
        let variable = || env::var("TARGET").expect("TARGET must be set");
        self.target.clone().unwrap_or_else(variable)
    }

    /// Fails if the assembler is older than the build script demands.
    fn check_version(&self) -> Result<(), String> {
        let version = match &self.nasm {
            Some(nasm) => get_output(Command::new(nasm).arg("-v"))
                .map_err(|e| format!("Unable to run {}: {e}", nasm.display()))?,
            None => format!("NASM version {}", nasm_oxide::NASM_VERSION),
        };
        let (major, minor, micro) = self.min_version;
        if parse_nasm_version(&version)? < self.min_version {
            return Err(format!(
                "This version of NASM is too old: {}. Required >= {major}.{minor}.{micro}",
                version.trim_end()
            ));
        }
        Ok(())
    }
}

fn parse_nasm_version(version: &str) -> Result<(usize, usize, usize), String> {
    let invalid = || format!("Invalid nasm version '{version}'");
    let number = version.split_whitespace().nth(2).ok_or_else(invalid)?;
    let number = number.split("rc").next().unwrap_or(number);
    let mut parts = number.split('.').map_while(|part| part.parse().ok());
    let major = parts.next().ok_or_else(invalid)?;
    Ok((major, parts.next().unwrap_or(0), parts.next().unwrap_or(0)))
}

fn get_output(command: &mut Command) -> Result<String, String> {
    let output = command.output().map_err(|e| e.to_string())?;
    if output.status.success() {
        Ok(String::from_utf8_lossy(&output.stdout).into_owned())
    } else {
        Err(String::from_utf8_lossy(&output.stderr).into_owned())
    }
}

fn run(command: &mut Command) -> Result<(), String> {
    let status = command.status();
    let status = status.map_err(|e| format!("failed to spawn process: {e}"))?;
    if !status.success() {
        return Err(format!("nonzero exit status: {status}"));
    }
    Ok(())
}

#[cfg(test)]
mod tests;
