# Home Assistant App: OpenThread Border Router (Secondary)

## Installation

Follow these steps to get the app (formerly known as add-on) installed on your system:

1. In Home Assistant, add `https://github.com/orlando-popescu/app-openthread-border-router`
   as an app repository.
2. Find **OpenThread Border Router (Secondary)** and select it.
3. Select the **Install** button.

## How to use

This app is a second OTBR instance intended to run alongside the official app.
It uses `wpan1`, REST API port `8082`, and Web UI port `8090` by default.
Keep the official OTBR on `wpan0` unchanged.

For a SONOFF MP10 connected over TCP, set **Network device** to its bare
`host:port` (for example, `192.168.8.20:6638`). Leave **Device** unset, keep
hardware flow control disabled, and leave border routing, firewall, and NAT64
disabled initially.

The TCP RCP link is timing-sensitive. A disconnection can leave stale routes
until they expire, so do not use this instance to form a new Thread network.

### Web interface (advanced)

There is also a web interface provided by the OTBR. However, the web
interface has caveats (e.g. forming a network does not generate an off-mesh
routable IPv6 prefix which causes changing IPv6 addressing on first app
restart). It is still possible to enable the web interface for debugging
purpose. This secondary app exposes Web UI port `8090` and REST API port
`8082` by default.

## Configuration

App configuration:

| Configuration      | Description                                                                       |
| ------------------ | --------------------------------------------------------------------------------- |
| device             | Optional serial port; leave unset for a network RCP                               |
| baudrate           | Serial port baudrate (depends on firmware)                                        |
| flow_control       | If hardware flow control should be enabled (depends on firmware)                  |
| otbr_log_level     | Set the log level of the OpenThread BorderRouter Agent                            |
| firewall           | Enable OpenThread Border Router firewall to block unnecessary traffic             |
| nat64              | Enable NAT64 to allow Thread devices accessing IPv4 addresses                     |
| network_device     | IP address and port to connect to a network-based RCP (see below)                 |
| thread_interface   | Linux WPAN interface, normally `wpan1`                                            |
| disable_border_routing | Disable the secondary border-routing manager                                   |
| beta               | Enable beta mode to run a newer, experimental version of OpenThread Border Router |

> [!WARNING]
> The OTBR expects the RCP connected radio to be on a reliable link such as
> UART or SPI. Using TCP/IP to reach a remote RCP radio breaks this assumption.
> If the TCP/IP connection fails, the OTBR will not shutdown cleanly and leave
> stale routes in your network. This will lead to Thread devices to be
> potentially unreachable for up to 30 minutes (route lifetime) even when other
> routers are available.
>
> The RCP protocol is not designed to be transferred over an IP network: It is
> a timing-sensitive protocol. You might experience Thread issues if your
> network link has excessive latencies. As Thread is networking capable,
> running a Thread border router on the system the RCP radio is plugged in is
> recommended.

> [!NOTE]
> Network RCPs do not require a dummy serial device. The app uses a managed
> TCP-to-PTY bridge for the configured `network_device`.

## Support

Got questions?

You have several options to get them answered:

- The [Home Assistant Discord Chat Server][discord].
- The Home Assistant [Community Forum][forum].
- Join the [Reddit subreddit][reddit] in [/r/homeassistant][reddit]

In case you've found a bug, please [open an issue on our GitHub][issue].

[discord]: https://www.home-assistant.io/join-chat
[forum]: https://community.home-assistant.io
[reddit]: https://reddit.com/r/homeassistant
[issue]: https://github.com/home-assistant/app-openthread-border-router/issues
[openthread-platforms]: https://openthread.io/platforms
[nordic-nrf52840-dongle]: https://www.nordicsemi.com/Products/Development-hardware/nrf52840-dongle
[nordic-nrf52840-dongle-install]: https://docs.nordicsemi.com/bundle/ncs-latest/page/nrf/protocols/thread/tools.html#configuring_a_radio_co-processor
