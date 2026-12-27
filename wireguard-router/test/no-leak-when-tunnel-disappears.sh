#!/bin/bash
set -e

export IMAGE="$1"
export WG_CONFIG="unreachable-vpn-server.conf"

cd "$(dirname "$0")/environment"
trap "docker compose down --timeout 1" EXIT

# Start the containers
docker compose up --detach --wait

# Send the client's traffic through the router, after checking that it has internet
docker compose exec client nc -z -w 4 1.1.1.1 443
docker compose exec client ip route replace default via 10.203.77.2

# Remove the tunnel while the router is running
docker compose exec wireguard ip link delete wg0

# The client should not have internet anymore
if docker compose exec client nc -z -w 4 1.1.1.1 443; then
    echo "FAIL: The client can still reach the internet" >&2
    exit 1
fi

echo "PASS: No leak when the tunnel disappears"
