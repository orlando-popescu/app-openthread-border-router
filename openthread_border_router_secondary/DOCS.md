# Home Assistant App: OpenThread Border Router (Secondary)

This is a second OTBR instance intended to run alongside Home Assistant's official
OpenThread Border Router app. It uses a separate Thread interface (default
`wpan1`), REST API port (`8082`) and Web UI port (`8090`).

## Intended configuration

For the SONOFF MP10 connected over TCP:

| Setting                | Value                                                     |
| ---------------------- | --------------------------------------------------------- |
| Device                 | Leave unset when using `network_device`                   |
| Network device         | MP10 hostname or IP and TCP port, e.g. `192.168.8.x:6638` |
| Baud rate              | `460800`                                                  |
| Hardware flow control  | Disabled                                                  |
| Thread interface       | `wpan1`                                                   |
| Disable border routing | Enabled                                                   |
| Firewall               | Disabled initially                                        |
| NAT64                  | Disabled                                                  |

The network device value is a bare `host:port` because this app's socat service
adds the TCP transport prefix itself.

## Important

- Keep the official OTBR running on `wpan0`; this app uses `wpan1`.
- The secondary starts with border routing and NAT64 disabled. It is intended to
  join the same existing Thread dataset as the primary router.
- The secondary REST API listens on port `8082`; its Web UI listens on `8090`.
- Do not form a new Thread network from the secondary app. Join the existing
  Thread dataset using its Web UI after confirming the app is stable.
- The RCP is reached over TCP. Upstream warns that this is more sensitive to
  latency and outages than a local UART/SPI connection; radio disconnections
  can leave stale routes until they expire.
- OTBR firewall ipsets are shared at host level. The secondary avoids deleting
  those global ipsets when it stops, but the primary app's own cleanup remains
  controlled by the official app.

## Installation

Add this repository in Home Assistant under **Settings → Apps → App store →
Repositories**:

`https://github.com/orlando-popescu/app-openthread-border-router`

Select **OpenThread Border Router (Secondary)**. The image must be published to
GitHub Container Registry and public before Supervisor can pull it.
