//! The program `ndisasm`.

mod decode;
mod prefix;
mod sync;

use crate::bytes::{at, bfmt, from};
use crate::cmdline::NASM_DATE;
use crate::generated::iflags::{IF_3DNOW, IF_AMD, IF_CYRIX};
use crate::host::{native, strerror};
use crate::numstr;
use crate::x86::tables::Iflags;
use decode::Settings;
use std::fs::File;
use std::io::{self, BufReader, BufWriter, ErrorKind, Read, Seek, SeekFrom, Write};
use std::time::{Duration, SystemTime};
use sync::Sync;

/// The original never looks at more bytes than this for one instruction.
const INSN_MAX: usize = 32;

const USAGE: &str = "\
usage: ndisasm [-aihlruvw] [-b bits] [-o origin] [-s sync...]
               [-e bytes] [-k start,bytes] [-p vendor] file
   -a or -i activates auto (intelligent) sync
   -b 16, -b 32 or -b 64 sets the processor mode
   -u same as -b 32
   -l same as -b 64
   -w wide output (avoids continuation lines)
   -h displays this text
   -r or -v displays the version number
   -e skips <bytes> bytes of header
   -k avoids disassembling <bytes> bytes from position <start>
   -p selects the preferred vendor instruction set (intel, amd, cyrix, idt)
";

/// The byte at this place, or 0 past the end.
fn byte(data: &[u8], index: usize) -> u8 {
    data.get(index).copied().unwrap_or(0)
}

/// Runs the disassembler with the arguments of the program `ndisasm`, the first of which is its
/// name. Returns the exit code. The name `-` stands for `stdin`.
pub fn ndisasm(
    args: &[Vec<u8>],
    stdin: Option<File>,
    stdout: &mut dyn Write,
    stderr: &mut dyn Write,
) -> u8 {
    let mut messages = Vec::new();
    let options = Options::parse(args, &mut messages);
    // Nobody can be told that a message was lost.
    let _ = stderr.write_all(&messages);
    let options = match options {
        Ok(options) => options,
        Err(code) => return code,
    };

    let file = if options.filename == b"-" {
        stdin
    } else {
        match File::open(native(&options.filename)) {
            Ok(file) => Some(file),
            Err(error) => {
                let name = args.first().map_or(&b""[..], Vec::as_slice);
                let reason = strerror(&error);
                let text = bfmt!(
                    name,
                    ": unable to open `",
                    &options.filename,
                    "': ",
                    reason,
                    "\n"
                );
                let _ = stderr.write_all(&text);
                return 1;
            }
        }
    };
    let mut out = BufWriter::new(stdout);
    // A closed output ends the work without a message.
    let code = disassemble(options, Reader::new(file), &mut out).unwrap_or(0);
    let _ = out.flush();
    code
}

struct Options {
    settings: Settings,
    bytes_per_line: usize,
    autosync: bool,
    offset: u64,
    most: u64,
    skip: i64,
    sync: Sync,
    filename: Vec<u8>,
}

impl Options {
    /// Reads the arguments. An error is the exit code.
    fn parse(args: &[Vec<u8>], messages: &mut Vec<u8>) -> Result<Self, u8> {
        let mut options = Self {
            settings: Settings {
                bits: 16,
                prefer: Iflags::default(),
            },
            bytes_per_line: 8,
            autosync: false,
            offset: 0,
            most: u64::MAX,
            skip: 0,
            sync: Sync::default(),
            filename: Vec::new(),
        };
        let name = args.first().map_or(&b""[..], Vec::as_slice);
        let mut named = false;
        let mut args = args.iter().skip(1);
        while let Some(arg) = args.next() {
            if at(arg, 0) != b'-' || arg.len() < 2 {
                if named {
                    messages.extend(bfmt!(name, ": more than one filename specified\n"));
                    return Err(1);
                }
                options.filename.clone_from(arg);
                named = true;
                continue;
            }
            let mut letters = from(arg, 1);
            while let Some((&letter, rest)) = letters.split_first() {
                letters = rest;
                let option = letter.to_ascii_lowercase();
                let bits = &mut options.settings.bits;
                match option {
                    b'a' | b'i' => options.autosync = true,
                    b'h' => {
                        messages.extend(USAGE.bytes());
                        return Err(0);
                    }
                    b'r' | b'v' => {
                        let version = crate::NASM_VERSION;
                        messages.extend(
                            format!("NDISASM version {version} compiled on {NASM_DATE}\n").bytes(),
                        );
                        return Err(0);
                    }
                    b'u' if *bits < 64 => *bits = bits.wrapping_shl(1),
                    b'u' => {}
                    b'l' => *bits = 64,
                    b'w' => options.bytes_per_line = 16,
                    b'z' | b'b' | b'o' | b's' | b'e' | b'k' | b'p' => {
                        let value = if rest.is_empty() {
                            args.next().map(Vec::as_slice)
                        } else {
                            Some(rest)
                        };
                        let error = match value {
                            Some(value) => options.set(option, value, messages),
                            None => Err(bfmt!("`-", &[option][..], "' requires an argument")),
                        };
                        if let Err(text) = error {
                            messages.extend(bfmt!(name, ": ", text, "\n"));
                            // The work goes on after this one.
                            if value.is_none() || option != b'b' {
                                return Err(1);
                            }
                        }
                        break;
                    }
                    _ => {
                        let letter = &[letter][..];
                        messages.extend(bfmt!(name, ": unrecognised option `-", letter, "'\n"));
                        return Err(1);
                    }
                }
            }
        }
        if !named {
            messages.extend(USAGE.bytes());
            return Err(1);
        }
        Ok(options)
    }

