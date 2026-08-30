#!/bin/sh
set -eu

UPLINK_INTERFACE=${UPLINK_INTERFACE:-wwan}
PRINTER_ADDRESS=${PRINTER_ADDRESS:-}
PRINTER_PORT=${PRINTER_PORT:-631}

require_command() {
    command -v "$1" >/dev/null 2>&1 || {
        printf 'Required command is unavailable: %s\n' "$1" >&2
        exit 2
    }
}

require_command ubus

if ubus call "network.interface.${UPLINK_INTERFACE}" status | grep -q '"up": true'; then
    printf 'UPLINK: %s is up\n' "$UPLINK_INTERFACE"
else
    printf 'UPLINK: %s is down\n' "$UPLINK_INTERFACE" >&2
    exit 1
fi

if command -v avahi-browse >/dev/null 2>&1; then
    avahi-browse -rt _ipp._tcp >/dev/null 2>&1 && printf 'MDNS: IPP browse succeeded\n' || {
        printf 'MDNS: IPP browse failed\n' >&2
        exit 1
    }
fi

if [ -n "$PRINTER_ADDRESS" ]; then
    require_command nc
    if nc -z -w 3 "$PRINTER_ADDRESS" "$PRINTER_PORT"; then
        printf 'PRINTER: %s:%s is reachable\n' "$PRINTER_ADDRESS" "$PRINTER_PORT"
    else
        printf 'PRINTER: %s:%s is unreachable\n' "$PRINTER_ADDRESS" "$PRINTER_PORT" >&2
        exit 1
    fi
fi

printf 'Health check passed.\n'
