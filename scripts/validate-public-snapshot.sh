#!/bin/sh
set -eu

if [ "$#" -eq 0 ]; then
    set -- examples/openwrt
fi

for target in "$@"; do
    if [ ! -e "$target" ]; then
        printf 'Snapshot path does not exist: %s\n' "$target" >&2
        exit 1
    fi
done

if grep -RInE '(^|[^0-9])(10\.|169\.254\.|172\.(1[6-9]|2[0-9]|3[0-1])\.|192\.168\.)' "$@"; then
    printf 'Public snapshot contains a private IPv4 address.\n' >&2
    exit 1
fi

if grep -RInE '([[:xdigit:]]{2}:){5}[[:xdigit:]]{2}|UUID=[[:alnum:]-]{8,}' "$@"; then
    printf 'Public snapshot contains a MAC address or non-placeholder UUID.\n' >&2
    exit 1
fi

if grep -RInE "option (key|password) '[^<]" "$@"; then
    printf 'Public snapshot contains a literal key or password. Use an angle-bracket placeholder.\n' >&2
    exit 1
fi

printf 'Public snapshot validation passed: %s\n' "$*"
