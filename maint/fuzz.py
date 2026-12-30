"""Compares the port with NASM 3.02 on damaged sources and on random bytes.

Usage on Linux from the root of the repository, after maint/fetch-upstream.sh
and maint/build-original.sh:
    python3 -I maint/fuzz.py --port DIR [--orig DIR] [--minutes N]
                             [--workers N] [--seed N] [--case N]

DIR has the programs nasm and ndisasm. The one of NASM has x86/insns.xda too. A
case is one of these.

- A source of crates/nasm-oxide/tests/cases or of the tests of NASM with a few
  changed lines and sometimes other options.
- A few instructions of those sources with other registers, numbers and names.
- A few instructions from the templates in the table of NASM.
- Bytes for ndisasm.

The messages, the exit code, the listing and the output have to be the same. A
panic of the port always counts as a finding. So does a case that only the port
does not finish within the limits of time and memory. Cases that the other
program does not finish are left out. A difference has to repeat, since some
output depends on the time of the run.

The port assembles a source for win64 or elf64 once more with --unwind. It may only add
tables and warnings about them. In the report of such a finding, both
results are those of the port, and the second one is with the option.

The findings go to target/fuzz/findings.txt, the numbers of the cases that were
left out to target/fuzz/skipped.txt and the progress to target/fuzz/log.txt. A
case depends only on the seed and its number, so --seed and --case run it again
and leave its files in target/fuzz/case.
"""
import argparse
import collections
import glob
import multiprocessing
import os
import queue
import random
import re
import resource
import shutil
import struct
import subprocess
import sys
import tempfile
import time
import traceback

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import compare_unwind
from fuzz_instructions import Instructions

OUT = os.path.abspath('target/fuzz')
MTIME = 1_700_000_000
TIMEOUT = 10
MEMORY = 4 << 30
FILE_SIZE = 32 << 20
FINDINGS = ('different', 'panic', 'limit', 'unwind')
# Findings with the same signature, and all of them, that are written in full.
SAME, TOTAL = 3, 300

FORMATS = ('bin elf32 elf64 elfx32 coff win32 win64 macho32 macho64 obj obj2 aout aoutb as86 '
           'ieee srec ith').split()
EXTRA = ('-g', '-gdwarf', '-O0', '-O1', '-Ox', '-Ov', '-E', '-M', '-MG', '-a', '-t', '-s', '-LX',
         '-Lb', '-Le', '-Lm', '-Lp', '-L+', '-w+all', '-w-all', '-w+error', '-Xvc', '-Xgnu',
         '--no-line', '--gprefix g_', '--lpostfix _l')
ODD = ('0', '-1', '1<<31', '-(1<<31)', '0xffffffffffffffff', '1<<63', '65536', '1e4000', '$', '$$',
       '..@x', '%%x', '%0', '%1', '%{1:-1}', '%[', ',', '(', '[', ']', ')', ':', '"', '`\\x',
       '`\\u{110000}`', 'wrt ..got', 'seg $', 'strict', '{', '}', '{z}', '{k1}', '?', '%+', '//',
       '%%', '<=>', '>>>', '<xFF>', '\\')
TOKEN = re.compile(r'\s+|%?[\w.$?@~#]+|"[^"\n]*"|\'[^\'\n]*\'|`[^`\n]*`|.')
REGISTERS = {name: re.compile(f'(?i)({pattern})$') for name, pattern in (
    ('reg64', r'r([abcd]x|[sd]i|[sb]p|\d+)'), ('reg32', r'e([abcd]x|[sd]i|[sb]p)|r\d+d'),
    ('reg16', r'[abcd]x|[sd]i|[sb]p|r\d+w'), ('reg8', r'[abcd][hl]|[sd]il|[sb]pl|r\d+b'),
    ('mm', r'mm\d+'), ('xmm', r'xmm\d+'), ('ymm', r'ymm\d+'), ('zmm', r'zmm\d+'),
    ('mask', 'k[0-7]'), ('segment', '[c-gs]s'), ('register', r'st[0-7]|[cdt]r\d+|bnd[0-3]'))}
