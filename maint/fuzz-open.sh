#!/bin/sh
# Opens the results of a run of fuzz.yml, cargo-fuzz.yml or original.yml. Its artifact has key.enc,
# the key of the run encrypted with maint/fuzz-public.pem, and fuzz.tar.gz.enc, the results encrypted
# with that key.
#
#   gh run download RUN -D target/fuzz-runs
#   sh maint/fuzz-open.sh PRIVATE-KEY target/fuzz-runs/fuzz-RUN
#
# The artifact of original.yml has the name messages-RUN.
# The results go into the directory of the artifact.
set -eu
private=$1
dir=$2
RUN_KEY=$(openssl pkeyutl -decrypt -inkey "$private" -pkeyopt rsa_padding_mode:oaep \
    -pkeyopt rsa_oaep_md:sha256 -in "$dir/key.enc")
export RUN_KEY
openssl enc -d -aes-256-cbc -pbkdf2 -pass env:RUN_KEY -in "$dir/fuzz.tar.gz.enc" |
    tar xzf - -C "$dir"
