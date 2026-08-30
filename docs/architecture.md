# Architecture

## Intent

The gateway provides continuity when a primary Wi-Fi uplink disappears. It acts as a Wi-Fi station toward an upstream network while serving a separate local AP and wired printer segment. A client only needs to know the local AP; Travelmate handles selection of known upstream networks.

## Boundaries

`lan` is the trusted local zone: local AP clients and the wired printer network. `wwan` is an untrusted uplink zone: its input and forwarding policies remain restrictive, while masquerading lets local clients reach the selected upstream. The only upstream-to-local path in the example is TCP IPP on port 631, DNATed to the printer. mDNS traffic is allowed only when the chosen Avahi design needs it.

The sample service advertises an IPP printer. It is not an mDNS reflector configuration; enabling reflection expands the discovery boundary and deserves separate testing and firewall review.

## Data flow

1. Travelmate chooses an authenticated upstream profile and brings up `wwan`.
2. The local AP stays available on `lan`, so client association does not depend on upstream switching.
3. Local client traffic is forwarded from `lan` to `wwan` and source-NATed.
4. The printer retains a stable DHCP reservation on `lan`.
5. Avahi publishes the IPP service. A permitted upstream IPP request reaches the gateway and is DNATed to the printer.

## Assumptions to validate

- The radio/driver can sustain the desired STA/AP channel and throughput combination.
- The printer actually supports the advertised IPP capabilities.
- The selected OpenWrt release packages and interface names match the configuration.
- Upstream policy allows the relevant client-to-gateway traffic.

## Security posture

Treat upstream Wi-Fi as hostile by default. Keep default input and forwarding policies restrictive, allow only the protocol/port/source combination needed, and avoid broad `wwan` to `lan` forwarding. The example address space is documentation-only; choose a non-conflicting private design for a real deployment.
