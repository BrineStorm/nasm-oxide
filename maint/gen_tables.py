#!/usr/bin/env python3
"""Writes crates/nasm-oxide/src/generated from the tables of the original.

The scripts of the original do the work. This program runs them, reads the C that they
print and stores it in a compact form. It needs Perl and `sh maint/fetch-upstream.sh`.
"""

import re
import struct
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NASM = ROOT / "upstream" / "nasm"
WORK = ROOT / "target" / "tables"
OUT = ROOT / "crates" / "nasm-oxide" / "src" / "generated"
HEADER = "// Written by maint/gen_tables.py from the tables of NASM. Do not edit.\n\n"

MAX_OPERANDS = 5


def perl(script, *args, stdin=None):
    """Runs a script of the original and returns what it prints."""
    command = ["perl", "-I.", "-Iperllib", script, *args]
    source = (NASM / stdin).read_bytes() if stdin else None
    done = subprocess.run(command, cwd=NASM, input=source, capture_output=True)
    if done.returncode != 0:
        raise SystemExit(f"{script} failed:\n{done.stderr.decode()}")
    return done.stdout.decode("latin-1").replace("\r\n", "\n")


def perl_file(script, *args, name):
    """Runs a script that writes a file. `{}` in the arguments is the file."""
    path = WORK / name
    perl(script, *[path.as_posix() if a == "{}" else a for a in args])
    return path.read_text(encoding="latin-1")


def write_text(name, text):
    (OUT / name).write_bytes((HEADER + text.rstrip("\n") + "\n").encode())


def between(text, start, end="};"):
    first = text.index(start)
    first = text.index("{", first) + 1
    return text[first : text.index(end, first)]


def expression(text):
    return " | ".join(part.strip() for part in text.split("|"))


class Numbering:
    """Gives equal values one number, in the order of their first use."""

    def __init__(self):
        self.numbers = {}

    def __call__(self, value):
        return self.numbers.setdefault(value, len(self.numbers))

    def __iter__(self):
        return iter(self.numbers)

    def __len__(self):
        return len(self.numbers)