    /// Sets an option that has a value. An error is the text of the message.
    fn set(&mut self, option: u8, value: &[u8], messages: &mut Vec<u8>) -> Result<(), Vec<u8>> {
        let mut number = |text: &[u8]| {
            let (value, fits) = numstr::parse(text, true)?;
            if !fits {
                let warning = bfmt!("numeric constant ", text, " does not fit in 64 bits");
                messages.extend(warning);
            }
            Some(value)
        };
        match option {
            b'b' => {
                let value = number(value);
                // The mode that is set so far decides.
                match value.filter(|_| matches!(self.settings.bits, 16 | 32 | 64)) {
                    Some(value) => self.settings.bits = value as i32,
                    None => return Err(b"argument to `-b' should be 16, 32 or 64".to_vec()),
                }
            }
            b'k' => {
                let comma = value.iter().position(|byte| *byte == b',');
                let Some((start, length)) = comma.and_then(|comma| value.split_at_checked(comma))
                else {
                    return Err(b"`-k' requires two numbers separated by a comma".to_vec());
                };
                let region = number(start).zip(number(from(length, 1)));
                let Some((start, length)) = region else {
                    return Err(b"`-k' requires numeric arguments".to_vec());
                };
                self.sync.add(start as u64, length as u64);
            }
            b'p' => {
                let flags: &[u32] = match value {
                    b"intel" => &[],
                    b"amd" => &[IF_AMD, IF_3DNOW],
                    b"cyrix" => &[IF_CYRIX, IF_3DNOW],
                    b"idt" | b"centaur" | b"winchip" => &[IF_3DNOW],
                    _ => return Err(bfmt!("unknown vendor `", value, "' specified with `-p'")),
                };
                self.settings.prefer = Iflags::default();
                for flag in flags {
                    self.settings.prefer.set(*flag, true);
                }
            }
            _ => {
                let Some(value) = number(value) else {
                    return Err(bfmt!("`-", &[option][..], "' requires a numeric argument"));
                };
                match option {
                    b'z' => self.most = value as u64,
                    b'o' => self.offset = value as u64,
                    b's' => self.sync.add(value as u64, 0),
                    _ => self.skip = value,
                }
            }
        }
        Ok(())
    }
}

/// The input, which remembers its end like a file of C does.
struct Reader {
    file: Option<BufReader<File>>,
    seekable: bool,
    position: u64,
    at_end: bool,
}

impl Reader {
    fn new(file: Option<File>) -> Self {
        // Windows reports success for seeking in a pipe, which has no times.
        let times = file.as_ref().and_then(|file| {
            let data = file.metadata().ok()?;
            Some((data.created().ok()?, data.modified().ok()?))
        });
        let nowhere = times.is_none_or(|(created, modified)| {
            let long_ago = Duration::from_secs(300 * 365 * 24 * 60 * 60);
            let old = |time| {
                let age = SystemTime::UNIX_EPOCH.duration_since(time);
                age.is_ok_and(|age| age > long_ago)
            };
            old(created) && old(modified)
        });
        let seekable = !cfg!(windows) || !nowhere;
        Self {
            file: file.map(BufReader::new),
            seekable,
            position: 0,
            at_end: false,
        }
    }

    /// Fills the buffer unless the input ends before. Returns the number of bytes.
    fn read(&mut self, buffer: &mut [u8]) -> usize {
        let mut count = 0usize;
        while let Some(rest) = buffer.get_mut(count..).filter(|rest| !rest.is_empty()) {
            let result = match &mut self.file {
                Some(file) => file.read(rest),
                None => Ok(0),
            };
            match result {
                Ok(0) => {
                    self.at_end = true;
                    break;
                }
                Ok(more) => count = count.saturating_add(more),
                Err(error) if error.kind() == ErrorKind::Interrupted => {}
                Err(_) => break,
            }
        }
        self.position = self.position.wrapping_add(count as u64);
        count
    }

