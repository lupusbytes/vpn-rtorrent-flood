#!/bin/bash
set -e

export IMAGE="$1"
export PUID=1234
export PGID=5678

cd "$(dirname "$0")/environment"
trap "docker compose down --volumes" EXIT

# Check that rTorrent starts without a gateway
docker compose up --detach --wait

# Changing the gateway is not allowed, because the container doesn't have NET_ADMIN
export DEFAULT_GATEWAY=192.0.2.1 # 192.0.2.0/24 is reserved for documentation (RFC 5737), so there is never a server here

if docker compose up --detach --wait; then
    echo "FAIL: rTorrent starts without using the configured gateway" >&2
    exit 1
fi

echo "PASS: rTorrent stops when the gateway can't be changed"
