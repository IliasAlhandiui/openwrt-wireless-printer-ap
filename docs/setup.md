# Setup guide

## Before changing a router

Make a backup and keep physical access to the router. If the device has a serial recovery path, test it before changing the network configuration. Check package names and UCI syntax against the OpenWrt release installed on the device.

## Adapt the examples privately

Copy `examples/openwrt` to a private working directory. Replace each angle-bracket placeholder, choose non-conflicting subnets, and identify the actual radio, bridge ports, and STA interface. Keep that local copy out of Git because it will contain credentials and network details.

## Suggested order

1. Configure the `lan` bridge, DHCP, and the printer reservation. Confirm that a wired device can reach the printer.
2. Add the local AP and verify clients receive a lease near the intended installation point.
3. Add one STA uplink. Check that `wwan` receives an address and local clients can reach the internet.
4. Add the Avahi service and check that a client can discover the printer as an IPP destination.
5. Add DNAT and the restricted firewall rule. Test printing from the intended upstream subnet, then confirm that another source cannot connect.
6. If needed, add a second Travelmate profile and test how the router switches when the first network disappears.

## Operational commands

Create a backup before each network change:

```sh
./scripts/backup-config.sh /tmp
```

After applying the change, run the health check. Set the printer address in the device shell instead of storing it in the repository:

```sh
UPLINK_INTERFACE=wwan PRINTER_ADDRESS='<PRINTER_ADDRESS>' ./scripts/health-check.sh
```

## Rollback

If the gateway becomes unreachable, restore the last known-good `sysupgrade` backup or revert the most recent configuration file through the recovery connection. Avoid applying a complete snapshot unless it was created for that device and OpenWrt release.
