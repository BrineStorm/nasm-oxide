//! Everything that the assembler asks of the system.

use std::collections::HashMap;
use std::fs::File;
use std::io;
use std::sync::Arc;

/// Files, streams and the environment. Paths are bytes, because NASM takes them from sources.
pub trait Host {
    /// The contents of a file.
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>>;
    /// The contents of a file, or only its first `limit` bytes if it has more. Some files of the
    /// system, such as `/dev/zero`, have no end. A host with such files must not read them whole.
    fn read_limited(&mut self, path: &[u8], limit: u64) -> io::Result<Arc<[u8]>> {
        let _ = limit;
        self.read(path)
    }
    /// Whether a file or a directory is there and may be read.
    fn exists(&mut self, path: &[u8]) -> bool {
        match self.read(path) {
            Ok(_) => true,
            Err(error) => error.kind() == io::ErrorKind::IsADirectory,
        }
    }
    /// The length of a file.
    fn size(&mut self, path: &[u8]) -> io::Result<u64> {
        self.read(path).map(|contents| contents.len() as u64)
    }
    /// Creates an empty file, whose contents come later with [`Host::write`]. A host may keep the
    /// file open until then. A pipe needs that, because its reader stops when it is closed.
    fn open(&mut self, path: &[u8]) -> io::Result<()> {
        self.write(path, b"")
    }
    /// Creates a file or replaces its contents.
    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()>;
    /// Removes a file.
    fn remove(&mut self, path: &[u8]) -> io::Result<()>;
    /// A variable of the environment.
    fn getenv(&mut self, name: &[u8]) -> Option<Vec<u8>>;
    /// Prints to the standard output.
    fn stdout(&mut self, text: &[u8]);
    /// Prints to the standard error stream.
    fn stderr(&mut self, text: &[u8]);
    /// The absolute path without links, or the path itself if there is none.
    fn canonical(&mut self, path: &[u8]) -> Vec<u8> {
        path.to_vec()
    }
    /// Seconds since the Unix epoch, and the offset of the local time in seconds. Without them the macros
    /// with the time are not defined.
    fn now(&mut self) -> Option<(i64, i64)> {
        None
    }
    /// The last change of a file, in the form of [`Host::now`].
    /// Object files in the `obj` format list the sources that have it.
    fn modified(&mut self, path: &[u8]) -> Option<(i64, i64)> {
        let _ = path;
        None
    }
    /// Whether the session has to end now, with a fatal error and the exit code 1. The assembler
    /// asks many times per second. The answer may come from an `AtomicBool` that another thread
    /// sets.
    fn cancelled(&self) -> bool {
        false
    }
    /// Whether paths follow the rules of Windows.
    fn windows_paths(&self) -> bool;
}

/// The real system.
#[derive(Debug, Default)]
pub struct StdHost {
    /// Files without their contents yet.
    open: HashMap<Vec<u8>, File>,
}

#[cfg(unix)]
pub(crate) fn native(path: &[u8]) -> std::path::PathBuf {
    use std::os::unix::ffi::OsStrExt;
    std::ffi::OsStr::from_bytes(path).into()
}

#[cfg(not(unix))]
pub(crate) fn native(path: &[u8]) -> std::path::PathBuf {
    String::from_utf8_lossy(path).into_owned().into()
}

/// A string of the system as bytes, for the programs of this repository. It may change at any time.
#[doc(hidden)]
#[cfg(unix)]
pub fn os_bytes(text: std::ffi::OsString) -> Vec<u8> {
    use std::os::unix::ffi::OsStringExt;
    text.into_vec()
}

/// A string of the system as bytes, for the programs of this repository. It may change at any time.
#[doc(hidden)]
#[cfg(not(unix))]
pub fn os_bytes(text: std::ffi::OsString) -> Vec<u8> {
    text.to_string_lossy().into_owned().into_bytes()
}

impl Host for StdHost {
    /// The standard library does not know the time zone, so the local time is UTC.
    fn now(&mut self) -> Option<(i64, i64)> {
        let time = std::time::SystemTime::now();
        let time = time.duration_since(std::time::UNIX_EPOCH).ok()?;
        Some((i64::try_from(time.as_secs()).ok()?, 0))
    }

    fn modified(&mut self, path: &[u8]) -> Option<(i64, i64)> {
        let time = std::fs::metadata(native(path)).ok()?.modified().ok()?;
        let time = time.duration_since(std::time::UNIX_EPOCH).ok()?;
        Some((i64::try_from(time.as_secs()).ok()?, 0))
    }

    fn canonical(&mut self, path: &[u8]) -> Vec<u8> {
        // On Windows the original keeps links, and the file does not have to exist.
        let full = if cfg!(windows) {
            std::path::absolute(native(path))
        } else {
            std::fs::canonicalize(native(path))
        };
        full.map_or_else(|_| path.to_vec(), |full| os_bytes(full.into()))
    }

    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>> {
        std::fs::read(native(path)).map(Arc::from)
    }

    fn read_limited(&mut self, path: &[u8], limit: u64) -> io::Result<Arc<[u8]>> {
        use std::io::Read;
        let file = File::open(native(path))?;
        let size = file.metadata().map_or(0, |data| data.len()).min(limit);
        let mut contents = Vec::new();
        contents.try_reserve_exact(usize::try_from(size).unwrap_or(usize::MAX))?;
        file.take(limit).read_to_end(&mut contents)?;
        Ok(contents.into())
    }