def instructions():
    xda = (WORK / "insns.xda").as_posix()
    perl("x86/preinsns.pl", "x86/insns.dat", xda)

    def table(kind):
        return perl_file("x86/insns.pl", f"-{kind}", xda, "{}", name=f"insns-{kind}.c")

    names = re.findall(r'^\t"([^"]*)",?$', table("n"), re.M)
    opcodes = re.findall(r"^\tI_(\w+),$", table("i"), re.M)
    opcodes = opcodes[: len(names)]
    if [n.upper() for n in names] != opcodes:
        raise SystemExit("the names and the numbers of the instructions differ")

    codes = re.sub(r"/\*.*?\*/", "", between(table("b"), "nasm_bytecodes["))
    codes = bytes(int(value, 8) for value in codes.replace("\n", "").split(",") if value.strip())

    flags = []
    for line in re.findall(r"^    \{\{(.*?)\}\}", table("fc"), re.M):
        flags.append([int(word, 16) for word in re.findall(r"UINT32_C\((\w+)\)", line)])

    opflags, decoflags, tuples = Numbering(), Numbering(), Numbering()
    opflags("0"), decoflags("0")
    commands = {}
    templates = []
    numbers = {}
    pattern = re.compile(
        r"^\s*\{I_(\w+), (\d), \{([^}]*)\}, (NO_DECORATOR|\{[^}]*\}), "
        r"nasm_bytecodes\+(\d+), (\d+), (\d+)\},$"
    )
    source = table("a")
    for block in re.finditer(r"itemplate instrux_(\w+)\[(\d+)\] = \{\n(.*?)^\};", source, re.M | re.S):
        opcode, count, body = block.group(1), int(block.group(2)), block.group(3)
        first = len(templates)
        for line in body.splitlines():
            if line.lstrip().startswith("/*"):
                continue
            match = pattern.match(line)
            if not match or match.group(1) != opcode:
                raise SystemExit(f"cannot read the template {line}")
            operands = [opflags(expression(v)) for v in match.group(3).split(",")]
            if match.group(4) == "NO_DECORATOR":
                decorators = [0] * MAX_OPERANDS
            else:
                decorators = [decoflags(expression(v)) for v in match.group(4)[1:-1].split(",")]
            if len(operands) != MAX_OPERANDS or len(decorators) != MAX_OPERANDS:
                raise SystemExit(f"wrong number of operands in {line}")
            code, flag, xda_line = (int(match.group(n)) for n in (5, 6, 7))
            if code >= len(codes) or flag >= len(flags):
                raise SystemExit(f"a number is out of range in {line}")
            numbers[line.strip()] = (opcodes.index(opcode), len(templates))
            templates.append(
                struct.pack(
                    "<HHIHH",
                    int(match.group(2)),
                    tuples(tuple(operands + decorators)),
                    code,
                    flag,
                    xda_line,
                )
            )
        if len(templates) - first != count:
            raise SystemExit(f"{opcode} has a wrong number of templates")
        commands[opcode] = (first, count)

    # The list of all instructions tells which of them have no templates.
    listed = re.findall(r"^    \{\s*(\d+), (\w+)(?: /\*.*?\*/)? \}", source, re.M)
    if len(listed) != len(names):
        raise SystemExit("the list of the templates is incomplete")
    for opcode, (count, _) in zip(opcodes, listed):
        if commands.get(opcode, (0, 0))[1] != int(count):
            raise SystemExit(f"{opcode} has a wrong number of templates")

    index = b"".join(struct.pack("<HH", *commands.get(o, (0, 0))) for o in opcodes)
    (OUT / "commands.bin").write_bytes(index)
    (OUT / "templates.bin").write_bytes(b"".join(templates))
    (OUT / "bytecodes.bin").write_bytes(codes)
    (OUT / "iflags.bin").write_bytes(b"".join(struct.pack("<7I", *f) for f in flags))
    (OUT / "operands.bin").write_bytes(b"".join(bytes(t) for t in tuples))

    disassembler(table("d"), numbers, table("i"))

    # Names in the order of the opcodes, each one with its length, and the opcodes
    # sorted by name.
    (OUT / "names.bin").write_bytes(b"".join(bytes([len(n)]) + n.encode() for n in names))
    offsets, offset = [], 0
    for name in names:
        offsets.append(offset)
        offset += len(name) + 1
    order = sorted(range(len(names)), key=lambda i: names[i].encode())
    (OUT / "name_offsets.bin").write_bytes(b"".join(struct.pack("<H", o) for o in offsets))
    (OUT / "name_order.bin").write_bytes(b"".join(struct.pack("<H", i) for i in order))

    text = "use crate::x86::opflags::*;\n\n"
    text += "/// The flags of an operand that the templates use.\n"
    text += f"pub(crate) static OPFLAGS: [u64; {len(opflags)}] = [\n"
    text += "".join(f"    {value},\n" for value in opflags) + "];\n\n"
    text += "/// The decorators of an operand that the templates use.\n"
    text += f"pub(crate) static DECOFLAGS: [u16; {len(decoflags)}] = [\n"
    text += "".join(f"    {value},\n" for value in decoflags) + "];\n\n"
    text += f"pub(crate) const INSTRUCTIONS: usize = {len(names)};\n"
    text += f"pub(crate) const TEMPLATES: usize = {len(templates)};\n"
    text += f"pub(crate) const FLAG_SETS: usize = {len(flags)};\n"
    text += f"pub(crate) const OPERAND_SETS: usize = {len(tuples)};\n"
    text += f"pub(crate) const BYTECODES: usize = {len(codes)};\n"
    write_text("tables.rs", text)

    # Only the instructions that the code of the assembler names get a constant.
    used = set()
    for path in [*NASM.glob("asm/*.c"), NASM / "include" / "insns.h", *NASM.glob("output/*.c")]:
        used.update(re.findall(r"\bI_([A-Z0-9]+)\b", path.read_text(encoding="latin-1")))
    text = "use crate::x86::tables::Opcode;\n\n"
    text += "".join(
        f"pub(crate) const I_{name}: Opcode = Opcode({number});\n"
        for number, name in enumerate(opcodes)
        if name in used
    )
    write_text("opcodes.rs", text)

    numbers = table("fh")
    text = ""
    for name, number, comment in re.findall(r"^#define IF_(\w+)\s+(\d+) /\* (.*?)\s*\*/$", numbers, re.M):
        if comment:
            text += f"/// {comment}\n"
        text += f"pub(crate) const IF_{name}: u32 = {number};\n"
    for name, number in re.findall(r"^#define IF_(\w+)\s+(\d+)$", numbers, re.M):
        text += f"pub(crate) const IF_{name}: usize = {number};\n"
    write_text("iflags.rs", text)


