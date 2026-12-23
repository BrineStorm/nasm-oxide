//! Everything that the assembler asks of the system.

use std::io;
use std::sync::Arc;

/// Files, streams and the environment. Paths are bytes, because NASM takes them from sources.
pub trait Host {
    /// The contents of a file.
    fn read(&mut self, path: &[u8]) -> io::Result<Arc<[u8]>>;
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
    /// Seconds from 1970 to now, and those to add for the local time. Without them the macros
    /// with the time are not defined.
    fn now(&mut self) -> Option<(i64, i64)> {
        None
    }
    /// Whether paths follow the rules of Windows.
    fn windows_paths(&self) -> bool;
}

/// The real system.
#[derive(Clone, Copy, Debug, Default)]
pub struct StdHost;

#[cfg(unix)]
fn native(path: &[u8]) -> std::path::PathBuf {
    use std::os::unix::ffi::OsStrExt;
    std::ffi::OsStr::from_bytes(path).into()
}

#[cfg(not(unix))]
fn native(path: &[u8]) -> std::path::PathBuf {
    String::from_utf8_lossy(path).into_owned().into()
}

/// A string of the system as bytes.
#[cfg(unix)]
pub fn os_bytes(text: std::ffi::OsString) -> Vec<u8> {
    use std::os::unix::ffi::OsStringExt;
    text.into_vec()
}

/// A string of the system as bytes.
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

    fn write(&mut self, path: &[u8], contents: &[u8]) -> io::Result<()> {
        std::fs::write(native(path), contents)
    }

    fn remove(&mut self, path: &[u8]) -> io::Result<()> {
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
        ErrorKind::InvalidFilename if !cfg!(windows) => "File name too long",
        ErrorKind::InvalidInput | ErrorKind::InvalidFilename => "Invalid argument",
        ErrorKind::OutOfMemory => "Cannot allocate memory",
        ErrorKind::BrokenPipe => "Broken pipe",
        _ => {
            let text = error.to_string();
            let end = text.find(" (os error ").unwrap_or(text.len());
            return text.get(..end).unwrap_or_default().to_owned();
        }
    };
    text.to_owned()
}
