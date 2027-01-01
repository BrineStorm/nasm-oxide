"""Compares the time of two builds of `tests/image`, with and without assembly.

python3 maint/measure_avif.py WITH WITHOUT PICTURE
"""

import statistics
import subprocess
import sys
from pathlib import Path

ROUNDS = 7


def main():
    programs = {"with": Path(sys.argv[1]).resolve(), "without": Path(sys.argv[2]).resolve()}
    picture = Path(sys.argv[3]).resolve()
    times = {}
    for _ in range(ROUNDS):
        for name, program in programs.items():
            output = subprocess.run([program, picture, name], check=True, capture_output=True, text=True).stdout
            for line in output.splitlines():
                speed, time = map(int, line.split())
                times.setdefault(speed, {}).setdefault(name, []).append(time)
    print("| Speed | Without assembly, ms | With assembly, ms | Faster | Same file |")
    print("|---|---|---|---|---|")
    for speed, found in sorted(times.items()):
        without, fast = (statistics.median(found[name]) for name in ("without", "with"))
        same = Path(f"with-{speed}.avif").read_bytes() == Path(f"without-{speed}.avif").read_bytes()
        print(f"| {speed} | {without:.0f} | {fast:.0f} | {without / fast:.2f} | {'yes' if same else 'no'} |")
    for speed, found in sorted(times.items()):
        print(speed, found)


if __name__ == "__main__":
    main()
