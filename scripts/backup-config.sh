#!/bin/sh
set -eu

OUTPUT_DIR=${1:-/tmp}

if ! command -v sysupgrade >/dev/null 2>&1; then
    printf 'This script must run on an OpenWrt device with sysupgrade installed.\n' >&2
    exit 2
fi

if [ ! -d "$OUTPUT_DIR" ]; then
    printf 'Output directory does not exist: %s\n' "$OUTPUT_DIR" >&2
    exit 2
fi

timestamp=$(date -u '+%Y%m%dT%H%M%SZ')
archive_path="$OUTPUT_DIR/openwrt-config-$timestamp.tar.gz"
sysupgrade -b "$archive_path"
printf 'Backup created: %s\n' "$archive_path"
printf 'Copy this archive off the router and keep it out of version control.\n'
