#!/bin/bash
set -e

export IMAGE="$1"
export PUID=1234
export PGID=5678

cd "$(dirname "$0")/environment"
trap "docker compose down --volumes" EXIT

# Start rTorrent
docker compose up --detach --wait

# The socket should belong to the configured user
owner="$(docker compose exec rtorrent stat -c %u:%g /data/rtorrent.sock)"

if [ "$owner" != "1234:5678" ]; then
    echo "FAIL: rTorrent runs as $owner instead of 1234:5678" >&2
    exit 1
fi

echo "PASS: rTorrent runs as the configured user"
