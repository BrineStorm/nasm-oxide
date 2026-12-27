#!/bin/sh
# Assembles the files that the build script of rav1e lists.
#
#   sh maint/assemble-rav1e.sh PROGRAM DIRECTORY [FORMAT...]
#
# The objects and the preprocessed sources go into DIRECTORY/elf64, DIRECTORY/win64 and
# DIRECTORY/macho64. With ONLY=preprocess there are no objects, and with ONLY=debug there are
# only objects with debug information, which contains the paths. Run it with the original and
# with the port, then compare the directories. RAV1E names another directory with the sources of
# rav1e.
set -eu
program=$(realpath "$1")
mkdir -p "$2"
out=$(realpath "$2")
shift 2
[ $# -gt 0 ] || set -- elf64 win64 macho64
export program out
jobs=${JOBS:-$(getconf _NPROCESSORS_ONLN)}
cd "${RAV1E:-$(dirname "$0")/../upstream/rav1e}"

files=$(sed -n 's/^ *"\(src\/x86\/.*\.asm\)",$/\1/p' build.rs)
[ "$(echo "$files" | wc -l)" -eq 39 ]

for format in "$@"; do
    export format
    mkdir -p "$out/$format"
    # The configuration that the build script writes.
    sed -n '/%pragma preproc/,/^"$/p' build.rs | sed '$d' > "$out/$format/config.asm"
    grep -q HAVE_AVX512ICL "$out/$format/config.asm"
    if [ $format = macho64 ]; then
        echo '%define PREFIX 1' >> "$out/$format/config.asm"
    fi
    # Every file on its own, as many at once as there are processors.
    echo "$files" | xargs -P "$jobs" -I FILE sh -euc '
        name=$out/$format/$(basename "$1" .asm)
        run() {
            "$program" --reproducible -f "$format" "-I$out/$format/" -Isrc/ "$1" -o "$2" $3
        }
        case "${ONLY:-}" in
        debug) run "$1" "$name.o" -g ;;
        preprocess) run "$1" "$name.i" -E ;;
        *)
            run "$1" "$name.o" ""
            run "$1" "$name.i" -E
            ;;
        esac
    ' sh FILE
done
