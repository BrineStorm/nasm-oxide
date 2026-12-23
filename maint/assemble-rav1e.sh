#!/bin/sh
# Assembles the files that the build script of rav1e lists.
#
#   sh maint/assemble-rav1e.sh PROGRAM DIRECTORY
#
# The objects and the preprocessed sources go into DIRECTORY/elf64, DIRECTORY/win64 and
# DIRECTORY/macho64. Run it with the original and with the port, then compare the directories.
set -eu
program=$(realpath "$1")
mkdir -p "$2"
out=$(realpath "$2")
cd "$(dirname "$0")/../upstream/rav1e"

files=$(sed -n 's/^ *"\(src\/x86\/.*\.asm\)",$/\1/p' build.rs)
[ "$(echo "$files" | wc -l)" -eq 39 ]

for format in elf64 win64 macho64; do
    mkdir -p "$out/$format"
    # The configuration that the build script writes.
    sed -n '/%pragma preproc/,/^"$/p' build.rs | sed '$d' > "$out/$format/config.asm"
    grep -q HAVE_AVX512ICL "$out/$format/config.asm"
    if [ $format = macho64 ]; then
        echo '%define PREFIX 1' >> "$out/$format/config.asm"
    fi
    for file in $files; do
        name=$out/$format/$(basename "$file" .asm)
        set -- --reproducible -f $format "-I$out/$format/" -Isrc/ "$file"
        "$program" "$@" -o "$name.o"
        "$program" "$@" -E -o "$name.i"
    done
done
