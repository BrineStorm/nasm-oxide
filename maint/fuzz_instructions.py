"""Random instructions for maint/fuzz.py, from the table of instructions of NASM.

A line of x86/insns.xda has the name, the operands, the code and the flags of a template. Most of
the instructions fit their template. The others have an operand of another size, a prefix that does
not belong there or a number out of range, so the messages are compared too.
"""
import re

CONDITIONS = ('o no b c nae nb ae nc e z ne nz na be a nbe s ns p pe np po l nge nl ge ng le g '
              'nle').split()
LOW = 'ax cx dx bx sp bp si di'.split()
GENERAL = {8: 'al cl dl bl ah ch dh bh'.split(), 16: LOW, 32: ['e' + name for name in LOW],
           64: ['r' + name for name in LOW]}
SUFFIX = {8: 'b', 16: 'w', 32: 'd', 64: ''}
SIZES = {8: 'byte', 16: 'word', 32: 'dword', 64: 'qword', 80: 'tword', 128: 'oword', 256: 'yword',
         512: 'zword'}
VECTORS = {'x': 'xmm', 'y': 'ymm', 'z': 'zmm'}
WIDTHS = {'xmm': 128, 'ymm': 256, 'zmm': 512}
ADDRESSES_16 = 'bx bp si di bx+si bx+di bp+si bp+di si+bx di+bp'.split()
DISPLACEMENTS = ('', '', '', '+8', '-8', '+1', '+0x7f', '+0x80', '-0x80', '-0x81', '+64', '+128',
                 '+256', '+512', '+0x1000', '-4096', '+0x7fff', '+0x8000', '+0x12345678', '+far1')
NUMBERS = (0, 1, -1, 5, 127, 128, -128, -129, 255, 256, 0x7fff, 0x8000, -0x8000, 0xffff, 0x10000,
           0x7fffffff, 0x80000000, -0x80000000, 0xffffffff, 0xffffff80, 1 << 32, (1 << 63) - 1,
           (1 << 64) - 128, (1 << 64) - 1)
NAMED = {
    'reg_creg': ('cr0', 'cr2', 'cr3', 'cr4', 'cr8'), 'reg_dreg': ('dr0', 'dr3', 'dr7'),
    'reg_treg': ('tr3', 'tr7'), 'reg_sreg': ('ds', 'es', 'ss', 'cs', 'fs', 'gs'),
    'fpureg': tuple(f'st{n}' for n in range(8)), 'fpu0': ('st0',),
    'bndreg': tuple(f'bnd{n}' for n in range(4)), 'tmmreg': tuple(f'tmm{n}' for n in range(8)),
    'spec4': ('0', '5', '15', '16', '{dfv=}', '{dfv=of,cf}', '{dfv=zf}'), 'xmm0': ('xmm0',),
    'unity': ('1',),
    'mem_offs': ('[far1]', '[0x1234]', '[qword far1]', '[dword 5]', '[word 5]', '[fs:far1]',
                 '[qword 0x123456789a]', '[abs far1]', '[rel near1]')}
TARGETS = ('near1', 'near1', 'far1', 'far1', '$', '$+2', '0x1000', 'far1+4')
PREFIXES = ('lock', 'rep', 'repne', 'xacquire lock', 'xrelease lock', 'xrelease', 'bnd', 'nobnd',
            'a16', 'a32', 'a64', 'o16', 'o32', 'o64', 'wait', 'fs', 'ds', 'cs', '{pt}', '{pn}')
ENCODINGS = ('{evex}', '{vex}', '{vex2}', '{vex3}', '{rex}', '{rex2}')