SIZE = re.compile(r'(?i)(byte|word|dword|qword|tword|oword|yword|zword|near|far|short|strict)$')
NUMBER = re.compile(r'\d')
# The output of such a line can be too large to compare.
LARGE = re.compile(r'(?i)times|res[bwdqtoyz]|align|%rep|dup|incbin|org|absolute')
# crates/nasm-oxide/tests/cases/ppmacho.asm covers this pragma.
COVERED = re.compile(r'(?i)no_dead_strip')
LARGE_NUMBER = re.compile(r'(?i)\d{7}|<<\s*[2-6]\d|0x[0-9a-f]{6}|times.*times')
# Macros that leave nothing, or little, of what they stand for.
MACROS = '''%define e
%define f(x) x
%define g(x)
%define h(=x, &y, !z, w+) x y z w
%define s 'ab'
%idefine i(x,) e x e
%xdefine v e 1 e
%macro m 0-*
db %0, %{1:-1}
%endmacro'''.split('\n')
FUNCTIONS = ('abs chr count depend eval hs2b map null pathsearch realpath selbits str strcat strlen '
             'tok hex sel cond num substr ord b2hs limit find findi is isn isctx isdef isdefalias '
             'isdifi isdirective isempty isenv isfile isid isidn isidni ismacro isnum isstr istoken '
             'isusable isusing').split()
DIRECTIVES = ('aliases arg assign clear defalias define defstr deftok depend error iassign idefine '
              'ideftok include ipathsearch istrcat istrlen isubstr ixdefine line local note null '
              'pathsearch pop push repl require rotate stacksize strcat strlen substr undef '
              'undefalias unmacro use warning xdefine').split()
CONDITIONS = ('if ifn ifctx ifdef ifdefalias ifdifi ifdirective ifempty ifenv iffile ifid ifidn '
              'ifidni ifmacro ifnum ifstr iftoken ifusable ifusing').split()
ARGUMENTS = ('', 'e', 'e', "'ab'", 's', '1', '-2', 'x', 'f(e)', 'g(1)', '%[e]', '%[s]', '{e}',
             "f( e 'ab')", 'h(e,e 1,,e)', 'i( e,)', 'i(1,)', '%str(e)', '%str(x e)', "'b.asm'")
RARE_ARGUMENTS = ('v', '{}', '%?', '%??', '%$c', '%+', '..@x', '(e)', '"', '%0', '%1', '=')
LEAD = (0x62, 0xc4, 0xc5, 0xd5, 0x8f, 0x0f, 0x66, 0xf3, 0xf2, 0x48, 0x67, 0x83)


def kind(token):
    """The class of a token. Another token of the class often keeps a line valid."""
    for name, pattern in REGISTERS.items():
        if pattern.match(token):
            return name
    if SIZE.match(token):
        return 'size'
    if NUMBER.match(token):
        return 'number'
    return 'word' if re.match(r'\w', token) else 'other'


