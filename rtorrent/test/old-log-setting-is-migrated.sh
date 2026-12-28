#!/bin/bash
set -e

export IMAGE="$1"
export PUID=1000
export PGID=1000

cd "$(dirname "$0")/environment"
trap "docker compose down --volumes" EXIT

# Start rTorrent, to create the config
docker compose up --detach --wait

# Use every log level that rTorrent 0.16.25 accepts, and 0.16.26 doesn't
docker compose exec rtorrent sed -i '/^log.add_output/d' /data/rtorrent.rc
docker compose exec -T rtorrent sh -c "cat >> /data/rtorrent.rc" << EOF

log.add_output = "critical", "log"
log.add_output = "error", "log"
log.add_output = "warn", "log"
log.add_output = "notice", "log"
log.add_output = "info", "log"
log.add_output = "debug", "log"
log.add_output = "storage", "log"
log.add_output = "storage_critical", "log"
log.add_output = "storage_error", "log"
log.add_output = "storage_warn", "log"
log.add_output = "storage_notice", "log"
log.add_output = "storage_info", "log"
log.add_output = "torrent_critical", "log"
log.add_output = "torrent_error", "log"
log.add_output = "torrent_warn", "log"
log.add_output = "torrent_notice", "log"
log.add_output = "torrent_info", "log"
EOF
docker compose down

# rTorrent doesn't start when the config has a setting that it doesn't know
if ! docker compose up --detach --wait --wait-timeout 20; then
    echo "FAIL: rTorrent doesn't start with the old log levels" >&2
    exit 1
fi

# Errors about torrents, like a full disk, are only logged with this setting
if ! docker compose exec rtorrent grep '^log.add_output = "torrent_events", "log"' /data/rtorrent.rc; then
    echo "FAIL: Errors about torrents aren't logged after the migration" >&2
    exit 1
fi

duplicates="$(docker compose exec rtorrent sh -c "grep '^log.add_output' /data/rtorrent.rc | sort | uniq -d")"
if [ -n "$duplicates" ]; then
    echo "FAIL: The config has duplicate lines after the migration" >&2
    exit 1
fi

echo "PASS: The old log levels are migrated"
