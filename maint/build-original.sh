#!/bin/sh
# Builds the original into target/original/nasm. It needs autoconf, automake, make,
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
make -j "$(getconf _NPROCESSORS_ONLN)" nasm
./nasm -v
