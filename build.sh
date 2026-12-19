#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist

OUT=dist/lunar-link-armv7

clang --target=armv7a-linux-gnueabihf -marm -ffreestanding -nostdlib -static -fuse-ld=lld \
  -Os -Wall -Wextra -Werror \
  -fno-stack-protector -fno-asynchronous-unwind-tables -fno-unwind-tables \
  -Wl,--gc-sections \
  src/lunar_uhid.c -o "$OUT"

file "$OUT"
sha256sum "$OUT"
