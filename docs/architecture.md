# Architecture

## Overview

The router solves two related problems. It gives the Ethernet printer a permanent place on the network, and it provides a local access point in an area with weak Wi-Fi coverage.

The printer connects to the `lan` bridge and receives a fixed address through DHCP. Phones and computers can join the local AP to reach it. The same radio runs in station mode toward the home Wi-Fi network, which provides the upstream connection through `wwan`. Travelmate can select another saved network if more than one uplink is configured.

## Boundaries

`lan` is the trusted zone for AP clients and the wired printer. `wwan` is an untrusted uplink zone. Masquerading lets local clients reach the active uplink, but input and forwarding from `wwan` remain blocked by default.

The example opens one path in the other direction: TCP port 631 from the permitted upstream subnet is DNATed to the printer. It does not allow general forwarding from `wwan` to `lan`.

Avahi publishes a local IPP service for AirPrint discovery. The sample does not enable mDNS reflection. If reflection is needed on a different network layout, test it separately and review the extra firewall exposure.

## Data flow

1. Travelmate selects a configured upstream profile and brings up `wwan`.
2. The local AP gives nearby clients access to `lan` and the printer.
3. Client internet traffic passes from `lan` to `wwan` and is source-NATed.
4. DHCP keeps the printer at a fixed address on `lan`.
5. Avahi advertises the IPP service so clients can discover the printer. An allowed request to the gateway's IPP port is forwarded to it.

## Assumptions to validate

- The radio and driver support the required STA/AP combination.
- The printer actually supports the advertised IPP capabilities.
- Package names and interface names match the installed OpenWrt release.
- The upstream network allows clients to reach the gateway's IPP port.

## Security posture

Treat upstream Wi-Fi as untrusted. Keep the default input and forwarding policies restrictive, then allow the required source network, protocol, and port explicitly. The addresses in this repository are reserved for documentation; a real deployment needs its own non-conflicting private subnets.
