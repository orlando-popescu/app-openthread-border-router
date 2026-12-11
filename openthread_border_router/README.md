# Home Assistant App: OpenThread Border Router (Secondary)

Secondary OpenThread Border Router app for a second Thread RCP. It runs alongside
the official app, using `wpan1`, an independent REST API and Web UI port, and
isolated firewall chains.

**NOTE:** This requires a supported 802.15.4 capable radio with OpenThread
RCP firmware. If you are using [Home Assistant Yellow](https://www.home-assistant.io/yellow/) or [Home Assistant Connect ZBT-1](https://www.home-assistant.io/connectzbt1/) (previously called SkyConnect) then
the correct firmware is automatically installed.

![Supports aarch64 Architecture][aarch64-shield]

## About

This app is intended for a SONOFF MP10 reached over TCP. See [DOCS.md](DOCS.md)
for the required `network_device` configuration and operational caveats.

[aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
