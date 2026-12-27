#!/usr/bin/env python3
"""Writes the first inputs of the fuzz targets, made from the sources of the tests.

    python3 -I fuzz/seeds.py DIRECTORY

Every target gets a folder of its own in the directory. The sources are the cases of
crates/nasm-oxide/tests/cases, whose format is described in tests/messages.rs.
"""

import hashlib
import re
import sys
from pathlib import Path

CASES = Path(__file__).resolve().parent.parent / "crates/nasm-oxide/tests/cases"
# A longer input makes the fuzzer slow. The workflow gives it the same limit.
LONGEST = 4000
# More inputs would take a large part of the time of a run.
MOST = 1500
# The order in fuzz_targets/objects.rs.
FORMATS = ["elf64", "elf64 -g", "win64", "win64 -g", "macho64", "macho64 -g"]
# The sources of the option --unwind are functions of the calling convention of Windows.
FUNCTIONS = [
    "default rel\nglobal f\nsection .text\nf:\n push rbx\n sub rsp, 32\n nop\n add rsp, 32\n"
    " pop rbx\n ret\n",
    "global g\nsection .text\ng:\n push rbp\n mov rbp, rsp\n and rsp, -32\n sub rsp, 200\n"
    " movaps [rsp+16], xmm6\n movaps xmm6, [rsp+16]\n mov rsp, rbp\n pop rbp\n ret\n",
    "section .text align=16\nh: mov [rsp+8], rsi\n sub rsp, 0x1000\n jmp .x\n.x: add rsp, 0x1000\n"
    " ret\nsection .pdata\n dd h, .e\nsection .xdata\n dd 1\n",
]


def raw(text):
    """The bytes of a text that shows those outside of UTF-8 as <xFF>."""
    parts = re.split(r"<x([0-9A-F]{2})>", text)
    return b"".join(
        bytes([int(part, 16)]) if index % 2 else part.encode() for index, part in enumerate(parts)
    )


def cases():
    """The options and the source of every case."""
    for path in sorted(CASES.glob("*.asm")):
        text = path.read_text(encoding="utf-8")
        for case in ("\n" + text).split("\n;;;;")[1:]:
            options, _, source = case.partition("\n")
            yield options.split(), raw(source)


def code():
    """The bytes that the listings show."""
    for path in sorted(CASES.glob("*.txt")):
        text = path.read_text(encoding="utf-8")
        yield from re.findall(r"^ +\d+ [0-9A-F]{8} ((?:[0-9A-F]{2})+)", text, re.M)


def spread(items, most):
    """At most so many of them, from all parts of the list."""
    return items[:: -(-len(items) // most)] if len(items) > most else items


def write(root, target, inputs):
    folder = root / target
    folder.mkdir(parents=True, exist_ok=True)
    inputs = [data for data in dict.fromkeys(inputs) if len(data) <= LONGEST]
    assert inputs, f"no inputs for {target}"
    chosen = spread(inputs, MOST)
    for data in chosen:
        (folder / hashlib.sha1(data).hexdigest()).write_bytes(data)
    print(f"{target}: {len(chosen)} inputs")


def main():
    root = Path(sys.argv[1])
    every = list(cases())
    sources = list(dict.fromkeys(source for _, source in every))
    write(root, "bin", sources)
    write(root, "preproc", sources)
    write(root, "objects", (bytes([n % len(FORMATS)]) + s for n, s in enumerate(sources)))
    write(root, "budget", (bytes([n % 10, n // 10 % 8]) + s for n, s in enumerate(sources)))
    functions = [function.encode() for function in FUNCTIONS]
    write(root, "unwind", functions + [s for options, s in every if "win64" in options])

    # The options stay the way they are, and every fourth case has them in a response file or in
    # the variable of the environment.
    arguments = []
    for number, (options, source) in enumerate(every):
        lines = "\n".join(options)
        names = "\n-o\na.out\na.asm"
        text = [
            lines + names,
            lines + names + "\n-l\na.lst\n-MD\na.d",
            "-@\nr.txt" + names + "\n;;;+ r.txt\n" + lines,
            names.strip() + "\n;;;+ NASMENV\n" + " ".join(options),
        ][number % 4]
        arguments.append(text.encode() + b"\n;;;+ a.asm\n" + source)
    write(root, "arguments", arguments)

    lines = [bytes.fromhex(line) for line in code()]
    pieces = [b"".join(lines[n : n + 8]) for n in range(0, len(lines), 8)]
    options = [b"-b64", b"-b32", b"-b16", b"-b64 -o0x1000 -s0x1004 -a", b"-b32 -pamd -e2"]
    disassembled = (options[n % len(options)] + b"\n" + s for n, s in enumerate(pieces))
    write(root, "ndisasm", disassembled)


if __name__ == "__main__":
    main()
