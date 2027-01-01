#!/usr/bin/env python3
"""Profiles rav1e with perf on Linux and shows whether the samples in assembly have their callers.

    python3 -I maint/profile_rav1e.py FOLDER PROGRAM...

Each program encodes the same video. For each one FOLDER gets a file NAME.folded with a line for every
different stack, in the format of flamegraph.pl. NAME is the target folder of the program.
"""

import collections
import pathlib
import re
import subprocess
import sys

WIDTH, HEIGHT, FRAMES = 640, 360, 24
# The functions that start a thread. A whole stack ends at one of them.
STARTS = {"_start", "__libc_start_main", "__libc_start_call_main", "start_thread", "clone3", "__clone3"}
ASSEMBLY = re.compile(r"rav1e_\w+_(mmx|mmxext|sse2|ssse3|sse4|sse41|avx|avx2|avx512icl|avx512|x86_64)(\.\w+)?$")


def write_video(path):
    """Writes smooth shapes that move, with some noise, as Y4M with 8 bits."""
    with open(path, "wb") as file:
        file.write(b"YUV4MPEG2 W%d H%d F24:1 Ip A1:1 C420jpeg\n" % (WIDTH, HEIGHT))
        noise = 1
        for frame in range(FRAMES):
            file.write(b"FRAME\n")
            luma = bytearray()
            for y in range(HEIGHT):
                for x in range(WIDTH):
                    noise = (noise * 1103515245 + 12345) & 0x7FFFFFFF
                    shape = 60 if ((x + 3 * frame) // 40 + (y + frame) // 30) % 2 else 0
                    luma.append(40 + (x + y) * 100 // (WIDTH + HEIGHT) + shape + (noise >> 16) % 6)
            file.write(luma)
            for shift in (0, 7):
                row = bytes(110 + ((x + frame + shift) // 20) % 32 for x in range(WIDTH // 2))
                file.write(row * (HEIGHT // 2))


def stacks(data):
    """Counts the stacks of the samples, each from the outermost function to the innermost one."""
    command = ["perf", "script", "--no-inline", "-F", "ip,sym", "-i", str(data)]
    text = subprocess.run(command, check=True, capture_output=True, text=True, errors="replace").stdout
    counts = collections.Counter()
    for block in re.split(r"\n\s*\n", text):
        names = []
        for line in block.splitlines():
            found = re.match(r"\s*[0-9a-f]+ (.+)$", line)
            if found:
                names.append(found[1].strip().replace(";", ","))
        if names:
            counts[tuple(reversed(names))] += 1
    return counts


def main():
    folder = pathlib.Path(sys.argv[1])
    folder.mkdir(parents=True, exist_ok=True)
    video = folder / "video.y4m"
    write_video(video)
    print("| Program | Samples | In assembly | Of these with all callers |")
    print("|---|---:|---:|---:|")
    for program in map(pathlib.Path, sys.argv[2:]):
        name = program.parent.parent.name
        data = folder / f"{name}.data"
        record = ["perf", "record", "-q", "-e", "cpu-clock", "-F", "299", "--call-graph", "dwarf,32768"]
        encode = [str(program), str(video), "--speed", "6", "--threads", "1", "-y", "-o", "/dev/null"]
        subprocess.run([*record, "-o", str(data), "--", *encode], check=True, stdout=subprocess.DEVNULL)
        counts = stacks(data)
        inside = {stack: count for stack, count in counts.items() if ASSEMBLY.match(stack[-1])}
        whole = sum(count for stack, count in inside.items() if STARTS & set(stack))
        total = sum(inside.values())
        print(f"| {name} | {sum(counts.values())} | {total} | {whole} ({100 * whole / max(total, 1):.1f}%) |", flush=True)
        lines = [f"{';'.join(stack)} {count}\n" for stack, count in sorted(counts.items())]
        (folder / f"{name}.folded").write_text("".join(lines))


if __name__ == "__main__":
    main()
