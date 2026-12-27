#!/bin/bash
set -e

export IMAGE="$1"
export PUID=1234
export PGID=5678

cd "$(dirname "$0")/environment"
trap "docker compose down --volumes" EXIT

# Start rTorrent
docker compose up --detach --wait

# Another user in the same group should be able to add files to the downloads
if ! docker compose exec --user 4321:5678 rtorrent touch /data/downloads/file; then
    echo "FAIL: The group can't add files to the downloads" >&2
    exit 1
fi

# It should also be able to change files that rTorrent creates
if ! docker compose exec --user 4321:5678 rtorrent sh -c "test -w /data/log/rtorrent-*.log"; then
    echo "FAIL: The group can't change files that are created by rTorrent" >&2
    exit 1
fi

echo "PASS: The group can change files"
