# OpenWrt Wireless Printer and Access Point

This project started with an annoying family routine. Whenever someone needed to print something, they had to ask me. I would take the printer out of storage, connect it to my PC, print the document, and put everything away again.

An old router gave me a way to stop being the family's print server. I installed OpenWrt, connected the printer over Ethernet, and used Avahi and IPP to make it available over Wi-Fi.

While setting it up, I noticed that the part of the house where the printer would live also had poor Wi-Fi coverage. I expanded the setup into an access point that connects to the home network as a Wi-Fi station. The finished device keeps the printer online and provides a usable connection in that dead zone.

This repository is a worked example, not a firmware image or a configuration bundle to copy blindly. Radio support, interface names, available packages, and firewall behavior vary between OpenWrt releases and devices.

```mermaid
flowchart LR
  Clients[Family devices] -->|local Wi-Fi AP| Gateway[OpenWrt router]
  Gateway -->|STA Wi-Fi / Travelmate| UplinkA[Home Wi-Fi]
  Gateway -->|optional fallback| UplinkB[Second known network]
  Gateway -->|Ethernet| Printer[IPP printer]
  Gateway -->|Avahi advertisement| Clients
  Clients -->|IPP :631| Gateway
  Gateway -->|DNAT :631| Printer
```

## What's included

- A wired printer that everyone on the network can reach.
- An Avahi service file for AirPrint discovery.
- IPP DNAT with access limited by source network and port.
- A single-radio STA/AP configuration that adds coverage near the printer.
- Two Travelmate uplink profiles for switching between known Wi-Fi networks.
- Scripts for health checks, backups, and checking that public examples stay sanitized.

## Repository layout

| Path | Purpose |
| --- | --- |
| [`examples/openwrt`](examples/openwrt) | Sanitized UCI and Avahi examples. |
| [`docs/architecture.md`](docs/architecture.md) | Zones, interfaces, and traffic paths. |
| [`docs/setup.md`](docs/setup.md) | A safe order for adapting the configuration. |
| [`docs/troubleshooting.md`](docs/troubleshooting.md) | Checks for the main failure modes. |
| [`docs/lessons-learned.md`](docs/lessons-learned.md) | What mattered while building and debugging it. |
| [`scripts`](scripts) | Health-check, backup, and sanitization scripts. |

## Start here

1. Read the [architecture](docs/architecture.md) and check whether your radio supports STA and AP mode at the same time.
2. Copy the examples to a private working directory and replace every `<PLACEHOLDER>` there.
3. Install the packages required by your OpenWrt release. The original setup used Travelmate, Avahi, and OpenWrt's firewall tooling.
4. Apply one part at a time and keep physical or serial recovery access available.
5. Run `./scripts/health-check.sh` on the router after each change. Store backups outside the repository.

## Safety and privacy

The examples use placeholders and IP ranges reserved for documentation. They do not contain the source archive, credentials, real SSIDs, MAC addresses, printer UUIDs, serial numbers, or the original network layout. Check them before publishing changes:

```sh
./scripts/validate-public-snapshot.sh
```

Do not commit your live `/etc/config`, wireless keys, `sysupgrade` backups, DHCP leases, or exported diagnostics.

## License

MIT. See [LICENSE](LICENSE).
