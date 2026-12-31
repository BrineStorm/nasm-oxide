#!/usr/bin/env python3
"""Checks that `--unwind` only adds to the objects.

    python3 maint/compare_unwind.py PLAIN UNWIND

Both are directories with the same `win64` or `elf64` objects. In the second one they have the sections
`.pdata` and `.xdata` or the section `.eh_frame` too. The other sections, their relocations and the
symbols have to be the same.
"""

import collections
import pathlib
import re
import struct
import sys

TABLES = ((".pdata", 0), (".xdata", 0))
FRAMES = ".eh_frame"


def beyond(number, count):
    """What a relocation refers to if its number is after the last symbol. The sections for `--unwind`
    add symbols, so only the distance to the end is the same."""
    return "after the symbols", number - count


def read(data):
    """The sections and the symbols, with names instead of numbers. Sections with the same name also
    get a number."""
    sections, table, count = struct.unpack_from("<2xH4xII", data)
    strings = table + 18 * count

    def text(place):
        end = data.find(b"\0", strings + place)
        return data[strings + place : end].decode("latin-1")

    headers = []
    numbers = collections.Counter()
    for index in range(sections):
        header = struct.unpack_from("<8s6I2HI", data, 20 + 40 * index)
        name = header[0].rstrip(b"\0").decode("latin-1")
        name = text(int(name[1:])) if re.fullmatch("/[0-9]+", name) else name
        headers.append(((name, numbers[name]), header))
        numbers[name] += 1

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
        links = [(at, symbols[to] if to < count else beyond(to, count), kind)
                 for at, to, kind in list(places)[first:]]
        found[name] = (size, flags, bytes_, links)
    return found, list(symbols.values())


def read_elf(data):
    """The same for an `elf64` object. Sections with the same name also get a number."""
    start, count, names = struct.unpack_from("<40xQ12xHH", data)
    # The first header has the numbers that are too large for this place.
    size, link = struct.unpack_from("<32xQI", data, start)
    count = count or size
    names = link if names == 0xFFFF else names
    headers = [struct.unpack_from("<2I4Q2I2Q", data, start + 64 * index) for index in range(count)]

    def contents(header):
        return b"" if header[1] == 8 else data[header[4] : header[4] + header[5]]

    def text(strings, place):
        return strings[place : strings.index(b"\0", place)].decode("latin-1")

    sections = []
    numbers = collections.Counter()
    strings = contents(headers[names])
    for header in headers:
        name = text(strings, header[0])
        sections.append((name, numbers[name]))
        numbers[name] += 1
    large = [number for header in headers if header[1] == 18
             for number, in struct.iter_unpack("<I", contents(header))]
    symbols = []
    for header in headers:
        if header[1] == 2:
            strings = contents(headers[header[6]])
            for name, info, other, section, value, size in struct.iter_unpack("<I2BH2Q", contents(header)):
                if section == 0xFFFF:
                    section = sections[large[len(symbols)]]
                elif section < 0xFF00:
                    section = sections[section]
                symbols.append((text(strings, name), value, section, info, other, size))
    found = {}
    for name, header in zip(sections, headers):
        kind, flags, _, _, size, link, info, align, entry = header[1:]
        # The first one has the number of sections when there are many.
        if kind in (0, 2, 3, 18):
            continue
        bytes_ = contents(header)
        if kind == 4:
            info = sections[info]
            count = len(symbols)
            bytes_ = [(at, symbols[to >> 32] if to >> 32 < count else beyond(to >> 32, count),
                       to & 0xFFFF_FFFF, more)
                      for at, to, more in struct.iter_unpack("<2Qq", bytes_)]
        elif kind == 17:
            # A group has the numbers of its symbol and of its sections.
            info = symbols[info]
            numbers = [number for number, in struct.iter_unpack("<I", bytes_)]
            bytes_ = numbers[:1] + [sections[number] for number in numbers[1:]]
        else:
            link = sections[link]
        found[name] = (kind, flags, size, link if kind not in (4, 17) else None, info, align, entry, bytes_)
    return found, symbols


def frames(plain, unwind):
    """The number of functions in `.eh_frame`, which only the second object has."""
    old, old_symbols = read_elf(plain)
    new, new_symbols = read_elf(unwind)
    added = sorted(set(new) - set(old))
    ours = [(FRAMES, 0), (".rela" + FRAMES, 0)]
    assert added in ([], ours), f"new sections {added}"
    for section in old:
        assert old[section] == new.get(section), f"{section} differs"
    if added:
        new_symbols = [symbol for symbol in new_symbols if symbol[2] != ours[0]]
    assert old_symbols == new_symbols, "the symbols differ"
    return len(new[ours[1]][-1]) if added else 0


def tables(plain, unwind):
    """The number of tables that the second object has in addition. Any other difference between
    the objects is an `AssertionError`."""
    if plain[:4] == b"\x7fELF":
        return frames(plain, unwind)
    old, old_symbols = read(plain)
    new, new_symbols = read(unwind)
    added = sorted(set(new) - set(old))
    assert added in ([], list(TABLES)), f"new sections {added}"
    for section in old:
        assert old[section] == new.get(section), f"{section} differs"
    if added:
        new_symbols = [symbol for symbol in new_symbols if symbol[2] not in TABLES]
    assert old_symbols == new_symbols, "the symbols differ"
    return len(new[TABLES[0]][2]) // 12 if added else 0


def main():
    plain, unwind = map(pathlib.Path, sys.argv[1:3])
    names = sorted(path.name for path in plain.glob("*.o"))
    assert names, "no objects"
    count = 0
    for name in names:
        try:
            count += tables((plain / name).read_bytes(), (unwind / name).read_bytes())
        except AssertionError as error:
            sys.exit(f"{name}: {error}")
    print(f"{len(names)} objects are the same, with {count} tables")


if __name__ == "__main__":
    main()