class Instructions:
    """The templates of the table."""

    def __init__(self, path):
        self.templates = []
        with open(path, encoding='utf-8') as file:
            for line in file:
                found = re.match(r'(\w+)\s+(\S+)\s+(\[.*?\])\s+(\S+)', line)
                if found and not found[1].startswith(('RES', 'EQU', 'INCBIN')):
                    name, operands, code, flags = found.groups()
                    self.templates.append((name, operands, 'rel' in code, set(flags.split(','))))

    def source(self, rng):
        """The lines of a case with a few instructions."""
        lines = ['near1:']
        if rng.random() < .2:
            lines.insert(0, 'default rel')
        if rng.random() < .1:
            lines.insert(0, f'cpu {rng.choice(("8086", "386", "686", "x64", "sse4", "latevex"))}')
        for _ in range(rng.choice((1, 2, 3, 4))):
            name, operands, relative, flags = rng.choice(self.templates)
            if flags & {'LONG', 'EVEX', 'APX'}:
                bits = 64
            else:
                bits = rng.choice((16, 32) if 'NOLONG' in flags else (16, 32, 64, 64))
            lines.append(f'bits {bits}')
            lines.append(Writer(rng, bits, bool(flags & {'APX', 'EVEX'})).instruction(
                name, operands, relative, flags))
        # The second label is out of the range of a short jump or just within it.
        return [*lines, f'times {rng.choice((1, 100, 120, 130))} db 0', 'far1: db 1']


