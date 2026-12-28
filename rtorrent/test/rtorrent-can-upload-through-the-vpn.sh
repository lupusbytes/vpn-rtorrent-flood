#!/bin/bash
set -e

export IMAGE="$1"
export TRACKER="tracker-for-upload"

cd "$(dirname "$0")/vpn"
trap "docker compose down --timeout 1 --volumes" EXIT

# Start both sides of the tunnel, both rTorrents, the tracker and the DNS server
docker compose up --build --detach --wait

# rTorrent already has the file
torrent_files="../two-rtorrents"
docker compose cp $torrent_files/file.txt rtorrent:/data/downloads/
docker compose cp $torrent_files/tracker/file.torrent rtorrent:/data/watch/start/

# Wait until it has loaded the torrent, so that it's ready for the other side to connect
docker compose exec rtorrent timeout 20 sh -c "until ls /data/session/*.torrent; do sleep 1; done"

# The remote rTorrent connects to the remote WireGuard, which forwards the port through the tunnel
docker compose cp $torrent_files/tracker/file.torrent remote-rtorrent:/data/watch/start/
wait_for_file="until grep uploaded /data/downloads/file.txt; do sleep 1; done"

if ! docker compose exec remote-rtorrent timeout 60 sh -c "$wait_for_file"; then
    echo "FAIL: rTorrent can't upload through the VPN" >&2
    exit 1
fi

echo "PASS: rTorrent can upload through the VPN"
