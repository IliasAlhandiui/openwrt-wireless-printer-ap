# Troubleshooting

## AP stays up but clients lose internet

Check the `wwan` interface status first. If it is down, inspect Travelmate logs, signal quality, authentication, captive-portal state, and the actual radio interface name. If it is up, test DNS and routing from the gateway before debugging client devices.

## STA/AP instability or poor throughput

Concurrent STA/AP often shares one radio and therefore one channel. A channel imposed by the upstream can constrain the AP. Reduce expectations for throughput, validate driver support, and prefer a second radio when reliability matters more than compactness.

## Printer appears but cannot print

Separate discovery from reachability. Confirm that the printer receives its expected LAN lease, then test TCP port 631 from the gateway. Next verify the DNAT target and firewall counters. Only after IPP works should you tune the Avahi TXT records.

## Printer does not appear in AirPrint discovery

Validate that Avahi is running, the service XML is well-formed, and the service is published on the intended interface. Check the client and gateway network boundary: mDNS is link-local by design, and the sample intentionally does not enable an mDNS reflector.

## Upstream clients cannot reach the printer

Confirm the firewall source zone, source CIDR, TCP port, redirect destination zone, and DNAT destination. Avoid solving this by allowing all traffic from `wwan` to `lan`; a narrow service rule preserves the design boundary.

## Backup command fails

The backup script requires OpenWrt's `sysupgrade` utility and a writable output directory. A backup created on the router is not yet safe: copy it to an encrypted, private location and keep it out of Git.
