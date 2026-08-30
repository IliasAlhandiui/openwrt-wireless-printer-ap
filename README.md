# OpenWrt Wi-Fi Failover Gateway

Repurposing a legacy FRITZ!Box-class device as a resilient OpenWrt gateway: it stays connected to an available upstream Wi-Fi network while hosting a local access point, routes a wired printer LAN, and makes IPP/AirPrint discoverable with Avahi and narrowly scoped firewall rules.

This is a portfolio case study and a reusable reference—not a drop-in image. Hardware support, wireless concurrency, interface names, package availability, and firewall behavior vary by OpenWrt release and target.

```mermaid
flowchart LR
  Clients[Client devices] -->|Wi-Fi AP| Gateway[OpenWrt gateway]
  Gateway -->|STA Wi-Fi / Travelmate| UplinkA[Upstream Wi-Fi A]
  Gateway -->|failover| UplinkB[Upstream Wi-Fi B]
  Gateway -->|routed LAN| Printer[IPP printer]
  Gateway -->|Avahi advertisement| Clients
  Clients -->|IPP :631| Gateway
  Gateway -->|DNAT :631| Printer
```

## What it demonstrates

- Concurrent station (STA) and access-point (AP) operation on a constrained legacy device.
- Travelmate-managed selection between known Wi-Fi uplinks.
- A separate wired LAN for a printer, rather than exposing the whole LAN upstream.
- AirPrint/IPP discovery through a local Avahi service definition.
- IPP DNAT and firewall policy limited to the service and source segment that need access.
- Small scripts for health checks, configuration backups, and public-snapshot validation.

## Repository layout

| Path | Purpose |
| --- | --- |
| [`examples/openwrt`](examples/openwrt) | Public-safe UCI and Avahi examples. |
| [`docs/architecture.md`](docs/architecture.md) | Network boundaries and traffic flows. |
| [`docs/setup.md`](docs/setup.md) | Adaptation and deployment sequence. |
| [`docs/troubleshooting.md`](docs/troubleshooting.md) | Focused diagnostic paths. |
| [`docs/lessons-learned.md`](docs/lessons-learned.md) | Design trade-offs and transferable lessons. |
| [`scripts`](scripts) | Health check, backup, and safety validation utilities. |

## Start here

1. Read the [architecture](docs/architecture.md) and confirm that your radio supports concurrent STA/AP operation.
2. Copy the example files to a private working area; replace every `<PLACEHOLDER>` locally.
3. Install and configure the relevant OpenWrt packages, typically `travelmate`, `avahi-daemon`, and the firewall tooling for your release.
4. Apply changes incrementally with physical or serial recovery access available.
5. Run `./scripts/health-check.sh` on the router and keep backups outside version control.

## Safety and privacy

The examples deliberately use placeholders and RFC documentation addresses. They contain no source archive, credentials, real SSIDs, device MAC addresses, printer UUIDs, serial numbers, or real private network layout. Run the public-snapshot check before publishing changes:

```sh
./scripts/validate-public-snapshot.sh
```

Do not commit your live `/etc/config`, wireless keys, `sysupgrade` backups, DHCP leases, or exported diagnostics.

## License

MIT. See [LICENSE](LICENSE).
