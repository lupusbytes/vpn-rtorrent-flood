#!/bin/bash
set -e

export IMAGE="$1"
export PUID=1000
export PGID=1000

cd "$(dirname "$0")/environment"
trap "docker compose down --volumes" EXIT

# Start rTorrent, to create the config
docker compose up --detach --wait

# Comment out the port setting
docker compose exec rtorrent sed -i "s/^network.listen.port.set/#&/" /data/rtorrent.rc
docker compose down

# rTorrent is only healthy when it listens on INCOMING_PORT
if ! docker compose up --detach --wait --wait-timeout 20; then
    echo "FAIL: rTorrent ignores INCOMING_PORT when the setting is commented out" >&2
    exit 1
fi

echo "PASS: rTorrent uses INCOMING_PORT when the setting is commented out"
