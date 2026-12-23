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
