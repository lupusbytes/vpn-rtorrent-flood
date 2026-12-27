#!/bin/bash
set -e

export IMAGE="$1"

cd "$(dirname "$0")/environment"
trap "docker compose down --volumes" EXIT

# Start rTorrent as one user, to create files that belong to that user
export PUID=1000
export PGID=1000
docker compose up --detach --wait
docker compose down

# Start rTorrent as another user, with the same files
export PUID=1234
export PGID=5678
docker compose up --detach --wait

# The new socket should belong to the new user
owner="$(docker compose exec rtorrent stat -c %u:%g /data/rtorrent.sock)"

if [ "$owner" != "1234:5678" ]; then
    echo "FAIL: rTorrent runs as $owner instead of 1234:5678" >&2
    exit 1
fi

echo "PASS: The user can be changed later"
