#!/bin/bash
set -eu

export ANDROID_BUILD_TOP="$PWD"

./bionic/libc/kernel/tools/clean_header.py -u \
    "$1/usr/include/asm/signal.h" \
    "$1/usr/include/asm-generic/signal.h" \
    "$1/usr/include/linux/eventpoll.h"

# Remove arm64 sigcontext.h so 32-bit arm targets use bionic's asm-arm header.
rm -f "$1/usr/include/asm/sigcontext.h"
