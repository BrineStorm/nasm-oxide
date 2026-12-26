#!/bin/sh
# Builds nasm and ndisasm of the original in target/original. It needs autoconf, automake, make,
# Perl and a C compiler.
set -eu
cd "$(dirname "$0")/.."
if [ -x target/original/nasm ]; then
    exit 0
fi
mkdir -p target
cp -R upstream/nasm target/original
cd target/original
sh autogen.sh
sh configure
make -j "$(getconf _NPROCESSORS_ONLN)" nasm ndisasm
./nasm -v
