#!/bin/bash
set -e

export IMAGE="$1"
export WG_CONFIG="dns-setting.conf"

cd "$(dirname "$0")/environment"
trap "docker compose down --timeout 1" EXIT

# The router is healthy when the tunnel exists
if ! docker compose up --detach --wait wireguard; then
    echo "FAIL: A DNS setting in the config prevents the tunnel from starting" >&2
    exit 1
fi

echo "PASS: A DNS setting in the config doesn't prevent the tunnel from starting"
