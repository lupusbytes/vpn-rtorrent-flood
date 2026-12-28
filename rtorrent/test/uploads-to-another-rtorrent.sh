#!/bin/bash
set -e

export IMAGE="$1"

cd "$(dirname "$0")/two-rtorrents"
trap "docker compose down --timeout 1 --volumes" EXIT

# Start both rTorrents and the tracker
docker compose up --detach --wait

# Only the uploader gets the file, but both get the torrent
docker compose cp file.txt uploader:/data/downloads/
docker compose cp tracker/file.torrent uploader:/data/watch/start/
docker compose cp tracker/file.torrent downloader:/data/watch/start/

# The downloader should get the file from the uploader
wait_for_file="until grep uploaded /data/downloads/file.txt; do sleep 1; done"

if ! docker compose exec downloader timeout 60 sh -c "$wait_for_file"; then
    echo "FAIL: The file was not uploaded to the other rTorrent" >&2
    exit 1
fi

echo "PASS: rTorrent can upload to another rTorrent"
