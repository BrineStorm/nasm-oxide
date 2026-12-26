"""Compares the time and the memory of two NASM programs on the assembly of rav1e.

    python maint/bench.py ORIGINAL PORT [--format elf64] [--rounds 5] [--core 0] [FILE...]

The programs take turns on every file, and the best time of each counts. It needs the files that
maint/fetch-upstream.sh downloads. The memory is measured on Windows only.
"""
import argparse
import math
import os
import re
import subprocess
import tempfile
import time
from pathlib import Path

root = Path(__file__).resolve().parent.parent / "upstream" / "rav1e"


def peak(process):
    """The largest working set of a finished process in MiB."""
    try:
        import ctypes
        from ctypes import wintypes

        class Counters(ctypes.Structure):
            _fields_ = [("cb", wintypes.DWORD), ("faults", wintypes.DWORD)] + [
                (name, ctypes.c_size_t) for name in "peak now a b c d page page_peak".split()]

        counters = Counters(cb=ctypes.sizeof(Counters))
        handle = wintypes.HANDLE(int(process._handle))
        ctypes.windll.psapi.GetProcessMemoryInfo(handle, ctypes.byref(counters), counters.cb)
        return counters.peak / 2 ** 20
    except (ImportError, AttributeError):
        return 0.0


def pin(core):
    """Keeps this process and its children on one logical core."""
    if hasattr(os, "sched_setaffinity"):
        os.sched_setaffinity(0, {core})
    else:
        import ctypes
        kernel = ctypes.windll.kernel32
        kernel.GetCurrentProcess.restype = ctypes.c_void_p
        process = ctypes.c_void_p(kernel.GetCurrentProcess())
        if not kernel.SetProcessAffinityMask(process, ctypes.c_size_t(1 << core)):
            raise SystemExit("unable to set the core")


def run(program, form, config, source, output):
    args = [program, "--reproducible", "-f", form, f"-I{config}/", "-Isrc/", source, "-o", output]
    start = time.perf_counter()
    process = subprocess.Popen(args, cwd=root)
    code = process.wait()
    spent = time.perf_counter() - start
    if code:
        raise SystemExit(f"{program} failed on {source}")
    return spent * 1000, peak(process)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("programs", nargs=2)
    parser.add_argument("files", nargs="*")
    parser.add_argument("--format", default="elf64")
    parser.add_argument("--rounds", type=int, default=5)
    parser.add_argument("--core", type=int, help="run on this logical core, Windows and Linux")
    options = parser.parse_args()
    if options.core is not None:
        pin(options.core)
    programs = [str(Path(program).resolve()) for program in options.programs]
    script = (root / "build.rs").read_text(encoding="utf-8")
    files = re.findall(r'^ *"(src/x86/.*\.asm)",$', script, re.M)
    if options.files:
        files = [file for file in files if Path(file).stem in options.files]
    config = re.search(r'(%pragma preproc.*?)^"$', script, re.M | re.S).group(1)
    totals, logs = [0.0, 0.0], []
    print("| File | Original, ms | Port, ms | Port / original | Original, MiB | Port, MiB |")
    print("|---|---|---|---|---|---|")
    with tempfile.TemporaryDirectory() as directory:
        prefix = "%define PREFIX 1\n" if options.format == "macho64" else ""
        (Path(directory) / "config.asm").write_text(config + prefix, encoding="utf-8")
        for file in files:
            outputs = [str(Path(directory) / name) for name in ("a.o", "b.o")]
            results = [[], []]
            for _ in range(options.rounds):
                for index in (0, 1):
                    results[index].append(
                        run(programs[index], options.format, directory, file, outputs[index]))
            if Path(outputs[0]).read_bytes() != Path(outputs[1]).read_bytes():
                raise SystemExit(f"the objects of {file} differ")
            (a, b), (c, d) = [
                [min(result[k] for result in half) for half in results] for k in (0, 1)]
            totals = [totals[0] + a, totals[1] + b]
            logs.append(math.log(b / a))
            print(f"| {Path(file).stem} | {a:.0f} | {b:.0f} | {b / a:.2f} | {c:.0f} | {d:.0f} |", flush=True)
    mean = math.exp(sum(logs) / len(logs))
    print(f"\n{len(files)} files, {totals[0]:.0f} ms and {totals[1]:.0f} ms, "
          f"ratio {totals[1] / totals[0]:.2f}, geometric mean {mean:.2f}")


main()
