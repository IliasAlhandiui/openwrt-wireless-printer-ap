#!/bin/sh
set -eu

TARGET_DIR=${1:-examples/openwrt}

if [ ! -d "$TARGET_DIR" ]; then
    printf 'Snapshot directory does not exist: %s\n' "$TARGET_DIR" >&2
    exit 1
fi

if grep -RInE '(^|[^0-9])(10\.|169\.254\.|172\.(1[6-9]|2[0-9]|3[0-1])\.|192\.168\.)' "$TARGET_DIR"; then
    printf 'Public snapshot contains a private IPv4 address.\n' >&2
    exit 1
fi

if grep -RInE '([[:xdigit:]]{2}:){5}[[:xdigit:]]{2}|UUID=[[:alnum:]-]{8,}' "$TARGET_DIR"; then
    printf 'Public snapshot contains a MAC address or non-placeholder UUID.\n' >&2
    exit 1
fi

if grep -RInE "option (key|password) '[^<]" "$TARGET_DIR"; then
    printf 'Public snapshot contains a literal key or password. Use an angle-bracket placeholder.\n' >&2
    exit 1
fi

printf 'Public snapshot validation passed: %s\n' "$TARGET_DIR"
