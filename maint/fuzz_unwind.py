#!/usr/bin/env python3
"""Checks the tables from `--unwind` with random functions, on Windows and on Linux.

Every function follows the calling convention by construction. The program in tests/unwind runs it
instruction by instruction, and Windows or libgcc unwinds the stack at each one. The registers have
to be those of the caller every time.
"""

import argparse
import os
import random
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LINUX = sys.platform.startswith("linux")
KEPT = ["rbx", "rbp", "rsi", "rdi", "r12", "r13", "r14", "r15"]
VOLATILE = ["rax", "rcx", "rdx", "r8", "r9", "r10", "r11"]
if LINUX:
    KEPT = ["rbx", "rbp", "r12", "r13", "r14", "r15"]
    VOLATILE += ["rsi", "rdi"]
FORMAT = "elf64" if LINUX else "win64"
# The bytes at the top of the stack that belong to the function that is called.
SHADOW = 0 if LINUX else 32
# The bytes below the top of the stack that a function may use.
RED_ZONE = 128 if LINUX else 0
# The highest share of functions with a warning, in percent. Random functions have about 14 on Linux
# and 24 on Windows, and a change that takes away many correct tables goes above the limit.
MOST_WARNED = 18 if LINUX else 30
# With fewer functions the share depends too much on chance.
ENOUGH = 2000
NAMES = {
    "rax": ("eax", "ax", "al"),
    "rbx": ("ebx", "bx", "bl"),
    "rcx": ("ecx", "cx", "cl"),
    "rdx": ("edx", "dx", "dl"),
    "rsi": ("esi", "si", "sil"),
    "rdi": ("edi", "di", "dil"),
    "rbp": ("ebp", "bp", "bpl"),
}

HEAD = """default rel
bits 64

section .bss
align 16
callback: resq 1
scratch: resb 64
counters: resd 64

section .data
align 8
coin: dq 0x{coin:016X}

section .text
align 16
global set_callback
set_callback:
    mov [callback], {second}
    ret

align 16
global tail
tail:
    mov eax, 1
    ret
"""


def part(register, size):
    """The name of the lower part of a register."""
    if size == 8:
        return register
    index = {4: 0, 2: 1, 1: 2}[size]
    if register in NAMES:
        return NAMES[register][index]
    return register + "dwb"[index]


