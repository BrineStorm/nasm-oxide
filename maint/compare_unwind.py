#!/usr/bin/env python3
"""Checks that `--unwind` only adds to the objects.

    python3 maint/compare_unwind.py PLAIN UNWIND

Both are directories with the same `win64` objects. In the second one they have the sections `.pdata`
and `.xdata` too. The other sections, their relocations and the symbols have to be the same.
"""

import pathlib
import struct
import sys

TABLES = (".pdata", ".xdata")


def read(path):
    """The sections and the symbols, with names instead of numbers."""
    data = path.read_bytes()
    sections, table, count = struct.unpack_from("<2xH4xII", data)
    strings = table + 18 * count

    def text(place):
        end = data.index(b"\0", strings + place)
        return data[strings + place : end].decode("latin-1")

    headers = []
    for index in range(sections):
        header = struct.unpack_from("<8s6I2HI", data, 20 + 40 * index)
        name = header[0].rstrip(b"\0").decode("latin-1")
        name = text(int(name[1:])) if name.startswith("/") else name
        headers.append((name, header))

    symbols = {}
    index = 0
    while index < count:
        place = table + 18 * index
        name, value, section, kind, storage, more = struct.unpack_from("<8sIhHBB", data, place)
        if name[:4] == bytes(4):
            name = text(struct.unpack("<4xI", name)[0])
        else:
            name = name.rstrip(b"\0").decode("latin-1")
        section = headers[section - 1][0] if section > 0 else section
        rest = data[place + 18 : place + 18 + 18 * more]
        symbols[index] = (name, value, section, kind, storage, rest)
        index += 1 + more

    found = {}
    for name, header in headers:
        size, start, relocations, _, number = header[3:8]
        flags = header[9]
        bytes_ = data[start : start + size] if start else b""
        if flags & 0x0100_0000:
            # The first relocation has the count.
            number = struct.unpack_from("<I", data, relocations)[0]
        places = struct.iter_unpack("<IIH", data[relocations : relocations + 10 * number])
        first = flags >> 24 & 1
        links = [(at, symbols[to], kind) for at, to, kind in list(places)[first:]]
        assert name not in found, f"{path}: two sections {name}"
        found[name] = (size, flags, bytes_, links)
    return found, list(symbols.values())


def main():
    plain, unwind = map(pathlib.Path, sys.argv[1:3])
    names = sorted(path.name for path in plain.glob("*.o"))
    assert names, "no objects"
    tables = 0
    for name in names:
        old, old_symbols = read(plain / name)
        new, new_symbols = read(unwind / name)
        added = sorted(set(new) - set(old))
        assert added in ([], list(TABLES)), f"{name}: new sections {added}"
        tables += len(new[TABLES[0]][2]) // 12 if added else 0
        for section in old:
            assert old[section] == new[section], f"{name}: {section} differs"
        new_symbols = [symbol for symbol in new_symbols if symbol[2] not in TABLES]
        assert old_symbols == new_symbols, f"{name}: the symbols differ"
    print(f"{len(names)} objects are the same, with {tables} tables")


main()
