#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# ==============================================================================
# Send OTBR discovery information to Home Assistant
# ==============================================================================
declare config
thread_if="$(bashio::config thread_interface)"
mapfile -t rest_api < /tmp/otbr-agent-rest-api

config=$(bashio::var.json \
    host "$(bashio::app.hostname)" \
    port "^${rest_api[1]}" \
    device "$(bashio::config 'device' || bashio::config 'network_device')" \
    firmware "$(ot-ctl -I "${thread_if}" rcp version | head -n 1)" \
)

# Send discovery info
if bashio::discovery "otbr" "${config}" > /dev/null; then
    bashio::log.info "Successfully sent discovery information to Home Assistant."
else
    bashio::log.error "Discovery message to Home Assistant failed!"
fi