class Writer:
    """Writes an instruction for a mode."""

    def __init__(self, rng, bits, more):
        self.rng, self.bits = rng, bits
        # The registers above 15 need APX or, for vectors, EVEX.
        self.more = more or self.rarely(.05)

    def rarely(self, chance):
        return self.rng.random() < chance

    def instruction(self, name, operands, relative, flags):
        rng = self.rng
        name = re.sub('s?cc$|cc', lambda _: rng.choice(CONDITIONS), name, count=1).lower()
        written = []
        for operand in operands.split(',') if operands != 'void' else ():
            parts = [self.operand(part) for part in operand.split(':')]
            parts = [part for part in parts if part is not None]
            if parts:
                written.append(':'.join(parts))
        if relative and written:
            distance = rng.choice(('', '', '', 'short ', 'near ', 'strict near ', 'dword '))
            written[-1] = distance + rng.choice(TARGETS)
        if self.rarely(.02):
            rng.shuffle(written)
        prefixes = []
        if self.rarely(.06):
            prefixes.append(rng.choice(PREFIXES))
        if self.rarely(.06):
            prefixes.append(rng.choice(ENCODINGS))
        if flags & {'NF', 'ZU'} and self.rarely(.3):
            prefixes.append('{nf}' if 'NF' in flags else '{zu}')
        return ' '.join((*prefixes, name, ', '.join(written))).strip()

    def register(self, size):
        if self.bits == 64 and self.rarely(.45):
            return f'r{self.rng.randrange(8, 32 if self.more else 16)}{SUFFIX[size]}'
        if self.bits == 64 and size == 8 and self.rarely(.2):
            return self.rng.choice(('spl', 'bpl', 'sil', 'dil'))
        return self.rng.choice(GENERAL[size])

    def vector(self, name):
        count = 8 if self.bits != 64 else 32 if self.more else 16
        return f'{name}{self.rng.randrange(count)}'

    def memory(self, index=None):
        """An address. Those of gather and scatter have a vector as the index."""
        rng = self.rng
        segment = rng.choice(('', '', '', '', '', '', 'fs:', 'es:'))
        displacement = rng.choice(DISPLACEMENTS)
        size = rng.choice((64, 64, 64, 64, 32)) if self.bits == 64 else rng.choice(
            (self.bits, self.bits, self.bits, 48 - self.bits))
        if index:
            base = self.register(max(size, 32))
            scale = rng.choice(('', '*1', '*2', '*4', '*8'))
            return f'[{segment}{base}+{self.vector(index)}{scale}{displacement}]'
        if self.rarely(.12):
            return f'[{segment}{rng.choice(("far1", "near1", "0x1234", "0", "far1+5", "$"))}]'
        if size == 16:
            address = rng.choice(ADDRESSES_16)
        else:
            base, other = self.register(size), self.register(size)
            scale = rng.choice((1, 1, 2, 2, 4, 8, 3, 5, 9))
            address = rng.choice((base, base, base, f'{base}+{other}', f'{base}+{other}*{scale}',
                                  f'{base}*{scale}', f'{other}*{scale}+{base}', f'{base}+{base}'))
        first = ''
        if self.rarely(.06):
            first = rng.choice(('byte ', 'dword ', 'rel ', 'abs ', 'nosplit '))
        return f'[{first}{segment}{address}{displacement}]'

    def sized(self, size, index=None):
        """An address with the size in front of it, or without."""
        word = SIZES.get(size, '') if self.rarely(.7) else ''
        if self.rarely(.02):
            word = self.rng.choice(list(SIZES.values()))
        return f'{word} {self.memory(index)}'.strip()

    def number(self, size, signed=False):
        rng = self.rng
        low, high = -(1 << size - 1), (1 << size - signed) - 1
        fitting = [number for number in NUMBERS if low <= number <= high]
        number = rng.choice(NUMBERS if self.rarely(.06) else fitting)
        text = str(number) if number < 0 or self.rarely(.5) else hex(number)
        if self.rarely(.08):
            text = rng.choice(('far1', 'far1-near1', 'near1-$', 'far1+2', '~5'))
        if self.rarely(.08):
            text = rng.choice(('byte ', 'word ', 'dword ', 'strict byte ', 'strict dword ')) + text
        return text

    def operand(self, operand):
        """The text of an operand of a template, or None for one that is left out."""
        rng = self.rng
        kind, *modifiers = operand.split('|')
        if kind.endswith('?') and self.rarely(.25):
            return None
        kind = kind.rstrip('*?')
        if 'mask' in modifiers and self.rarely(.35):
            mask = f'{{k{rng.randrange(1, 8)}}}'
            if 'z' in modifiers and self.rarely(.5):
                mask += '{z}'
        else:
            mask = ''
        if kind in NAMED:
            return rng.choice(NAMED[kind])
        if kind.startswith('reg_'):
            return kind.removeprefix('reg_')
        if kind == 'rm_sel':
            return rng.choice((self.register(16), self.register(32), self.sized(16)))
        if found := re.match(r'([xyz])mem(\d+)$', kind):
            return self.sized(int(found[2]), VECTORS[found[1]]) + mask
        broadcast = next((int(word[1:]) for word in modifiers if re.match(r'b\d+$', word)), None)
        if found := re.match(r'([xyz]mm)(reg|rm)(\d*)$', kind):
            return self.vector_operand(found[1], found[2], int(found[3] or WIDTHS[found[1]]),
                                       broadcast, modifiers) + mask
        if found := re.match(r'(mmx|k)?(reg|rm)(\d*)(na)?$', kind):
            size = int(found[3] or {'mmx': 64, 'k': 16}.get(found[1], 32))
            if found[2] == 'rm' and self.rarely(.55):
                return self.sized(size) + mask
            if found[1]:
                return f'{"mm" if found[1] == "mmx" else "k"}{rng.randrange(8)}{mask}'
            return self.register(rng.choice((8, 16, 32, 64)) if self.rarely(.04) else size) + mask
        if found := re.match(r'mem(\d*)$', kind):
            return self.sized(int(found[1] or 0)) + mask
        size = int((re.search(r'\d+$', kind) or ['32'])[0])
        if 'abs' in modifiers:
            return rng.choice(('abs far1', 'abs 5', self.number(size)))
        if kind.startswith('sbyte'):
            return self.number(8, signed=True)
        return self.number(32 if 'dword' in kind else size, signed=kind.startswith('sd'))

    def vector_operand(self, name, kind, size, broadcast, modifiers):
        rng = self.rng
        if kind == 'rm' and self.rarely(.6):
            if broadcast and self.rarely(.4):
                count = WIDTHS[name] // broadcast
                if self.rarely(.05):
                    count *= 2
                return f'{self.memory()}{{1to{count}}}'
            return self.sized(size)
        text = self.vector(name)
        if 'rs4' in modifiers or 'rs2' in modifiers:
            last = '+3' if 'rs4' in modifiers else '+1'
            text = f'{name}{rng.randrange(4) * 4}' + rng.choice(('', last))
        if 'er' in modifiers and self.rarely(.4):
            text += rng.choice((',{rn-sae}', ',{rd-sae}', ',{ru-sae}', ',{rz-sae}'))
        elif 'sae' in modifiers and self.rarely(.4):
            text += ',{sae}'
        return text
