ARG OTBR_UPSTREAM_VERSION=3.5.0
FROM ghcr.io/home-assistant/app-openthread-border-router:${OTBR_UPSTREAM_VERSION}

# Override only the Home Assistant runtime scripts that need multi-instance
# awareness. OTBR binaries, libraries and other services remain from upstream.
COPY rootfs/ /

LABEL org.opencontainers.image.title="Home Assistant Secondary OpenThread Border Router"
LABEL org.opencontainers.image.description="Secondary OTBR instance with a distinct WPAN interface and API port"
LABEL org.opencontainers.image.source="https://github.com/orlando-popescu/app-openthread-border-router"
LABEL org.opencontainers.image.licenses="Apache-2.0"
