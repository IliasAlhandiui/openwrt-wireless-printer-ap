#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT_DIR"

required_files='README.md .gitignore LICENSE docs/architecture.md docs/setup.md docs/troubleshooting.md docs/lessons-learned.md scripts/health-check.sh scripts/backup-config.sh scripts/validate-public-snapshot.sh examples/openwrt/config/wireless examples/openwrt/avahi/services/airprint-printer.service'

for file_path in $required_files; do
    if [ ! -f "$file_path" ]; then
        printf 'Missing required file: %s\n' "$file_path" >&2
        exit 1
    fi
done

for script_path in scripts/*.sh tests/*.sh; do
    sh -n "$script_path"
done

./scripts/validate-public-snapshot.sh examples/openwrt docs README.md

for document in README.md docs/*.md; do
    if ! grep -q '^# ' "$document"; then
        printf 'Missing H1 heading: %s\n' "$document" >&2
        exit 1
    fi
done

printf 'Repository validation passed.\n'
