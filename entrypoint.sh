#!/bin/sh
set -e

cat > /app/server_config.json << CONF
{
  "server_host": "0.0.0.0",
  "server_port": ${SERVER_PORT:-2083},
  "tunnel_key": "${TUNNEL_KEY}",
  "debug_timing": ${DEBUG_TIMING:-false}
}
CONF

exec /app/goose-server -config /app/server_config.json