class Corpus:
    """The sources that the cases start from."""

    def __init__(self, orig):
        self.templates = Instructions(os.path.join(orig, 'x86', 'insns.xda'))
        self.groups = []
        for path in sorted(glob.glob('crates/nasm-oxide/tests/cases/*.asm')):
            with open(path, encoding='utf-8', newline='') as file:
                cases = ('\n' + file.read()).split('\n;;;;')[1:]
            cases = [case.partition('\n')[::2] for case in cases if len(case) < 4000]
            self.groups.append([(options.strip(), text) for options, text in cases])
        for folder in ('test', 'travis/test'):
            cases = []
            for path in sorted(glob.glob(f'upstream/nasm/{folder}/*.asm')):
                with open(path, encoding='latin-1', newline='') as file:
                    text = file.read()
                if len(text) < 6000 and text.isascii():
                    cases.append(('', text.replace('\r\n', '\n')))
            self.groups.append(cases)
        if not all(self.groups):
            sys.exit('Some sources are missing. maint/fetch-upstream.sh downloads those of NASM.')
        lines = [line for group in self.groups for _, text in group for line in text.split('\n')
                 if line.strip() and not line.startswith(';')]
        self.lines = lines[::1 + len(lines) // 60000]
        # Instructions begin with a plain name and have no preprocessor in them.
        self.instructions = [
            line for line in self.lines
            if re.match(r'\s*[a-z]\w+ [^%;:]+$', line) and not LARGE.search(line)
            and not re.match(r'\s*(extern|global|common|section|segment|struc|db|equ)\b', line)]
        self.names = sorted({line.split()[0] for line in self.instructions})
        self.tokens = collections.defaultdict(list)
        for line in self.lines:
            for token in TOKEN.findall(line):
                if token.strip():
                    self.tokens[kind(token)].append(token)
        self.words = [token for tokens in self.tokens.values() for token in tokens[:20000]]


def damaged(rng, corpus, line):
    """The line with one change."""
    tokens = TOKEN.findall(line)
    if not tokens:
        return rng.choice(corpus.lines)
    at = rng.randrange(len(tokens))
    choice = rng.random()
    if choice < .30:
        tokens[at] = rng.choice(corpus.tokens[kind(tokens[at])])
    elif choice < .40:
        tokens[at] = rng.choice(corpus.words)
    elif choice < .52:
        tokens.insert(at, rng.choice(corpus.words) + ' ')
    elif choice < .64:
        del tokens[at]
    elif choice < .70:
        tokens[at] *= 2
    elif choice < .78:
        other = rng.randrange(len(tokens))
        tokens[at], tokens[other] = tokens[other], tokens[at]
    elif choice < .94:
        tokens[at] = rng.choice(ODD)
    else:
        del tokens[at:]
    return ''.join(tokens)


def similar(rng, corpus, line):
    """The instruction with a few tokens of the same class in place of its own."""
    tokens = TOKEN.findall(line)
    first, *places = [at for at, token in enumerate(tokens) if kind(token) != 'other']
    if not places or rng.random() < .15:
        tokens[first] = rng.choice(corpus.names)
        return ''.join(tokens)
    for at in rng.sample(places, min(len(places), rng.choice((1, 1, 2, 3)))):
        tokens[at] = rng.choice(corpus.tokens[kind(tokens[at])])
    return ''.join(tokens)


def arguments(rng, depth=0):
    """A list of arguments with macros that are empty."""
    parts = []
    for _ in range(rng.choice((1, 1, 2, 2, 2, 3))):
        if depth < 2 and rng.random() < .12:
            parts.append(f'%{rng.choice(FUNCTIONS)}({arguments(rng, depth + 1)})')
        else:
            parts.append(rng.choice(RARE_ARGUMENTS if rng.random() < .06 else ARGUMENTS))
        parts.append(rng.choice(('', ' ', ' ', ',', ',', ' , ', ' e ', ', e ')))
    return ''.join(parts[:-1] if rng.random() < .7 else parts)


def preprocessor_line(rng):
    """A function, a directive or a macro of the preprocessor with such arguments."""
    choice, args = rng.random(), arguments(rng)
    if choice < .45:
        call = f'%{rng.choice(FUNCTIONS)}{rng.choice(("", "", "", " "))}({args})'
        return rng.choice(('db {}', 'db {}', 'db e {} e', '%xdefine r {} e', '%define r {}',
                           '%assign r {}', 'm {}', 'db f({})', '%if {}')).format(call)
    if choice < .75:
        return f'%{rng.choice(DIRECTIVES)} {rng.choice(("", "", "r ", "x ", "e "))}{args}'
    if choice < .85:
        return f'%{rng.choice(CONDITIONS)} {args}'
    return rng.choice(('m {}', 'db {}', 'db r', 'db f({})', 'db h({})', 'e db {}', '%e', '%{{e}}',
                       '%endif', '%else', '%elif {}', 'x{}: db 1')).format(args)


def preprocessor_source(rng):
    text = [*MACROS, *(preprocessor_line(rng) for _ in range(rng.choice((1, 1, 2, 3))))]
    text += ['%endif'] * sum(line.startswith('%if') for line in text)
    return [*text, ';;;+ b.asm', 'db 3 e']


def options_of(rng, options):
    """The options of a case, sometimes with others."""
    if '-f ' not in options:
        options += f' -f {rng.choice(FORMATS)}'
    elif rng.random() < .15:
        options = re.sub(r'-f \S+', f'-f {rng.choice(FORMATS)}', options)
    if rng.random() < .2:
        options += f' {rng.choice(EXTRA)}'
    # These formats store the time otherwise.
    if re.search(r'-f (coff|win)', options) and '--reproducible' not in options:
        options += ' --reproducible'
    return options.split()


def raw(text):
    """The bytes of a source, where <xFF> stands for a byte outside of UTF-8."""
    return re.sub(rb'<x([0-9A-F]{2})>', lambda found: bytes([int(found[1], 16)]),
                  text.encode('utf-8', 'surrogateescape'))


def assembler_case(rng, corpus):
    choice = rng.random()
    if choice < .35:
        text = corpus.templates.source(rng)
        options = options_of(rng, rng.choice(('-f bin', '-f bin', '-f elf64', '-f win64')))
    elif choice < .45:
        text = [f'[bits {rng.choice((16, 32, 64, 64))}]']
        for _ in range(rng.choice((1, 1, 2, 3))):
            text.append(similar(rng, corpus, rng.choice(corpus.instructions)))
        options = options_of(rng, '-f bin')
    elif choice < .57:
        text = preprocessor_source(rng)
        options = options_of(rng, '-f bin')
    else:
        options, source = rng.choice(rng.choice(corpus.groups))
        options = options_of(rng, options)
        text = source.split('\n')
        for _ in range(rng.choice((1, 1, 2, 3))):
            at = rng.randrange(len(text))
            if text[at].startswith(';;;+'):
                continue
            choice = rng.random()
            if choice < .7:
                text[at] = damaged(rng, corpus, text[at])
            elif choice < .85:
                text.insert(at, rng.choice(corpus.lines))
            elif choice < .92:
                text.insert(at, text[rng.randrange(len(text))].removeprefix(';;;+'))
            elif len(text) > 1:
                del text[at]
    if any(LARGE.search(line) and LARGE_NUMBER.search(line) or COVERED.search(line)
           for line in text):
        return None
    first, *others = '\n'.join(text).split('\n;;;+ ')
    files = {'case.asm': raw(first)}
    for other in others:
        name, _, text = other.partition('\n')
        # A changed name must not lead out of the directory of the case.
        if re.fullmatch(r'[\w./-]+', name) and '..' not in name and not name.startswith('/'):
            files[name] = raw(text)
    return 'nasm', ['-o', 'case.bin', '-l', 'case.lst', *options, 'case.asm'], files


def disassembler_case(rng):
    size = rng.choice((16, 256, 4096))
    if rng.random() < .4:
        data = rng.randbytes(size)
    else:
        data = bytes(rng.choice(LEAD) if rng.random() < .25 else rng.randrange(256)
                     for _ in range(size))
    args = ['-b', rng.choice(('16', '32', '64'))]
    for chance, more in (
            (.3, ('-p', rng.choice(('intel', 'amd', 'cyrix', 'idt')))),
            (.2, ('-w',)),
            (.2, ('-a',)),
            (.2, ('-s', str(rng.randrange(size)))),
            (.2, ('-o', str(rng.choice((0x100, 2**32 - 50, 2**64 - 100))))),
            (.15, ('-k', f'{rng.randrange(size)},{rng.randrange(1, 900)}')),
            (.15, ('-e', str(rng.randrange(300))))):
        if rng.random() < chance:
            args += more
    return 'ndisasm', [*args, 'case.bin'], {'case.bin': data}


def make_case(seed, number, corpus):
    """The program, its arguments and the files of a case, or None."""
    rng = random.Random(f'{seed}:{number}')
    return disassembler_case(rng) if rng.random() < .08 else assembler_case(rng, corpus)


Result = collections.namedtuple('Result', 'code stderr stdout listing output')


def run(folder, program, name, args, files, fill=None, timeout=TIMEOUT):
    """Runs a program in a new directory with the files. The path is the same for both programs,
    because debug information contains it."""
    work = os.path.join(folder, 'work')
    shutil.rmtree(work, ignore_errors=True)
    os.mkdir(work)
    for path, data in files.items():
        path = os.path.join(work, path)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        if os.path.isdir(path):
            continue
        with open(path, 'wb') as file:
            file.write(data)
        os.utime(path, (MTIME, MTIME))
    env = {'PATH': '/usr/bin:/bin', 'TZ': 'UTC', 'LC_ALL': 'C'}
    if fill is not None:
        # The memory has other contents in each repetition. A result has to stay the same.
        env['MALLOC_PERTURB_'] = str(fill)
        env['GLIBC_TUNABLES'] = 'glibc.malloc.tcache_count=0'
    streams = [os.path.join(folder, stream) for stream in ('stdout', 'stderr')]
    with open(streams[0], 'wb') as stdout, open(streams[1], 'wb') as stderr:
        try:
            code = subprocess.run([name, *args], executable=program, cwd=work, env=env,
                                  stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr,
                                  timeout=timeout, check=False).returncode
        except subprocess.TimeoutExpired:
            code = 'timeout'
    results = []
    for path in (streams[1], streams[0], os.path.join(work, 'case.lst'),
                 os.path.join(work, 'case.bin')):
        try:
            with open(path, 'rb') as file:
                results.append(file.read())
        except (FileNotFoundError, IsADirectoryError):
            results.append(None)
    result = Result(code, *results)
    if 'ieee' in args and result.output:
        # The date and the checksum after it.
        output = re.sub(rb'(?m)^(DT)\d+|^(CS)[0-9A-F]{2}', rb'\1\2', result.output)
        result = result._replace(output=output)
    return result


def finished(result):
    """Whether the program ended by itself within the limits."""
    return (isinstance(result.code, int) and result.code >= 0
            and not re.search(rb'out of memory|unable to allocate', result.stderr))


def no_result(result):
    """Whether the program stopped before it had a result."""
    return not finished(result) or result.code == 4


def too_deep(result):
    """Whether a source included itself until the limit, which is another number of files
    on every machine."""
    return b'Too many open files' in result.stderr


def repeated(case, orig, port):
    """Whether the results differ only in how often a message repeats. With `-M`, a source that
    includes itself repeats its messages until the limit."""
    if case[0] != 'nasm' or not any(arg.startswith('-M') for arg in case[1]):
        return False
    if (orig.code, orig.listing, orig.output) != (port.code, port.listing, port.output):
        return False
    pairs = [(one.split(b'\n'), two.split(b'\n'))
             for one, two in ((orig.stdout, port.stdout), (orig.stderr, port.stderr))]
    return (all(set(one) == set(two) for one, two in pairs)
            and all(any(len(pair[side]) > 100 + 2 * len(set(pair[side])) for pair in pairs)
                    for side in (0, 1)))


FOUND = re.compile(rb"(instruction expected, found `)(.*) ([^ ]+')")


def other_label(case, orig, port):
    """Whether the results differ only in the label of a message, for a label with attributes in a
    directive."""
    if case[0] != 'nasm' or (orig.code, orig.output) != (port.code, port.output):
        return False
    for part in ('stderr', 'stdout', 'listing'):
        one, two = ((getattr(result, part) or b'').split(b'\n') for result in (orig, port))
        if len(one) != len(two):
            return False
        for left, right in zip(one, two):
            if left == right:
                continue
            found = FOUND.search(right)
            if not found or FOUND.sub(rb'\1 \3', left) != FOUND.sub(rb'\1 \3', right):
                return False
            label = re.escape(found[2])
            sources = b'\n'.join(case[2].values())
            if not (re.search(rb'(?m)^\s*' + label + rb'\s', sources)
                    and re.search(rb'(?i)\b(global|extern|common|static|required)\b[^\n]*\b'
                                  + label + rb'\s*:', sources)):
                return False
    return True


def instructions(result):
    """The lines of `ndisasm` by their places, with the bytes and the text."""
    found, last = {}, None
    for line in result.stdout.split(b'\n'):
        parts = line.split(None, 2)
        if len(parts) == 1 and parts[0].startswith(b'-') and last is not None:
            found[last][0] += parts[0][1:]
        elif len(parts) > 1:
            last = int(parts[0], 16)
            found[last] = [parts[1], parts[2:]]
    return found


def other_places(case, orig, port):
    """Whether `ndisasm -a` starts some instructions at other places, and the instructions
    are right."""
    name, args, _ = case
    if name != 'ndisasm' or '-a' not in args or not {'-s', '-k'} & set(args):
        return False
    if (orig.code, orig.stderr) != (port.code, port.stderr):
        return False
    one, two = instructions(orig), instructions(port)
    both = one.keys() & two.keys()
    return (b''.join(line[0] for line in one.values()) == b''.join(line[0] for line in two.values())
            and all(one[place][1] == two[place][1] for place in both
                    if one[place][0] == two[place][0]))


def without_unwind(text):
    """The lines that do not speak of the tables."""
    return [line for line in (text or b'').split(b'\n') if b'unwind' not in line]


def only_tables(plain, unwind):
    """Whether `--unwind` adds nothing but tables and warnings."""
    if any(without_unwind(getattr(plain, part)) != without_unwind(getattr(unwind, part))
           for part in ('stderr', 'stdout', 'listing')):
        return False
    if plain.code != unwind.code:
        # With `-w+error` the new warnings are errors.
        return plain.code == 0 and unwind.code == 1 and b'unwind' in unwind.stderr
    if plain.output == unwind.output:
        return True
    try:
        compare_unwind.tables(plain.output, unwind.output)
    except (AssertionError, LookupError, TypeError, struct.error):
        return False
    return True


def panicked(result):
    return result.code == 101 or b'panicked at' in result.stderr


class Fuzzer:
    def __init__(self, orig, port, folder):
        self.programs = {name: (os.path.join(orig, name), os.path.join(port, name))
                         for name in ('nasm', 'ndisasm')}
        self.folder = folder

    def both(self, case, fill=None, timeout=TIMEOUT):
        return [run(self.folder, program, *case, fill, timeout)
                for program in self.programs[case[0]]]

    def check(self, case):
        """What came out of the case, and both results for a finding."""
        outcome, orig, port = self.compared(case)
        name, args, files = case
        unwinds = name == 'nasm' and ('win64' in args or 'elf64' in args)
        # The numbers of symbols in the data change, since the sections of the tables have symbols.
        unwinds = unwinds and not any(b'symtab' in data.lower() for data in files.values())
        if outcome != 'same' or not unwinds or not finished(port):
            return outcome, orig, port
        program = self.programs[name][1]
        plain = port
        # A busy machine can be slow for a moment, and a listing can show the time of the run.
        for timeout in (TIMEOUT, 3 * TIMEOUT, 3 * TIMEOUT):
            unwind = run(self.folder, program, name, ['--unwind', *args], files, timeout=timeout)
            if only_tables(plain, unwind):
                return outcome, orig, port
            plain = run(self.folder, program, name, args, files, timeout=3 * TIMEOUT)
        return 'unwind', plain, unwind

    def compared(self, case):
        """What came out of the case in both programs."""
        orig, port = self.both(case)
        if panicked(port):
            return 'panic', orig, port
        if orig == port:
            return 'same' if finished(orig) else 'unfinished', orig, port
        if no_result(orig) or too_deep(orig) and too_deep(port):
            return 'unfinished', orig, port
        # A busy machine can be slow for a moment.
        runs = [self.both(case, fill, 3 * TIMEOUT) for fill in (None, 0, 1, 32, 255)]
        if any(orig == port for orig, port in runs):
            return 'same', orig, port
        # Changing results of the port are a finding.
        if any(run[0] != runs[0][0] for run in runs[1:]):
            return 'changing', orig, port
        orig, port = runs[0]
        if panicked(port):
            return 'panic', orig, port
        if no_result(orig):
            return 'unfinished', orig, port
        if finished(port) and any(same(case, orig, port)
                                  for same in (repeated, other_label, other_places)):
            return 'unfinished', orig, port
        return 'different' if finished(port) else 'limit', orig, port


def shown(data, limit=1500):
    if data is None:
        return '(none)'
    return data[:limit].decode('utf-8', 'backslashreplace')


def report(seed, number, outcome, case, orig, port):
    """The signature of a finding and its text."""
    name, args, files = case
    parts = [part for part in Result._fields if getattr(orig, part) != getattr(port, part)]
    text = [f'==== seed {seed} case {number}: {outcome} in {" ".join(parts)}',
            f'{name} {" ".join(args)}']
    signature = [outcome, name, *parts]
    for path, data in files.items():
        text.append(f'-- {path}, {len(data)} bytes')
        text.append(data.hex() if name == 'ndisasm' and len(data) < 300 else shown(data, 4000)
                    if name == 'nasm' else '')
    for part in parts:
        values = getattr(orig, part), getattr(port, part)
        if part == 'code':
            signature += map(str, values)
            text.append(f'-- code: {values[0]} and {values[1]}')
        elif part == 'output' or None in values:
            sizes = [None if value is None else len(value) for value in values]
            text.append(f'-- {part}: {sizes} bytes')
            if None not in values:
                at = next((at for at, (a, b) in enumerate(zip(*values)) if a != b),
                          min(map(len, values)))
                text += [f'   at {at}: {value[max(0, at - 8):at + 24].hex()}' for value in values]
        else:
            lines = [value.split(b'\n') for value in values]
            count = 0
            for one, two in zip(*lines):
                if one != two:
                    text += [f'-- {part}', f'   nasm: {shown(one, 300)}',
                             f'   port: {shown(two, 300)}']
                    if not count:
                        signature += [re.sub(rb'[`\'"].*?[`\'"]|\d+|0x\w+', b'#', line)[:80]
                                      for line in (one, two)]
                    count += 1
                    if count == 5:
                        break
            if not count:
                text.append(f'-- {part}: {len(lines[0])} and {len(lines[1])} lines')
    return tuple(signature), '\n'.join(text) + '\n\n'


def limit_programs():
    """Sets the limits of this process, which the programs inherit."""
    resource.setrlimit(resource.RLIMIT_AS, (MEMORY, MEMORY))
    resource.setrlimit(resource.RLIMIT_FSIZE, (FILE_SIZE, FILE_SIZE))
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    # A source that includes itself opens many files.
    most = resource.getrlimit(resource.RLIMIT_NOFILE)[1]
    resource.setrlimit(resource.RLIMIT_NOFILE, (most, most))


def worker(index, options, end, results):
    """Runs every case whose number has the remainder `index`."""
    folder = None
    try:
        limit_programs()
        folder = work_folder()
        corpus = Corpus(options.orig)
        fuzzer = Fuzzer(options.orig, options.port, folder)
        counts, sent = collections.Counter(), time.monotonic()
        number = index
        while time.monotonic() < end:
            case = make_case(options.seed, number, corpus)
            if case:
                outcome, orig, port = fuzzer.check(case)
                counts[outcome] += 1
                counts['assembled'] += case[0] == 'nasm' and orig.code == 0
                if outcome in FINDINGS:
                    results.put(('finding', number,
                                 report(options.seed, number, outcome, case, orig, port)))
                elif outcome != 'same':
                    results.put(('skipped', number, f'{outcome} {orig.code} {port.code}'))
            number += options.workers
            if time.monotonic() - sent > 10:
                results.put(('counts', number, counts))
                counts, sent = collections.Counter(), time.monotonic()
        results.put(('counts', number, counts))
    except BaseException:
        results.put(('error', index, traceback.format_exc()))
    finally:
        if folder:
            shutil.rmtree(folder, ignore_errors=True)
        results.put(('end', index, None))


def work_folder():
    memory = '/dev/shm'
    return tempfile.mkdtemp(prefix='nasm-fuzz-', dir=memory if os.path.isdir(memory) else OUT)


def one_case(options):
    """Runs one case, prints its report and leaves its files in target/fuzz/case."""
    case = make_case(options.seed, options.case, Corpus(options.orig))
    if case is None:
        sys.exit('This number has no case.')
    limit_programs()
    folder = os.path.join(OUT, 'case')
    os.makedirs(folder, exist_ok=True)
    outcome, orig, port = Fuzzer(options.orig, options.port, folder).check(case)
    print(outcome)
    print(report(options.seed, options.case, outcome, case, orig, port)[1], end='')


def main():
    parser = argparse.ArgumentParser(allow_abbrev=False)
    parser.add_argument('--port', required=True, type=os.path.abspath)
    parser.add_argument('--orig', default='target/original', type=os.path.abspath)
    parser.add_argument('--minutes', type=float, default=1)
    parser.add_argument('--workers', type=int, default=os.cpu_count())
    parser.add_argument('--seed', type=int, default=int(time.time()))
    parser.add_argument('--case', type=int)
    options = parser.parse_args()
    if not os.path.exists(os.path.join(options.orig, 'x86', 'insns.xda')):
        sys.exit(f'{options.orig} has no x86/insns.xda.')
    for folder in (options.orig, options.port):
        for name in ('nasm', 'ndisasm'):
            if not os.access(os.path.join(folder, name), os.X_OK):
                sys.exit(f'{folder} has no program {name}.')
    os.makedirs(OUT, exist_ok=True)
    if options.case is not None:
        return one_case(options)

    start = time.monotonic()
    results = multiprocessing.Queue()
    workers = [multiprocessing.Process(target=worker, daemon=True, args=(
        index, options, start + 60 * options.minutes, results)) for index in range(options.workers)]
    for process in workers:
        process.start()
    totals, signatures = collections.Counter(), collections.Counter()
    running, failed, logged = len(workers), False, start
    with (open(os.path.join(OUT, 'findings.txt'), 'w', encoding='utf-8') as findings,
          open(os.path.join(OUT, 'skipped.txt'), 'w', encoding='utf-8') as skipped,
          open(os.path.join(OUT, 'log.txt'), 'w', encoding='utf-8') as log):
        def progress():
            passed = int(time.monotonic() - start)
            print(f'seed {options.seed}, {passed} s, {dict(totals)}', file=log, flush=True)

        while running:
            try:
                what, number, value = results.get(timeout=60)
            except queue.Empty:
                if any(process.is_alive() for process in workers):
                    continue
                failed = True
                break
            if what == 'finding':
                signature, text = value
                print(f'seed {options.seed} case {number}: {signature}', file=log, flush=True)
                signatures[signature] += 1
                if signatures[signature] <= SAME and signatures.total() <= TOTAL:
                    print(text, end='', file=findings, flush=True)
            elif what == 'skipped':
                print(f'seed {options.seed} case {number}: {value}', file=skipped, flush=True)
            elif what == 'counts':
                totals += value
                if time.monotonic() - logged > 60:
                    progress()
                    logged = time.monotonic()
            elif what == 'error':
                failed = True
                print(value, file=log, flush=True)
            else:
                running -= 1
        progress()
        for signature, count in signatures.most_common():
            print(f'{count} times {signature}', file=log)
    cases = sum(totals[name] for name in ('same', *FINDINGS))
    print(f'{cases} cases compared')
    if failed or not cases:
        sys.exit('The run did not finish. See target/fuzz/log.txt.')
    return None


if __name__ == '__main__':
    main()