class Function:
    """One function. `depth` is the distance of `rsp` from the return address."""

    def __init__(self, rng, name, labels, inner=False):
        self.rng = rng
        self.name = name
        self.inner = inner
        self.labels = labels
        self.out = []
        self.late = []
        self.depth = 0
        self.extra = 0
        self.free = []
        self.clobbers = []
        self.vectors = []
        # Places for registers that only some ways through the function save.
        self.lazy = []
        # The registers that are there now, with the place of the condition.
        self.active = []
        self.switched = inner
        # Whether the local part of the stack stays below its top.
        self.leaf = False
        # Whether vectors may be wrong in the callers, as the documentation says.
        self.inexact = False
        # The same for a function where a label follows a call that never returns.
        self.runs_on = False
        self.budget = rng.choice([3, 6, 12, 25]) if not inner else 3
        self.make()

    # Text.

    def chance(self, percent):
        return self.rng.random() * 100 < percent

    def add(self, line):
        self.out.append("    " + line)

    def label(self):
        self.labels[0] += 1
        return f".l{self.labels[0]}"

    def place(self, label):
        self.out.append(label + ":")

    # The start and the end.

    def make(self):
        rng = self.rng
        count = min(rng.choice([0, 1, 1, 2, 3, 4, 6, 8]), len(KEPT))
        saved = rng.sample(KEPT, count)
        self.frame = None
        self.align = 0
        self.old_top = None
        self.dynamic = False
        methods = {}
        for register in saved:
            methods[register] = rng.choice(["push", "push", "push", "slot", "home"])
        if self.chance(25):
            self.align = rng.choice([16, 32, 64, 128])
        # A table can not reach both parts of the stack, so most aligned functions have one.
        homes = [8, 16, 24, 32] if not self.align or self.chance(15) else []
        homes = homes if SHADOW else []
        rng.shuffle(homes)
        self.homes = []
        for register in saved:
            if methods[register] == "home":
                if homes:
                    self.homes.append((register, homes.pop()))
                else:
                    methods[register] = "push"
        pushed = [register for register in saved if methods[register] == "push"]
        slots = [register for register in saved if methods[register] == "slot"]
        if pushed and self.chance(45):
            self.frame = "rbp" if "rbp" in pushed else rng.choice(pushed)
        if self.frame and not self.align and self.chance(35):
            self.dynamic = True

        if self.chance(20):
            self.early_return()
        homes = list(self.homes)
        items = [("push", register) for register in pushed]
        for _ in range(rng.choice([0, 0, 0, 1, 2])):
            items.insert(rng.randrange(len(items) + 1), ("fill", rng.choice([8, 8, 16, 40])))
        self.items = items
        frame_after = None
        if self.frame:
            first = items.index(("push", self.frame))
            frame_after = rng.choice([first, first, rng.randrange(first, len(items))])
        for index, (kind, value) in enumerate(items):
            while homes and self.chance(50):
                self.save_home(homes.pop())
            if kind == "push":
                self.add(f"push {value}")
                self.depth += 8
                if value != self.frame:
                    self.clobbers.append(value)
            else:
                self.lower(value)
            if index == frame_after:
                self.set_frame()
            self.maybe_filler(20)
        while homes:
            self.save_home(homes.pop())

        # The local part of the stack, a mix of saved registers and other values.
        chunks = [("slot", register, 8) for register in slots]
        for number in rng.sample(range(6, 16), rng.choice([0, 0, 0, 1, 2, 4])) if SHADOW else []:
            chunks.append(("vector", number, 16))
        for _ in range(rng.choice([0, 1, 2, 4])):
            chunks.append(("free", None, 8 * rng.randrange(1, 6)))
        others = [register for register in KEPT if register not in saved]
        for register in rng.sample(others, min(len(others), rng.choice([0, 0, 0, 1, 2]))):
            chunks.append(("lazy", register, 16))
        if self.align and not (self.frame and self.chance(60)):
            # Without a table for the parts where only rax has the address.
            tops = VOLATILE if self.chance(10) else VOLATILE[1:]
            self.old_top = rng.choice(tops + self.clobbers)
            chunks.append(("top", None, 8))
        rng.shuffle(chunks)
        size = SHADOW
        layout = []
        for kind, value, length in chunks:
            if kind == "vector" and self.chance(85):
                size = (size + 15) // 16 * 16
            layout.append((kind, value, size))
            if kind == "free":
                self.free.append((size, length))
            elif kind == "lazy":
                self.lazy.append((value, size))
            size += length
        size += rng.choice([0, 0, 0, 8, 64, 240, 4096])
        size = (size + 7) // 8 * 8
        if self.align:
            size = (size + self.align - 1) // self.align * self.align
        elif (self.depth + size) % 16 != 8:
            size += 8
        self.local = size
        self.layout = layout
        if not (chunks or self.align or self.dynamic) and self.chance(40):
            self.local = 0
        self.before = self.depth
        plain = RED_ZONE and self.local and not (self.align or self.dynamic)
        self.leaf = bool(plain and self.local <= RED_ZONE and self.chance(40))
        # Some registers are in the stack before `rsp` moves over them.
        early = []
        if plain and not self.leaf and self.chance(40):
            early = [item for item in layout if item[0] == "slot" and size - item[2] <= RED_ZONE]
            for _, register, offset in early:
                self.add(f"mov [rsp{offset - size:+}], {register}")
                self.clobbers.append(register)
                self.maybe_filler(20)
        if self.old_top:
            self.add(f"mov {self.old_top}, rsp")
        if self.align:
            self.add(f"and rsp, -{self.align}")
        if self.local and not self.leaf:
            if self.align:
                self.add(self.lowering(self.local))
            elif early:
                self.add(self.lowering(self.local))
                self.depth += self.local
            else:
                self.lower(self.local)
        self.depth = None if self.align else self.depth
        order = [item for item in layout if item not in early]
        rng.shuffle(order)
        for kind, value, offset in order:
            if kind == "slot":
                self.add(f"mov {self.at(offset)}, {value}")
                self.clobbers.append(value)
            elif kind == "vector":
                same = offset % 16 == 0 and (self.align or (self.before + size) % 16 == 8)
                move = rng.choice(["movaps", "movdqa"]) if same and self.chance(70) else "movups"
                self.add(f"{move} {self.at(offset)}, xmm{value}")
                self.vectors.append(value)
            elif kind == "top":
                self.add(f"mov {self.at(offset)}, {self.old_top}")
            self.maybe_filler(20)
        if self.dynamic:
            self.add(f"mov eax, {16 * rng.randrange(1, 9)}")
            self.add("sub rsp, rax")
        self.inexact |= bool(SHADOW and (self.align or self.frame))
        self.body(0)
        self.leave()
        # Parts behind the end can add more of them.
        while self.late:
            block = self.late.pop(rng.randrange(len(self.late)))
            block()

    def early_return(self):
        label = self.label()
        self.toss()
        self.add(f"{self.rng.choice(['jc', 'jnc'])} {label}")
        if self.chance(50):
            self.add("ret")
            self.place(label)
        else:
            self.late.append(lambda: (self.place(label), self.add("ret")))

    def save_home(self, home):
        register, offset = home
        self.add(f"mov [rsp+{self.depth + offset}], {register}")
        self.clobbers.append(register)

    def set_frame(self):
        offset = self.rng.choice([0, 0, 0, -32, 16, 128])
        if offset == 0 and self.chance(80):
            self.add(f"mov {self.frame}, rsp")
        else:
            self.add(f"lea {self.frame}, [rsp{offset:+}]")
        # The distance of the frame from the return address.
        self.framed = self.depth - offset

    def lowering(self, size):
        return self.rng.choice(
            [f"sub rsp, {size}", f"sub rsp, {size}", f"add rsp, -{size}", f"lea rsp, [rsp-{size}]"]
        )

    def raising(self, size):
        return self.rng.choice(
            [f"add rsp, {size}", f"add rsp, {size}", f"sub rsp, -{size}", f"lea rsp, [rsp+{size}]"]
        )

    def lower(self, size):
        if size <= 16 and self.chance(50):
            for _ in range(size // 8):
                self.add("push " + self.rng.choice(["rax", "rcx", "7", "0x12345", "r11"]))
        else:
            self.add(self.lowering(size))
        self.depth += size

    def at(self, offset):
        """A place in the local part of the stack."""
        if self.frame and not self.align and (self.dynamic or self.chance(40)):
            bottom = self.before + self.local
            return f"[{self.frame}{self.framed - bottom + offset:+}]"
        if self.leaf:
            return f"[rsp{offset - self.local:+}]"
        return f"[rsp+{offset + self.extra}]"

    def leave(self, tail=None):
        """Restores all registers and returns. The state for the code after it stays the same."""
        rng = self.rng
        assert self.extra == 0
        for register, offset, condition in reversed(self.active):
            self.load_lazy(register, offset, condition)
        depth = self.depth
        order = [item for item in self.layout if item[0] in ("slot", "vector")]
        rng.shuffle(order)
        late = []
        for kind, value, offset in order:
            near = self.local - offset <= RED_ZONE and not (self.align or self.frame or self.leaf)
            if kind == "slot" and near and self.chance(40):
                late.append((value, offset - self.local))
            elif kind == "slot":
                self.add(f"mov {value}, {self.at(offset)}")
            else:
                self.add(f"movups xmm{value}, {self.at(offset)}")
        items = list(reversed(self.items))
        depth = self.before
        top = [offset for kind, _, offset in self.layout if kind == "top"]
        if self.align or self.dynamic or (self.frame and self.chance(40)):
            if top:
                if self.chance(50):
                    self.add(f"mov rsp, {self.at(top[0])}")
                else:
                    self.add(f"mov rax, {self.at(top[0])}")
                    self.add("mov rsp, rax")
            else:
                own = 0
                for kind, value in self.items:
                    own += 8 if kind == "push" else value
                    if (kind, value) == ("push", self.frame):
                        break
                if self.framed == own and not self.homes and self.chance(60):
                    # Registers after the frame are out of reach of the pops, so load them.
                    rest = items[: items.index(("push", self.frame))]
                    place = self.before
                    for kind, value in rest:
                        if kind == "push":
                            self.add(f"mov {value}, [{self.frame}{self.framed - place:+}]")
                            place -= 8
                        else:
                            place -= value
                    if self.frame == "rbp" and self.chance(60):
                        self.add("leave")
                        depth = own - 8
                        items = items[len(rest) + 1 :]
                    else:
                        self.add(f"mov rsp, {self.frame}")
                        depth = own
                        items = items[len(rest) :]
                else:
                    distance = self.framed - depth
                    if distance == 0 and self.chance(60):
                        self.add(f"mov rsp, {self.frame}")
                    else:
                        self.add(f"lea rsp, [{self.frame}{distance:+}]")
        elif self.local and not self.leaf:
            self.add(self.raising(self.local))
        for register, offset in late:
            self.add(f"mov {register}, [rsp{offset:+}]")
        homes = list(self.homes)
        while homes and self.chance(60):
            register, offset = homes.pop()
            self.add(f"mov {register}, [rsp+{depth + offset}]")
        for kind, value in items:
            if kind == "push":
                self.add(f"pop {value}")
                depth -= 8
            else:
                if value <= 16 and self.chance(50):
                    for _ in range(value // 8):
                        self.add("pop " + rng.choice(VOLATILE))
                else:
                    self.add(self.raising(value))
                depth -= value
            while homes and self.chance(40):
                register, offset = homes.pop()
                self.add(f"mov {register}, [rsp+{depth + offset}]")
        assert depth == 0
        for register, offset in homes:
            self.add(f"mov {register}, [rsp+{offset}]")
        if tail or self.chance(15) and not self.inner:
            self.add("jmp tail")
        else:
            self.add("ret")

    def load_lazy(self, register, offset, condition):
        end = self.label()
        if condition:
            self.add(f"cmp dword {self.at(offset + 8)}, 0")
            self.add(f"je {end}")
        self.add(f"mov {register}, {self.at(offset)}")
        self.place(end)

    # The code between them.

    def toss(self):
        """CF is random after it."""
        self.add("rol qword [coin], 1")

    def maybe_filler(self, percent):
        if self.chance(percent):
            self.filler()

    def filler(self):
        # The register with the old top of the stack is still needed in the prologue.
        free = [r for r in VOLATILE if r != self.old_top]
        one, two = self.rng.sample(free, 2)
        choices = [
            f"mov {one}, 0x5A5A5A5A",
            f"lea {one}, [{two}+8]",
            f"mov {one}, rsp",
            f"lea {one}, [rsp+24]",
            f"imul {one}, {two}, 3",
            f"xchg {one}, {two}",
            f"mov [scratch], {two}",
            f"movzx {part(one, 4)}, byte [scratch+3]",
            "nop",
            "xorps xmm1, xmm1",
            f"test {one}, {two}",
        ]
        self.add(self.rng.choice(choices))

    def clobber(self):
        if self.vectors and self.chance(30):
            number = self.rng.choice(self.vectors)
            line = self.rng.choice(
                ["xorps xmm{0}, xmm{0}", "pcmpeqd xmm{0}, xmm{0}", "movups xmm{0}, [scratch]"]
            )
            self.add(line.format(number))
            return
        if not self.clobbers:
            self.filler()
            return
        register = self.rng.choice(self.clobbers)
        other = self.rng.choice(self.clobbers)
        low = part(register, self.rng.choice([1, 2, 4]))
        choices = [
            f"mov {register}, 0x5A5A5A5A",
            f"mov {low}, 0x5A",
            f"xor {part(register, 4)}, {part(register, 4)}",
            f"inc {register}",
            f"lea {register}, [rsp+8]",
            f"mov {register}, rsp",
            f"xchg {register}, {other}",
            f"xadd {register}, {other}",
            f"mov {register}, [scratch+8]",
            f"add {register}, 77",
            f"cmovc {register}, {other}",
            f"bswap {register}",
        ]
        if self.frame:
            choices.append(f"mov {register}, {self.frame}")
        self.add(self.rng.choice(choices))

    def write(self):
        """Writes to a free place, which may be next to a saved register."""
        if not self.free:
            self.filler()
            return
        start, length = self.rng.choice(self.free)
        lines = [
            (1, "mov byte {0}, 0x5A"),
            (1, "setc {0}"),
            (2, "mov word {0}, 0x5A5A"),
            (2, "fnstcw {0}"),
            (4, "mov dword {0}, 0x5A5A5A5A"),
            (4, "mov {0}, eax"),
            (4, "stmxcsr {0}"),
            (4, "movss {0}, xmm1"),
            (8, "mov qword {0}, 0x5A5A5A5A"),
            (8, "mov {0}, rcx"),
            (8, "movlps {0}, xmm1"),
            (8, "movq {0}, xmm1"),
            (8, "add qword {0}, 1"),
            (8, "xchg {0}, r8"),
            (16, "movups {0}, xmm1"),
        ]
        size, line = self.rng.choice([line for line in lines if line[0] <= length])
        # The first and the last place are the interesting ones.
        last = length - size
        offset = start + self.rng.choice([0, last, self.rng.randrange(last + 1)])
        self.add(line.format(self.at(offset)))

    def call(self):
        """Needs an address of the stack that is a multiple of 16, on Windows with 32 free bytes."""
        padding = 0
        if self.extra or self.dynamic or not self.local:
            odd = self.extra % 16
            if not self.local and not self.align:
                odd = (self.depth + self.extra + 8) % 16
            padding = SHADOW + odd
            self.add(self.lowering(padding))
        if self.inner or self.chance(65):
            self.add(self.rng.choice(["call [callback]", "mov rax, [callback]\n    call rax"]))
        else:
            label = self.label()
            self.add(f"call {label}")
            seed = self.rng.random()

            def helper():
                inner = Function(random.Random(seed), label, self.labels, True)
                self.place(label)
                self.out.extend(inner.out)
                self.inexact |= inner.inexact
                self.runs_on |= inner.runs_on

            self.late.append(helper)
        if padding:
            self.add(self.raising(padding))

    def body(self, level):
        for _ in range(self.rng.randrange(1, 6)):
            if self.budget <= 0:
                break
            self.budget -= 1
            self.statement(level)

    def statement(self, level):
        kinds = ["filler", "clobber", "clobber", "write", "write", "call", "temporary", "vector", "dead"]
        if self.leaf:
            kinds = [kind for kind in kinds if kind not in ("call", "temporary")]
        if level < 3:
            kinds += ["branch", "branch", "loop", "far"]
            if not self.switched:
                kinds += ["switch"]
            if self.lazy:
                kinds += ["lazy", "lazy"]
        if level == 0 and self.frame and not self.align and self.local and not self.leaf:
            kinds += ["loose"]
        plain = not (self.align or self.frame or self.dynamic or self.leaf)
        if plain and not self.extra and 0 < self.local <= RED_ZONE:
            kinds += ["bounce"]
        if not self.leaf and any(kind == "slot" for kind, _, _ in self.layout):
            kinds += ["early"]
            if self.free:
                kinds += ["second"]
        if not self.leaf and self.clobbers and self.free:
            kinds += ["own"]
        getattr(self, "do_" + self.rng.choice(kinds))(level)

    def do_filler(self, _level):
        self.filler()

    def do_clobber(self, _level):
        self.clobber()

    def do_vector(self, _level):
        self.clobber()

    def do_write(self, _level):
        self.write()

    def do_call(self, _level):
        self.call()

    def do_temporary(self, level):
        """Something is on the stack for a while."""
        if self.chance(50):
            size = 8 * self.rng.randrange(1, 9)
            self.add(self.lowering(size))
            if self.chance(50):
                self.fill(size)
        else:
            count = self.rng.randrange(1, 4)
            size = 8 * count
            for _ in range(count):
                self.add("push " + self.rng.choice(VOLATILE + KEPT + ["5", "qword [scratch]", "fs"]))
        self.extra += size
        self.body(level + 1)
        self.extra -= size
        if size <= 24 and self.chance(50):
            for _ in range(size // 8):
                targets = VOLATILE + self.clobbers + ["qword [scratch]"]
                self.add("pop " + self.rng.choice(targets))
        else:
            self.add(self.raising(size))

    def do_bounce(self, _level):
        """The local part of the stack is in the red zone for a moment, so nothing in it changes."""
        self.add(self.raising(self.local))
        self.add(self.lowering(self.local))

    def fill(self, size):
        """Writes over the new part of the stack at addresses that the tables do not know, as
        nothing in it may be needed any more."""
        index = self.rng.choice([r for r in VOLATILE if r != self.old_top])
        self.add(f"xor {part(index, 4)}, {part(index, 4)}")
        for offset in range(0, size, 8):
            self.add(f"mov qword [rsp+{index}*8+{offset}], 0x5A5A5A5A")

    def slot(self):
        """A register of the caller and its place in the local part of the stack."""
        slots = [item[1:] for item in self.layout if item[0] == "slot"]
        return self.rng.choice(slots)

    def do_early(self, level):
        """Only one way gives a register its value back, and the function goes on. The end of the
        function still reads the place."""
        register, offset = self.slot()
        end = self.label()
        self.add(f"mov {register}, 0x5A5A5A5A")
        self.toss()
        self.add(f"{self.rng.choice(['jc', 'jnc'])} {end}")
        if self.chance(50):
            self.body(level + 1)
        self.add(f"mov {register}, {self.at(offset)}")
        if self.chance(50):
            self.call()
        self.place(end)
        self.call()

    def do_second(self, _level):
        """A register goes to a second place, and comes back from one of them. Then the other one
        gets something else."""
        register, offset = self.slot()
        start, length = self.rng.choice(self.free)
        first, second = self.at(offset), self.at(start + self.rng.randrange(0, length, 8))
        self.add(f"mov {register}, {first}")
        # The second place may also get the result of a local function.
        result = self.chance(40)
        if result:
            label = self.label()
            self.add(f"call {label}")
            lines = [f"{label}:", f"    mov {register}, 0x5A5A5A5A", "    ret"]
            self.late.append(lambda: self.out.extend(lines))
        self.add(f"mov {second}, {register}")
        self.add(f"mov {register}, 0x12345678")
        self.call()
        # The tables of Windows do not expect a write to the first place.
        if result or not LINUX or self.chance(50):
            if result:
                self.add(f"mov {register}, {second}")
                self.call()
            self.add(f"mov {register}, {first}")
            self.overwrite(second)
            self.call()
        else:
            self.add(f"mov {register}, {second}")
            self.overwrite(first)
            self.call()
            self.add(f"mov {first}, {register}")

    def do_own(self, _level):
        """Variables of the function go to a register of the caller that is already on the stack. The
        functions that it calls may know the address of the variables."""
        register = self.rng.choice(self.clobbers)
        for _ in range(self.rng.randrange(2, 4)):
            start, length = self.rng.choice(self.free)
            place = self.at(start + self.rng.randrange(0, length, 8))
            self.add(f"mov {place}, {self.rng.choice(VOLATILE)}")
            self.add(f"mov {register}, {place}")
            if self.chance(50):
                self.add(f"lea {self.rng.choice(VOLATILE)}, {place}")
            self.call()

    def overwrite(self, place):
        """Writes to a place at an address that the tables do not know."""
        index = self.rng.choice([r for r in VOLATILE if r != self.old_top])
        self.add(f"xor {part(index, 4)}, {part(index, 4)}")
        self.add(f"mov qword {place[:-1]}+{index}*8], 0x5A5A5A5A")

    def do_branch(self, level):
        other, end = self.label(), self.label()
        self.toss()
        self.add(f"{self.rng.choice(['jc', 'jnc'])} {other}")
        self.body(level + 1)
        self.finish(end)
        self.place(other)
        if self.chance(60):
            self.body(level + 1)
        self.place(end)

    def finish(self, end):
        """Goes to a label, or ends the function if nothing else is on the stack."""
        if self.extra == 0 and self.chance(35):
            self.leave()
        else:
            self.add(f"jmp {end}")

    def do_far(self, level):
        """A part of the function that stands behind its end."""
        other, end = self.label(), self.label()
        self.toss()
        self.add(f"{self.rng.choice(['jc', 'jnc'])} {other}")
        self.body(level + 1)
        self.place(end)
        extra, active = self.extra, list(self.active)

        def block():
            now, self.extra = self.extra, extra
            before, self.active = self.active, active
            self.place(other)
            self.body(level + 1)
            self.finish(end)
            self.extra = now
            self.active = before

        self.late.append(block)

    def do_lazy(self, level):
        """Only one way saves a register. The code after both ways may not know which one it was."""
        register, offset = self.lazy.pop()
        skip = self.label()
        condition = self.chance(40)
        self.toss()
        if condition:
            self.add("setc al")
            self.add("movzx eax, al")
            self.add(f"mov {self.at(offset + 8)}, eax")
            self.add("test eax, eax")
            self.add(f"jz {skip}")
        else:
            self.add(f"{self.rng.choice(['jc', 'jnc'])} {skip}")
        self.add(f"mov {self.at(offset)}, {register}")
        self.active.append((register, offset, False))
        self.clobbers.append(register)
        self.add(f"mov {register}, 0x5A5A5A5A")
        self.body(level + 1)
        self.clobbers.remove(register)
        self.active.pop()
        if condition:
            if self.chance(30):
                self.straight_call()
            self.place(skip)
            self.active.append((register, offset, True))
            self.body(level + 1)
            self.active.pop()
            self.load_lazy(register, offset, True)
        else:
            self.load_lazy(register, offset, False)
            self.place(skip)

    def straight_call(self):
        """A call without any instruction after it."""
        if self.leaf:
            # It would overwrite the registers below the top of the stack.
            return
        if self.extra or not self.local:
            self.call()
        else:
            self.add("call [callback]")

    def do_loose(self, level):
        """The code after it only knows the frame, as the stack may have more on it."""
        # Every address comes from the frame now.
        self.dynamic = True
        count = self.rng.randrange(1, 4)
        kind = self.rng.choice(["arguments", "down", "check", "up"])
        if kind == "arguments":
            end = self.label()
            self.toss()
            self.add(f"{self.rng.choice(['jc', 'jnc'])} {end}")
            self.add(self.lowering(16 * count))
            self.add("mov [rsp], rax")
            self.straight_call()
            self.place(end)
            return
        self.labels[1] += 1
        if self.labels[1] >= 64:
            return
        counter = f"dword [counters+{self.labels[1] * 4}]"
        again, check = self.label(), self.label()
        if kind == "up":
            self.add(self.lowering(16 * count))
        self.add(f"mov {counter}, {count}")
        if kind == "check":
            self.add(f"jmp {check}")
        elif kind == "up":
            self.toss()
            self.add(f"jc {check}")
        self.place(again)
        if kind != "up":
            self.add("push rax")
            self.add("push rcx")
        if self.chance(50):
            self.body(level + 1)
        self.straight_call()
        self.place(check)
        if kind == "up":
            self.add(self.raising(16))
        self.add(f"dec {counter}")
        self.add(f"{'jns' if kind == 'check' else 'jnz'} {again}")

    def do_dead(self, _level):
        """The end of a path that never runs."""
        label = self.label()
        self.add("test rsp, rsp")
        self.add(f"jz {label}")
        ends = ["int 0x29", "int3", "ud2", "call [callback]\n    int3"]
        # Without an instruction after it, a call counts as one that returns.
        if self.leaf:
            ends = ends[:3]
        end = "call [callback]" if not self.leaf and self.chance(5) else self.rng.choice(ends)
        self.runs_on |= end == "call [callback]"
        self.late.append(lambda: (self.place(label), self.add(end)))

    def do_loop(self, level):
        again = self.label()
        self.labels[1] += 1
        counter = f"dword [counters+{self.labels[1] % 64 * 4}]"
        if self.labels[1] >= 64:
            return
        self.add(f"mov {counter}, {self.rng.randrange(1, 4)}")
        self.place(again)
        self.body(level + 1)
        self.add(f"dec {counter}")
        self.add(f"jnz {again}")

    def do_switch(self, level):
        self.switched = True
        table, end = self.label(), self.label()
        cases = [self.label() for _ in range(self.rng.choice([2, 4]))]
        self.add(f"lea rax, [{table}]")
        self.add("rol qword [coin], 3")
        self.add("mov ecx, [coin]")
        self.add(f"and ecx, {len(cases) - 1}")
        self.add("movsxd rcx, dword [rax+rcx*4]")
        self.add("add rax, rcx")
        self.add("jmp rax")
        # A case that never runs, with a call that would not return.
        dead = [self.label()] if self.chance(40) else []
        lines = [f"    dd {case} - {table}" for case in cases + dead]
        self.place(table)
        self.out.extend(lines)
        order = cases + dead
        self.rng.shuffle(order)
        for case in order:
            self.place(case)
            if case in dead:
                self.add(self.lowering(8 * self.rng.randrange(1, 9)))
                self.add("call [callback]")
                self.add("int3")
                continue
            self.body(level + 1)
            self.finish(end)
        self.place(end)


class Neat:
    """A function in the style of code written by hand, for Linux. It saves the registers that it
    changes, gives them back in front of every `ret` and reads one only after it gave it a value. So
    every part of it needs a table. With a call that never returns, a part may go without."""

    ROOM = 15

    def __init__(self, rng, labels):
        self.rng = rng
        self.labels = labels
        self.out = []
        self.late = []
        self.inexact = self.runs_on = False
        # The calls that never return.
        self.fails = 0
        self.frame = rng.random() < 0.6
        kept = [register for register in KEPT if register != "rbp" or not self.frame]
        self.saves = rng.sample(kept, rng.choice([1, 1, 2, 2, 3, 4, 5]))
        self.pushes = rng.random() < 0.6
        # Values of the function, a buffer, and the saved registers if nothing pushes them.
        self.pushed = len(self.saves) if self.pushes else 0
        self.size = 8 * self.ROOM
        if (8 * (self.pushed + self.frame) + self.size) % 16 != 8:
            self.size += 8
        self.extra = 0
        self.exit, self.left = self.label(), False
        # The registers and places with values of the function.
        self.own, self.places = set(), set()
        if self.chance(30):
            early = self.label()
            self.jump(early)
            self.late.append([f"{early}:", "    ret"])
        self.start()
        if self.body(0, rng.randrange(2, 10)) or self.left:
            self.out.append(self.exit + ":")
            self.leave()
        self.rng.shuffle(self.late)
        for lines in self.late:
            self.out.extend(lines)
        if self.late and self.late[-1][-1] == self.BAIL:
            self.add("ud2")

    # The judge goes back to the caller of the function from there.
    BAIL = "    call bail"

    add = Function.add
    chance = Function.chance
    label = Function.label

    def jump(self, label):
        self.add("rol qword [coin], 1")
        self.add(f"{self.rng.choice(['jc', 'jnc'])} {label}")

    def at(self, number):
        if self.frame:
            return f"[rbp{8 * (number - self.pushed) - self.size:+}]"
        return f"[rsp+{8 * number + self.extra}]"

    def start(self):
        if self.frame:
            self.add("push rbp")
            self.add("mov rbp, rsp")
        if self.pushes:
            for register in self.saves:
                self.add(f"push {register}")
        self.add(f"sub rsp, {self.size}")
        if not self.pushes:
            if self.chance(30):
                early = self.label()
                self.jump(early)
                free = [f"    add rsp, {self.size}"] + ["    pop rbp"] * self.frame
                self.late.append([f"{early}:", *free, "    ret"])
            for number, register in enumerate(self.saves):
                self.add(f"mov {self.at(10 + number)}, {register}")

    def leave(self):
        if not self.pushes:
            order = list(enumerate(self.saves))
            self.rng.shuffle(order)
            for number, register in order:
                self.add(f"mov {register}, {self.at(10 + number)}")
        if self.frame and not self.pushes and self.chance(70):
            self.add("leave")
        else:
            self.add(f"add rsp, {self.size}")
            if self.pushes:
                for register in reversed(self.saves):
                    self.add(f"pop {register}")
            if self.frame:
                self.add("pop rbp")
        self.add("jmp tail" if self.chance(15) else "ret")

    def body(self, level, count):
        """Returns whether the code goes on after it."""
        kinds = ["set", "set", "use", "spill", "reload", "call", "call", "local", "index", "push"]
        kinds += ["again", "copy"]
        if self.fails < 2:
            kinds += ["fail"]
        if level < 3:
            kinds += ["branch", "branch", "loop"]
        if level and not self.extra:
            kinds += ["out"]
        for _ in range(count):
            kind = self.rng.choice(kinds)
            if kind == "out":
                if self.chance(50):
                    self.leave()
                else:
                    self.add(f"jmp {self.exit}")
                    self.left = True
                return False
            if getattr(self, "do_" + kind)(level) is False:
                return False
        return True

    def do_set(self, _level):
        register = self.rng.choice(self.saves)
        self.add(f"mov {register}, {self.rng.choice(['rax', 'rdi', '0x5A5A5A5A', '[scratch]'])}")
        self.own.add(register)

    def do_use(self, _level):
        if self.own:
            self.add(f"add rax, {self.rng.choice(sorted(self.own))}")

    def do_spill(self, _level):
        if self.own:
            number = self.rng.randrange(6)
            self.add(f"mov {self.at(number)}, {self.rng.choice(sorted(self.own))}")
            self.places.add(number)

    def do_reload(self, _level):
        if self.places:
            register = self.rng.choice(self.saves)
            self.add(f"mov {register}, {self.at(self.rng.choice(sorted(self.places)))}")
            self.own.add(register)

    def do_call(self, _level):
        self.add("call [callback]")

    def do_local(self, _level):
        """A function of the same file changes registers that this one saved."""
        label = self.label()
        changed = self.rng.sample(self.saves, self.rng.randrange(1, len(self.saves) + 1))
        self.add(f"call {label}")
        lines = [f"    mov {register}, 0x5A5A5A5A" for register in changed]
        if self.chance(40):
            skip = self.label()
            lines = ["    rol qword [coin], 1", f"    jc {skip}", *lines, f"{skip}:"]
        else:
            self.own.update(changed)
        self.late.append([f"{label}:", *lines, "    ret"])

    def do_fail(self, _level):
        """A way that ends in a call that never returns."""
        self.fails += 1
        label = self.label()
        self.jump(label)
        lines = []
        if self.own and self.chance(50):
            lines.append(f"    mov rdi, {self.rng.choice(sorted(self.own))}")
        if self.chance(30):
            lines.append(f"    mov {self.rng.choice(self.saves)}, rax")
        if self.chance(30):
            lines.append("    call [callback]")
        lines.append(self.BAIL)
        if self.chance(50):
            lines.append("    ud2")
        self.late.append([f"{label}:", *lines])

    def do_index(self, _level):
        """Writes to the buffer at an address that the tables do not know."""
        self.add("and eax, 3")
        self.add(f"mov qword {self.at(6)[:-1]}+rax*8], 0x5A5A5A5A")

    def do_push(self, _level):
        """A value of the function is on the stack around other code."""
        if self.extra:
            return
        register = self.rng.choice(self.saves)
        self.add(f"push {register}")
        self.add("sub rsp, 8")
        self.extra = 16
        before = register in self.own
        for _ in range(self.rng.randrange(1, 4)):
            getattr(self, "do_" + self.rng.choice(["set", "use", "call", "index"]))(0)
        self.extra = 0
        self.add("add rsp, 8")
        self.add(f"pop {register}")
        if not before:
            self.own.discard(register)

    def do_again(self, _level):
        """A register is back for a while."""
        if not self.pushes:
            number = self.rng.randrange(len(self.saves))
            self.add(f"mov {self.saves[number]}, {self.at(10 + number)}")
            self.own.discard(self.saves[number])

    def do_copy(self, _level):
        """A second place for a register, maybe with the value of the caller."""
        self.add(f"mov {self.at(self.rng.randrange(6))}, {self.rng.choice(self.saves)}")

    def do_branch(self, level):
        other, end = self.label(), self.label()
        own, places = set(self.own), set(self.places)
        self.jump(other)
        ways = []
        if self.body(level + 1, self.rng.randrange(1, 4)):
            ways.append((self.own, self.places))
            self.add(f"jmp {end}")
        self.own, self.places = own, places
        self.out.append(other + ":")
        if self.chance(50) or self.body(level + 1, self.rng.randrange(1, 4)):
            ways.append((self.own, self.places))
        if not ways:
            return False
        self.own = set.intersection(*(way[0] for way in ways))
        self.places = set.intersection(*(way[1] for way in ways))
        self.out.append(end + ":")
        return True

    def do_loop(self, level):
        if self.labels[1] >= 63:
            return
        self.labels[1] += 1
        counter = f"dword [counters+{self.labels[1] * 4}]"
        again = self.label()
        own, places = set(self.own), set(self.places)
        self.add(f"mov {counter}, {self.rng.randrange(1, 4)}")
        self.out.append(again + ":")
        if not self.body(level + 1, self.rng.randrange(1, 5)):
            return False
        self.add(f"dec {counter}")
        self.add(f"jnz {again}")
        self.own &= own
        self.places &= places
        return True


def is_neat(index):
    """Whether a function has to have tables for all of its parts."""
    return LINUX and index % 4 == 3


def make(seed, index):
    rng = random.Random(f"{seed}/{index}")
    function = Neat(rng, [0, 0]) if is_neat(index) else Function(rng, f"f{index}", [0, 0])
    text = "\n".join(["", "align 16", f"global f{index}", f"f{index}:"] + function.out)
    return text + "\n", function


def source(seed, indexes):
    coin = random.Random(seed).getrandbits(64) | 1
    text = [HEAD.format(coin=coin, second="rsi" if LINUX else "rdx")]
    text += ["extern bail\n"] if LINUX else []
    text += [make(seed, index)[0] for index in indexes]
    section = ".data.rel.ro progbits alloc noexec write" if LINUX else ".rdata rdata"
    text += [f"\nsection {section} align=16\nglobal functions\nfunctions:\n    dq set_callback\n"]
    text += [f"    dq f{index}\n" for index in indexes]
    text += ["    dq 0\n"]
    if LINUX:
        text += ["section .note.GNU-stack progbits noalloc noexec nowrite\n"]
    return "".join(text)


def windows(path, rounds):
    """The environment and the command that build and run the functions."""
    env = dict(os.environ, UNWIND_SOURCE=str(path), UNWIND_ROUNDS=str(rounds))
    return env, ["cargo", "run", "-q", "--manifest-path", str(ROOT / "tests/unwind/Cargo.toml")]


def assemble(nasm, folder):
    """Returns the messages."""
    command = [nasm, "-f", FORMAT, "--unwind", "functions.asm", "-o", "functions.obj"]
    done = subprocess.run(command, cwd=folder, capture_output=True, text=True)
    if done.returncode:
        sys.exit(done.stderr[-3000:])
    return done.stderr


def run(seed, indexes, rounds, folder, nasm):
    """Returns the exit code, the problems of every function and the output."""
    path = folder / "functions.asm"
    path.write_text(source(seed, indexes), encoding="ascii", newline="\n")
    if LINUX:
        assemble(nasm, folder)
        judge = ["cc", "-O1", "-Wall", "-Werror", str(ROOT / "tests/unwind/linux.c")]
        subprocess.run(judge + ["functions.obj", "-o", "judge"], cwd=folder, check=True)
        env, command = None, [str(folder / "judge"), str(rounds)]
    else:
        env, command = windows(path, rounds)
    done = subprocess.run(command, env=env, capture_output=True, text=True, errors="replace")
    output = done.stdout + done.stderr
    problems = {}
    for kind, number, text in re.findall(r"^problem (\w+) (\d+) (.*)$", output, re.M):
        # The first function in the list is the one that keeps the callback.
        index = indexes[int(number) - 1] if int(number) else -1
        problems.setdefault(index, []).append((kind, text))
    return done.returncode, problems, output


def warnings(nasm, folder):
    """The functions with a warning about parts without tables, or about all of the function."""
    text = assemble(nasm, folder)
    found = {int(index) for index in re.findall(r"for (?:a part of )?`f(\d+)", text)}
    return found | ({"tail"} if "for `tail'" in text else set())


def crashing(seed, indexes, rounds, folder, nasm):
    """Finds one function that ends the program."""
    while len(indexes) > 1:
        half = len(indexes) // 2
        for some in (indexes[:half], indexes[half:]):
            if "Report" not in run(seed, some, rounds, folder, nasm)[2]:
                indexes = some
                break
        else:
            return None
    return indexes[0]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=random.SystemRandom().randrange(1 << 32))
    parser.add_argument("--functions", type=int, default=400, help="in one program")
    parser.add_argument("--rounds", type=int, default=6, help="calls of every function")
    parser.add_argument("--minutes", type=float, default=1)
    parser.add_argument("--nasm", type=Path, help="checks the warnings of this program too, needed on Linux")
    parser.add_argument("--only", type=int, help="the number of one function")
    parser.add_argument("--out", type=Path, default=ROOT / "target/fuzz-unwind")
    options = parser.parse_args()
    if LINUX and not options.nasm:
        parser.error("--nasm is needed on Linux")
    if options.nasm:
        options.nasm = options.nasm.resolve()
    options.out.mkdir(parents=True, exist_ok=True)
    end = time.monotonic() + options.minutes * 60
    seed, findings, programs, checks, bare, holes = options.seed, 0, 0, 0, 0, 0
    while programs == 0 or time.monotonic() < end and findings < 20:
        indexes = [options.only] if options.only is not None else list(range(options.functions))
        _, problems, output = run(seed, indexes, options.rounds, options.out, options.nasm)
        warned = warnings(options.nasm, options.out) if options.nasm else None
        programs += 1
        holes += len(warned - {"tail"}) if warned else 0
        report = re.search(r"^Report .*checks: (\d+)", output, re.M)
        if report:
            checks += int(report[1])
        elif "error" in output and "exception" not in output:
            print(output[-3000:])
            sys.exit(2)
        else:
            index = crashing(seed, indexes, options.rounds, options.out, options.nasm)
            problems = {index: [("Crash", output[-300:])]}
        for index in filter(is_neat, sorted(warned - {"tail"}) if warned else []):
            if not make(seed, index)[1].fails:
                problems.setdefault(index, []).append(("Warning", "a part has no tables"))
        for index, found in sorted(problems.items(), key=lambda item: str(item[0])):
            source_text, function = make(seed, index) if index not in (None, -1) else ("", None)
            kinds = {kind for kind, _ in found}
            if "NoTable" in kinds:
                # A jump to code without tables looks like the end of the function.
                bare += 1
                kinds -= {"NoTable", "Leaves"}
                # On Linux the function that the others jump to needs a table as well.
                first = next(text for kind, text in found if kind == "NoTable")
                shared = LINUX and "tail" in warned and "first at 0xffff" in first
                if warned is not None and index not in warned and not shared:
                    kinds.add("NoTable")
            if function and (function.inexact or function.runs_on):
                kinds -= {"Vector"}
            if function and function.inexact:
                # A `ret` needs no table, and the caller of a local function has the wrong register.
                if not any(kind == "NoTable" and "register" in text for kind, text in found):
                    kinds -= {"NoTable"}
            if not kinds:
                continue
            findings += 1
            (options.out / f"finding-{seed}-{index}.asm").write_text(source_text, encoding="ascii")
            text = [item for item in found if item[0] in kinds]
            print(f"seed {seed}, function {index}: {text}", flush=True)
        seed += 1
    print(f"{programs} programs, {checks} checks, {bare} functions without some tables")
    functions = programs * (options.functions if options.only is None else 1)
    share = 100 * holes / functions
    if options.nasm:
        print(f"{share:.1f} % of the functions have a warning")
    many = functions >= ENOUGH and share > MOST_WARNED
    if many:
        print(f"That is more than the limit of {MOST_WARNED} %")
    print(f"{findings} findings, the first seed was {options.seed}")
    sys.exit(1 if findings or many else 0)


if __name__ == "__main__":
    main()
