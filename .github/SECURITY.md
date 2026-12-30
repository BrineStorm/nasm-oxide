# Security

Report a vulnerability through the private vulnerability reporting of this repository on GitHub, under Security. Include the source and the options that show it.

The library is designed to never panic, whatever the source. A panic, a hang that the limits of `Budget` do not stop, or memory use of more than ten times the memory limit counts as a vulnerability. The limit is an estimate, so a use of a few times as much is normal.

In WebAssembly the engine sets the size of its stack. A deeply nested source can exhaust it, and the engine then stops the program. A host that assembles untrusted sources has to expect that.

The program `nasm` has no limits, and a source can include every file that the process may read. To assemble untrusted sources, use the library with its limits and with a `Host` that decides which files exist.

Only the latest release gets fixes.
