# Troubleshooting

## AP stays up but clients lose internet

Check `wwan` first. If it is down, inspect the Travelmate log and verify the selected SSID, credentials, signal strength, captive-portal state, and radio interface name. If `wwan` is up, test routing and DNS from the router before looking at individual clients.

## STA/AP instability or poor throughput

STA and AP mode share the same radio and usually the same channel. The upstream network may force a channel change that disrupts the local AP. Check the driver's concurrency support and expect less throughput than two independent radios. Use a second radio if stable performance matters.

## Printer appears but cannot print

Treat discovery and printing as separate problems. Confirm the printer received its reserved address, then test TCP port 631 from the router. Check the DNAT target and firewall counters next. Avahi TXT records matter only after the IPP connection works.

## Printer does not appear in AirPrint discovery

Check that Avahi is running, the service XML parses, and the service is published on the expected interface. mDNS stays on the local link unless it is reflected. This example leaves reflection disabled.

## Upstream clients cannot reach the printer

Compare the request with every part of the rule: source zone, source subnet, TCP port, destination zone, and DNAT address. Check the rule counters while making a request. Do not replace the service rule with unrestricted `wwan`-to-`lan` forwarding.

## Backup command fails

The script needs OpenWrt's `sysupgrade` utility and a writable output directory. Copy the resulting archive off the router, store it privately, and keep it out of Git.
