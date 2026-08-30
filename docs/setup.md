# Setup guide

## Before changing a router

Keep a recovery path: physical access, a known-good backup, and a method to revert one file at a time. Confirm package names and UCI syntax against the OpenWrt version running on the device.

## Adapt the examples privately

Copy `examples/openwrt` outside this repository. Replace each angle-bracket placeholder with local values, choose an address plan, and identify the actual radio, bridge ports, and STA interface. Never copy those local edits back into Git.

## Suggested order

1. Configure the `lan` bridge, DHCP, and a printer reservation; verify a wired device can reach the printer.
2. Add the local AP and verify clients receive a lease.
3. Add one STA uplink and verify `wwan` receives an address and local clients have internet access.
4. Add the second Travelmate profile; disconnect the first uplink to observe recovery.
5. Add the Avahi service and verify that the printer appears as an IPP destination on a client.
6. Add the DNAT and narrow firewall rule; test printing from the intended upstream side only.

## Operational commands

On the router, create a backup before each meaningful configuration change:

```sh
./scripts/backup-config.sh /tmp
```

Run a basic availability check after changes. Set printer variables only in the device shell, not in a committed file:

```sh
UPLINK_INTERFACE=wwan PRINTER_ADDRESS='<PRINTER_ADDRESS>' ./scripts/health-check.sh
```

## Rollback

If the gateway becomes unreachable, use the recovery path prepared above. Restore a known-good `sysupgrade` backup or manually revert the last configuration file; do not apply an unreviewed complete snapshot over an unknown device state.