def disassembler(source, numbers, header):
    """The templates for every first byte of an opcode.

    The file has 16-bit words. The first ones point to the maps, a map points to the lists of its
    256 opcodes, and a list has its length and pairs of an instruction and a template. Zero stands
    for a map or a list that does not exist.
    """
    lines = re.findall(r"^\s*(\{I_.*\},)$", between(source, "instrux[]", "\n};"), re.M)
    maps = re.findall(r"^    /\* +\d+ \*/ (\w+),$", between(source, "ndisasm_itable[]", "\n};"), re.M)
    words = [0] * len(maps)
    for number, name in enumerate(maps):
        if name == "NULL":
            continue
        lists = re.findall(r"(\bNULL|\bitbl_\w+),?$", between(source, f"{name}[256]", "\n};"), re.M)
        if len(lists) != 256:
            raise SystemExit(f"{name} has a wrong number of opcodes")
        words[number] = start = len(words)
        words += [0] * 256
        for opcode, entry in enumerate(lists):
            if entry == "NULL":
                continue
            entries = re.findall(r"instrux \+ (\d+)", between(source, f"{entry}[]", "\n};"))
            words[start + opcode] = len(words)
            words.append(len(entries))
            for index in entries:
                words += numbers[lines[int(index)]]
    if len(words) > 0xFFFF:
        raise SystemExit("the disassembler needs larger numbers")
    (OUT / "disasm.bin").write_bytes(struct.pack(f"<{len(words)}H", *words))

    text = f"pub(crate) const MAPS: usize = {len(maps)};\n"
    for name, base in re.findall(r"#define (MAP_BASE_\w+) \((\d+-\d+)\)", header):
        first, second = map(int, base.split("-"))
        text += f"pub(crate) const {name}: u32 = {first - second};\n"
    # The registers of a class in the order of their numbers in the encoding.
    text += "\n"
    tables = re.findall(
        r"nasm_rd_(\w+)\[DISREGTBLSZ\] = \{(.*?)\}",
        perl("x86/regs.pl", "dc", "x86/regs.dat"),
        re.S,
    )
    for name, body in tables:
        registers = [r.strip() for r in body.split(",") if r.strip()]
        if len(registers) != 32:
            raise SystemExit(f"{name} has a wrong number of registers")
        text += f"pub(crate) static RD_{name.upper()}: [i32; 32] = [\n"
        for row in range(0, 32, 8):
            text += "    " + ", ".join(registers[row : row + 8]) + ",\n"
        text += "];\n"
    write_text("disasm.rs", "use crate::generated::registers::*;\n\n" + text)


def registers():
    source = "x86/regs.dat"
    names = re.findall(r'^    "(.*)",?$', perl("x86/regs.pl", "c", source), re.M)
    flags = re.findall(r"^    /\* .*? \*/\s+RN_FLAGS\(\s*(\d+)\) \| (\w+),?$", perl("x86/regs.pl", "fc", source), re.M)
    values = re.findall(r"^\s+(\d+),?\s+/\* .*? \*/$", perl("x86/regs.pl", "vc", source), re.M)
    if not names or len(names) != len(flags) or len(names) != len(values):
        raise SystemExit("the tables of the registers differ in length")
    header = perl("x86/regs.pl", "h", source)
    if "#define EXPR_REG_START 1\n" not in header:
        raise SystemExit("the numbers of the registers have changed")
    order = re.findall(r"^    R_(\w+)(?: = EXPR_REG_START)?,?$", between(header, "enum reg_enum"), re.M)
    if order[: len(names)] != [n.upper() for n in names]:
        raise SystemExit("the order of the registers differs")

    text = "use crate::x86::opflags::*;\n\n"
    text += "/// The name, the flags and the number of every register, starting with number 1.\n"
    text += f"pub(crate) static REGISTERS: [(&str, u64, u8); {len(names)}] = [\n"
    for name, (number, flag), value in zip(names, flags, values):
        text += f'    ("{name}", rn_flags({number}) | {flag}, {value}),\n'
    text += "];\n\n"
    text += "".join(f"pub(crate) const R_{n.upper()}: i32 = {i};\n" for i, n in enumerate(names, 1))
    text += f"pub(crate) const REG_ENUM_LIMIT: i32 = {len(names) + 1};\n"
    write_text("registers.rs", text)
    return names