    fn exists(&mut self, path: &[u8]) -> bool {
        let path = native(path);
        // Opening a pipe would wait for its writer.
        std::fs::metadata(&path).is_ok_and(|data| !data.is_file() || File::open(&path).is_ok())
    }

    fn size(&mut self, path: &[u8]) -> io::Result<u64> {
        use std::io::{Seek, SeekFrom};
        let path = native(path);
        let data = std::fs::metadata(&path)?;
        if data.is_file() {
            Ok(data.len())
        } else if data.is_dir() {
            Err(io::ErrorKind::IsADirectory.into())
        } else {
            File::open(&path)?.seek(SeekFrom::End(0))
        }
    }

    fn open(&mut self, path: &[u8]) -> io::Result<()> {
        let file = File::create(native(path))?;
        self.open.insert(path.to_vec(), file);
        Ok(())
    }

    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()> {
        use std::io::Write;
        match self.open.remove(path) {
            Some(mut file) => file.write_all(contents),
            None => std::fs::write(native(path), contents),
        }
    }

    fn remove(&mut self, path: &[u8]) -> io::Result<()> {
        self.open.remove(path);
        std::fs::remove_file(native(path))
    }

    fn getenv(&mut self, name: &[u8]) -> Option<Vec<u8>> {
        // The standard library may panic on a name like this one.
        if name.is_empty() || name.contains(&b'=') || name.contains(&0) {
            return None;
        }
        std::env::var_os(native(name)).map(os_bytes)
    }

    fn stdout(&mut self, text: &[u8]) {
        use std::io::Write;
        let mut stream = io::stdout().lock();
        // A message that cannot be written is lost.
        let _ = stream.write_all(text).and_then(|()| stream.flush());
    }

    fn stderr(&mut self, text: &[u8]) {
        use std::io::Write;
        let _ = io::stderr().lock().write_all(text);
    }

    fn windows_paths(&self) -> bool {
        cfg!(windows)
    }
}

/// The text of a system error, in the words of Linux on every system.
pub(crate) fn strerror(error: &io::Error) -> String {
    use io::ErrorKind;
    let text = match error.kind() {
        ErrorKind::NotFound => "No such file or directory",
        ErrorKind::PermissionDenied => "Permission denied",
        ErrorKind::AlreadyExists => "File exists",
        ErrorKind::IsADirectory => "Is a directory",
        ErrorKind::NotADirectory => "Not a directory",
        ErrorKind::ReadOnlyFilesystem => "Read-only file system",
        ErrorKind::StorageFull => "No space left on device",
        ErrorKind::InvalidInput => "Invalid argument",
        ErrorKind::OutOfMemory => "Cannot allocate memory",
        ErrorKind::BrokenPipe => "Broken pipe",
        // Rust 1.85 reports this kind, and code can name it since Rust 1.87.
        kind if format!("{kind:?}") == "InvalidFilename" => {
            if cfg!(windows) {
                "Invalid argument"
            } else {
                "File name too long"
            }
        }
        _ => {
            let text = error.to_string();
            let end = text.find(" (os error ").unwrap_or(text.len());
            return text.get(..end).unwrap_or_default().to_owned();
        }
    };
    text.to_owned()
}

#[cfg(test)]
mod tests {
    use super::{Host, StdHost, strerror};
    use std::fs;

    #[test]
    fn a_long_name_has_its_own_error() {
        let error = fs::File::open("a".repeat(5000)).unwrap_err();
        let expected = if cfg!(windows) {
            "Invalid argument"
        } else {
            "File name too long"
        };
        assert_eq!(strerror(&error), expected);
    }

    #[test]
    fn a_file_is_opened_once() {
        let dir = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../target/tmp/host");
        fs::create_dir_all(&dir).unwrap();
        let [name, moved] = ["a", "b"].map(|name| dir.join(name));
        let _ = fs::remove_file(&moved);
        let path = name.to_str().unwrap().as_bytes();

        let mut host = StdHost::default();
        host.open(path).unwrap();
        // The contents go into the same file under its new name, so nothing is opened again.
        fs::rename(&name, &moved).unwrap();
        host.write(path, b"text").unwrap();
        assert_eq!(fs::read(&moved).unwrap(), b"text");
        assert!(!name.exists());

        host.open(path).unwrap();
        host.remove(path).unwrap();
        assert!(!name.exists());
    }

    #[cfg(unix)]
    #[test]
    fn a_pipe_gets_the_whole_output() {
        let dir = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../target/tmp/pipe");
        fs::create_dir_all(&dir).unwrap();
        let [pipe, source] = ["pipe", "a.asm"].map(|name| dir.join(name));
        let _ = fs::remove_file(&pipe);
        let made = std::process::Command::new("mkfifo").arg(&pipe).status();
        assert!(made.unwrap().success());
        fs::write(&source, "db 'text'\n").unwrap();
        let reader = std::thread::spawn({
            let pipe = pipe.clone();
            move || fs::read(pipe).unwrap()
        });
        let args = [
            "nasm",
            "-o",
            pipe.to_str().unwrap(),
            source.to_str().unwrap(),
        ];
        let args = args.map(|arg| arg.as_bytes().to_vec());
        assert_eq!(crate::run(&args, &mut StdHost::default()), 0);
        assert_eq!(reader.join().unwrap(), b"text");
    }
}