    /// Goes forward by seeking or reading. Returns false at the end of the input.
    fn skip(&mut self, distance: i64) -> bool {
        if distance == 0 {
            return true;
        }
        let target = self.position.wrapping_add(distance as u64);
        if let Some(file) = self.file.as_mut().filter(|_| self.seekable)
            && i64::try_from(target).is_ok()
            && file.seek(SeekFrom::Start(target)).is_ok()
        {
            self.position = target;
            self.at_end = false;
            return true;
        }
        let mut left = u64::try_from(distance).unwrap_or(0);
        let mut junk = [0; 4096];
        while left > 0 {
            let size = junk.len().min(usize::try_from(left).unwrap_or(usize::MAX));
            let count = self.read(junk.get_mut(..size).unwrap_or_default());
            if count < size {
                return false;
            }
            left = left.saturating_sub(count as u64);
        }
        true
    }
}

fn disassemble(options: Options, mut input: Reader, out: &mut dyn Write) -> io::Result<u8> {
    let Options {
        settings,
        bytes_per_line,
        autosync,
        mut offset,
        most,
        skip,
        mut sync,
        ..
    } = options;
    if !input.skip(skip) {
        return Ok(1);
    }

    let mut buffer = [0; INSN_MAX * 2];
    // The bytes from `start` to `end` are read and not written yet.
    let (mut start, mut end) = (0usize, 0usize);
    let mut next = sync.next(offset);
    let mut count = 0;
    let mut done = 0u64;
    let mut eof = false;
    while count > 0 || (done < most && !eof && !input.at_end) {
        let mut size = buffer.len().saturating_sub(end) as u64;
        if next != (0, 0) {
            let waiting = end.saturating_sub(start) as u64;
            size = size.min(next.0.wrapping_sub(offset).wrapping_sub(waiting));
        }
        size = size.min(most.wrapping_sub(done));

        count = 0;
        if size > 0 {
            let limit = end.saturating_add(size as usize);
            count = input.read(buffer.get_mut(end..limit).unwrap_or_default());
            done = done.wrapping_add(count as u64);
            end = end.saturating_add(count);
            eof |= count == 0;
        }

        if next != (0, 0) && offset == next.0 {
            let length = next.1;
            if length != 0 {
                writeln!(out, "{offset:08X}  skipping 0x{length:X} bytes")?;
                offset = offset.wrapping_add(length);
                done = done.wrapping_add(length);
                // A skip that succeeds counts as the end too.
                eof |= input.skip(length as i64);
            }
            (start, end) = (0, 0);
            next = sync.next(offset);
        }

        while end > start && (end.saturating_sub(start) >= INSN_MAX || count == 0) {
            let data = from(&buffer, start);
            let places = autosync.then_some(&mut sync);
            let found = decode::disassemble(data, settings, offset, places);
            let (text, length) = found
                .filter(|(_, length)| {
                    *length <= end.saturating_sub(start)
                        && (next == (0, 0) || *length as u64 <= next.0.wrapping_sub(offset))
                })
                .unwrap_or_else(|| (decode::single_byte(byte(data, 0), settings.bits), 1));
            let bytes = data.get(..length).unwrap_or(data);
            write_line(out, offset, bytes, &text, bytes_per_line)?;
            start = start.saturating_add(length);
            offset = offset.wrapping_add(length as u64);
        }
        if start >= INSN_MAX {
            buffer.copy_within(start..end, 0);
            end = end.saturating_sub(start);
            start = 0;
        }
    }
    Ok(0)
}

/// Writes an instruction with its place and its bytes.
fn write_line(
    out: &mut dyn Write,
    offset: u64,
    bytes: &[u8],
    text: &[u8],
    bytes_per_line: usize,
) -> io::Result<()> {
    let place = format!("{offset:08X}  ");
    out.write_all(place.as_bytes())?;
    let hex = |bytes: &[u8]| -> String { bytes.iter().map(|byte| format!("{byte:02X}")).collect() };
    let mut lines = bytes.chunks(bytes_per_line.max(1));
    let first = hex(lines.next().unwrap_or_default());
    let width = bytes_per_line.saturating_mul(2);
    write!(out, "{first:width$}  ")?;
    out.write_all(text)?;
    out.write_all(b"\n")?;
    for line in lines {
        let width = place.len();
        writeln!(out, "{:>width$}{}", "-", hex(line))?;
    }
    Ok(())
}