def keywords(registers):
    names = (WORK / "insns-n.c").as_posix()
    source = perl("asm/tokhash.pl", "c", names, "x86/regs.dat", "asm/tokens.dat")
    text = "use crate::generated::iflags::IF_DFV;\nuse crate::generated::registers::*;\nuse crate::token::*;\n\n"
    rows = []
    for row in re.findall(r'^        \{ "(.*?)", \d+, (\w+), (\w+), (.*?), (\w+) \},$', source, re.M):
        if row[1] != "TOKEN_INSN":
            rows.append(row)
    if sum(r[1] == "TOKEN_REG" for r in rows) != len(registers):
        raise SystemExit("the keywords do not contain all registers")
    rows.sort(key=lambda r: r[0].encode())
    text += "/// Every keyword except the names of the instructions, sorted by name. The fields\n"
    text += "/// are the name, the type of the token, the second number, the flags and the number.\n"
    text += f"pub(crate) static KEYWORDS: [(&str, i32, u32, u32, i32); {len(rows)}] = [\n"
    for name, kind, second, flags, number in rows:
        text += f'    ("{name}", {kind}, {second}, {expression(flags)}, {number}),\n'
    text += "];\n\n"
    longest = re.search(
        r"#define MAX_KEYWORD (\d+)",
        perl("asm/tokhash.pl", "h", names, "x86/regs.dat", "asm/tokens.dat"),
    ).group(1)
    text += "/// The length of the longest keyword, instructions included.\n"
    text += f"pub(crate) const MAX_KEYWORD: usize = {longest};\n"
    write_text("keywords.rs", text)


def directives():
    header = perl_file("nasmlib/perfhash.pl", "h", "asm/directiv.dat", "{}", name="directiv.h")
    entries = re.findall(r"^    D_(\w+),?$", header, re.M)
    text = "/// A directive. The order matters because the classes of directives are ranges.\n"
    text += "#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]\n"
    text += "#[allow(non_camel_case_types)]\n#[repr(u8)]\npub(crate) enum Directive {\n"
    text += "".join(f"    D_{name},\n" for name in entries) + "}\n\n"
    real = [e for e in entries if e == e.upper()]
    rows = sorted((name.lower(), name) for name in real)
    text += "/// The directives sorted by name.\n"
    text += f"pub(crate) static DIRECTIVES: [(&str, Directive); {len(rows)}] = [\n"
    text += "".join(f'    ("{name}", Directive::D_{entry}),\n' for name, entry in rows) + "];\n"
    write_text("directives.rs", text)


def warnings():
    source = perl_file("asm/warnings.pl", "c", "{}", "asm/warnings.dat", name="warnings_c.h")
    header = perl_file("asm/warnings.pl", "h", "{}", "asm/warnings.dat", name="warnings.h")
    indexes = re.findall(r"^    WARN_IDX_(\w+)\s*=\s*(\d+)", header, re.M)
    names = re.findall(r'^    (NULL|".*?"),?$', between(source, "warning_name["), re.M)
    help_ = re.findall(r'^    (NULL|".*"),?$', between(source, "warning_help["), re.M)
    default = re.findall(r"^    WARN_INIT_(\w+),?$", between(source, "warning_default["), re.M)
    alias = re.findall(r'^    \{ (".*?"),\s*WARN_IDX_(\w+)', between(source, "warning_alias["), re.M)
    number = dict((name, int(value)) for name, value in indexes)
    total = len(default)
    if len(names) != total + 1 or len(help_) != total + 1 or len(alias) < total:
        raise SystemExit("the tables of the warnings differ in length")

    def string(value):
        return '""' if value == "NULL" else value

    text = "use crate::error::{WARN_INIT_ERR, WARN_INIT_OFF, WARN_INIT_ON, WARN_SHR};\n\n"
    text += "".join(f"pub(crate) const WARN_IDX_{name}: usize = {value};\n" for name, value in indexes)
    text += "\n"
    for name, value in indexes:
        if name not in ("NONE", "ALL"):
            text += f"pub(crate) const WARN_{name}: u32 = {value} << WARN_SHR;\n"
    text += f"\npub(crate) const NUM_WARNINGS: usize = {total};\n\n"
    text += "/// The name and the description of every class.\n"
    text += f"pub(crate) static WARNING_NAMES: [(&str, &str); {total + 1}] = [\n"
    text += "".join(f"    ({string(n)}, {string(h)}),\n" for n, h in zip(names, help_)) + "];\n\n"
    text += "/// The state of every class at the start.\n"
    text += f"pub(crate) static WARNING_DEFAULT: [u8; {total}] = [\n"
    text += "".join(f"    WARN_INIT_{d},\n" for d in default) + "];\n\n"
    text += "/// The names that the command line and `[warning]` accept, sorted.\n"
    text += f"pub(crate) static WARNING_ALIAS: [(&str, usize); {len(alias)}] = [\n"
    text += "".join(f"    ({name}, {number[index]}),\n" for name, index in alias) + "];\n"
    write_text("warnings.rs", text)


