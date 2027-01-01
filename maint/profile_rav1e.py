#!/usr/bin/env python3
"""Profiles rav1e with perf on Linux and shows whether the samples in assembly have a caller.

    python3 -I maint/profile_rav1e.py FOLDER PROGRAM...

Each program encodes the same video. For each one FOLDER gets a file NAME.folded with a line for every
different stack, in the format of flamegraph.pl. NAME is the target folder of the program.
The file NAME.txt has the whole stack that gdb shows in the middle of a few functions in assembly.
"""

import collections
import pathlib
import re
import subprocess
import sys

WIDTH, HEIGHT, FRAMES = 640, 360, 60
# gdb stops in these functions, this many instructions after their start.
STOPS = [("rav1e_cdef_filter_8x8_avx2", 60), ("rav1e_satd_8x8_avx2", 20), ("rav1e_ipred_z2_8bpc_avx2", 60),
         ("rav1e_cdef_dist_kernel_8x8_sse2", 40), ("rav1e_put_8tap_8bpc_avx512icl", 30), ("rav1e_sad16x16_sse2", 20)]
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


def backtraces(encode):
    """Returns what gdb prints for the stack inside each of the functions of STOPS."""
    texts = []
    for function, steps in STOPS:
        commands = ["set pagination off", "set breakpoint pending on", "set print frame-arguments none",
                    "set print address off", "set language c", f"break *{function}", "run", "delete", f"stepi {steps}", "backtrace"]
        gdb = ["gdb", "-q", "-nx", "-batch", *(part for line in commands for part in ("-ex", line)), "--args", *encode]
        result = subprocess.run(gdb, capture_output=True, text=True, errors="replace", timeout=300)
        lines = result.stdout.splitlines()
        # Without a stack, the messages of gdb say why.
        frames = [line for line in lines if re.match(r"#\d+ |Backtrace stopped", line)] or lines + result.stderr.splitlines()
        texts.append(f"{function}, {steps} instructions after its start\n" + "\n".join(frames) + "\n")
    return "\n".join(texts)


def main():
    folder = pathlib.Path(sys.argv[1])
    folder.mkdir(parents=True, exist_ok=True)
    video = folder / "video.y4m"
    write_video(video)
    print("| Program | Samples in Rust | Of these with a caller | In assembly | Of these with a caller |")
    print("|---|---:|---:|---:|---:|")
    for program in map(pathlib.Path, sys.argv[2:]):
        name = program.parent.parent.name
        data = folder / f"{name}.data"
        record = ["perf", "record", "-q", "-e", "cpu-clock", "-F", "199", "-m", "64M", "--call-graph", "dwarf,65528"]
        encode = [str(program), str(video), "--speed", "6", "--threads", "1", "-y", "-o", "/dev/null"]
        subprocess.run([*record, "-o", str(data), "--", *encode], check=True, stdout=subprocess.DEVNULL)
        counts = stacks(data)
        cells = []
        for assembly in (False, True):
            part = {stack: count for stack, count in counts.items() if bool(ASSEMBLY.match(stack[-1])) == assembly}
            called = sum(count for stack, count in part.items() if len(stack) > 1 and stack[-2] != "[unknown]")
            total = sum(part.values())
            cells.append(f"{total} | {called} ({100 * called / max(total, 1):.1f}%)")
        print(f"| {name} | {' | '.join(cells)} |", flush=True)
        lines = [f"{';'.join(stack)} {count}\n" for stack, count in sorted(counts.items())]
        (folder / f"{name}.folded").write_text("".join(lines))
        (folder / f"{name}.txt").write_text(backtraces(encode))


if __name__ == "__main__":
    main()
