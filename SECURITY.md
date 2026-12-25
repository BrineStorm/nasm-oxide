# Security

Report a vulnerability through the private reporting of security advisories of this repository
on GitHub, with the source and the options that show it.

The library never panics on any source. A panic, a hang that the limits of `Budget` do not stop, or
memory use of more than ten times the memory limit counts as a vulnerability. The limit is an
estimate, so a use of a few times as much is normal.

In WebAssembly the engine sets the size of its stack. A deeply nested source can exhaust it, and the
engine then stops the program. A host that assembles sources from outside has to expect that.

The program `nasm` has no limits. A source can include every file that the
process may read. A program that assembles sources from outside uses the library with its limits and
with a `Host` that decides which files exist.

Fixes go to the latest release.