def macros():
    """Repeats the reading part of macros/macros.pl, which writes into the sources."""
    files = [("version.mac", perl("version.pl", "mac", stdin="version"))]
    for folder in ("macros", "output"):
        for path in sorted((NASM / folder).glob("*.mac")):
            files.append((path.name, path.read_text(encoding="latin-1")))
    comment = re.compile(r"""^\s*(([^'";]|"[^"]*"|'[^']*')*?)\s*(;.*)?$""")
    blocks = {}
    packages = []
    for name, text in files:
        lines = iter(text.replace("\r\n", "\n").split("\n"))
        current = None
        for line in lines:
            while line.endswith("\\"):
                line = line[:-1] + next(lines, "")
            line = re.sub(r"\s+", " ", comment.sub(r"\1", line))
            if not line:
                continue
            head = re.match(r"^(OUT|STD|USE):\s*(\S+)", line)
            if head:
                kind, block = head.groups()
                current = blocks.setdefault(f"{kind}_{block}".upper(), [])
                if kind == "USE":
                    packages.append(block)
                    upper = block.upper()
                    current.append(f"%define __?USE_{upper}?__")
                    current.append(f"%defalias __USE_{upper}__ __?USE{upper}?__")
            elif current is None:
                raise SystemExit(f"{name}: macros outside a block")
            else:
                current.append(line)

    data = bytearray()
    ranges = {}
    for block, lines in blocks.items():
        start = len(data)
        for line in lines:
            line = line.encode("latin-1")
            size = len(line)
            while size > 127:
                data.append(size & 127 | 128)
                size >>= 7
            data.append(size)
            data += line
        ranges[block] = f"Stdmac {{ start: {start}, end: {len(data)} }}"

    formats = []
    for path in sorted((NASM / "output").glob("out*.c")):
        source = path.read_text(encoding="latin-1")
        pattern = r'struct ofmt of_\w+ = \{\s*"[^"]*",\s*"(\w+)",[^}]*?\b(\w+)_stdmac,'
        formats += re.findall(pattern, source)

    text = "/// The standard macros. Every line has its length before it.\n"
    text += 'pub(crate) static STDMAC: &[u8] = include_bytes!("stdmac.bin");\n\n'
    text += "/// The place of a package in [`STDMAC`].\n"
    text += "pub(crate) struct Stdmac {\n    pub(crate) start: usize,\n    pub(crate) end: usize,\n}\n\n"
    for block, place in ranges.items():
        if not block.startswith("USE_"):
            text += f"pub(crate) static {block}: Stdmac = {place};\n"
    text += "\n/// The macros of the output formats.\n"
    text += f"pub(crate) static FORMAT_MACROS: [(&str, &Stdmac); {len(formats)}] = [\n"
    text += "".join(f'    ("{name}", &OUT_{block.upper()}),\n' for name, block in formats) + "];\n\n"
    text += "/// The packages of `%use`.\n"
    text += f"pub(crate) static USE_PACKAGES: [(&str, Stdmac); {len(packages)}] = [\n"
    text += "".join(f'    ("{name}", {ranges["USE_" + name.upper()]}),\n' for name in packages) + "];\n"
    write_text("stdmac.rs", text)
    (OUT / "stdmac.bin").write_bytes(data)


def main():
    if not NASM.is_dir():
        raise SystemExit("run `sh maint/fetch-upstream.sh` first")
    WORK.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)
    instructions()
    keywords(registers())
    directives()
    warnings()
    macros()
    for path in sorted(OUT.iterdir()):
        print(f"{path.stat().st_size:8} {path.name}")


if __name__ == "__main__":
    main()
