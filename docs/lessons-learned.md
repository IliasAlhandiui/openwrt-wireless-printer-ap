# Lessons learned

## Repurposed hardware can be useful infrastructure

A legacy router can solve a real availability problem when its role is narrow: bridge a changing uplink to stable local clients, not become a general-purpose network appliance.

## Continuity is an interface design problem

The local AP is the stable interface. Uplink switching stays behind it, so clients do not need to know which upstream Wi-Fi is active. This is the core value of the design, more than automated reconnection alone.

## Discovery and connectivity are different systems

AirPrint visibility comes from mDNS/Avahi; printing comes from IPP reachability and firewall/NAT policy. Debugging them separately makes failures legible and avoids unnecessarily broad network permissions.

## Narrow rules are operational documentation

A rule that names the printer service, limits the source segment, and exposes one port makes intent auditable. It is easier to test, remove, and explain than a permissive cross-zone forward.

## Portfolio takeaway

The project is small but realistic: it combines embedded Linux configuration, network segmentation, service discovery, failure-mode thinking, and safe operational practice.
