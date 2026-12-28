#!/bin/bash
set -e

export IMAGE="$1"

cd "$(dirname "$0")/flood"
trap "docker compose down --timeout 1 --volumes" EXIT

# Start Flood, both rTorrents and the tracker
docker compose up --detach --wait

# The uploader already has the file
docker compose cp ../two-rtorrents/file.txt uploader:/data/downloads/
docker compose cp ../two-rtorrents/tracker/file.torrent uploader:/data/watch/start/

# Flood's API needs a cookie, even without a password
curl="docker compose exec downloader curl --silent --show-error --fail --output /dev/null"
$curl --cookie-jar /tmp/cookies http://flood:3000/api/auth/verify

# Use Flood to add the torrent to the downloader
torrent='{"urls": ["http://tracker/file.torrent"], "start": true}'
$curl --cookie /tmp/cookies --json "$torrent" http://flood:3000/api/torrents/add-urls

# Flood should show that the torrent is downloaded
get_torrents="curl --silent --cookie /tmp/cookies http://flood:3000/api/torrents"
wait_for_download="until $get_torrents | grep -q '\"percentComplete\":100'; do sleep 1; done"

if ! docker compose exec downloader timeout 60 sh -c "$wait_for_download"; then
    echo "FAIL: Flood can't download a torrent" >&2
    exit 1
fi

echo "PASS: Flood can download a torrent"
