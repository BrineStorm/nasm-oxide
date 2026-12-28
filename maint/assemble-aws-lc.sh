#!/bin/sh
# Assembles the sources for Windows in the crate aws-lc-sys.
#
#   sh maint/assemble-aws-lc.sh PROGRAM CRATE DIRECTORY
#
# CRATE is the directory of the unpacked crate. The objects go into DIRECTORY/win64 and
# DIRECTORY/win32. Run it with the original and with the port, then compare the directories.
set -eu
program=$(realpath "$1")
mkdir -p "$3/win64" "$3/win32"
out=$(realpath "$3")
cd "$2/aws-lc"

assemble() {
    find "generated-src/$2" -name '*.asm' | while read -r file; do
        "$program" --reproducible -f "$1" -I../generated-include/ -Iinclude/ "$file" \
            -o "$out/$1/$(basename "$file" .asm).obj" || exit 1
    done
}
assemble win64 win-x86_64
assemble win32 win-x86
