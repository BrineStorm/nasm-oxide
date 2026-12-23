#!/bin/sh
# Downloads NASM and rav1e into upstream/, where the tests look for them.
# The line endings stay as they are in the repositories, since the tests compare bytes.
set -eu
cd "$(dirname "$0")/.."

fetch() {
    dir=upstream/$1 url=$2 commit=$3
    if [ ! -e "$dir" ]; then
        git init --quiet "$dir"
        git -C "$dir" config core.autocrlf false
        git -C "$dir" fetch --quiet --depth 1 "$url" "$commit"
        git -C "$dir" -c advice.detachedHead=false checkout --quiet FETCH_HEAD
    fi
    found=$(git -C "$dir" rev-parse HEAD)
    if [ "$found" != "$commit" ]; then
        echo "$dir is at $found instead of $commit" >&2
        exit 1
    fi
}

mkdir -p upstream
# Release 3.02.
fetch nasm https://github.com/netwide-assembler/nasm 4a56d66ed9626d5a3ded5414c9d8b7f1a48ce065
fetch rav1e https://github.com/xiph/rav1e 31435de9d76fddd38f6dcc31d4014574cebb2092
