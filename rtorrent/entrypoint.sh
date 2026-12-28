#!/bin/sh
echo "Deleting locks"
rm -rf /data/session/rtorrent.lock /data/session/rtorrent.pid

if [[ ! -z "$DNS_SERVERS" ]]; then
    echo "Setting DNS server(s) to $DNS_SERVERS"
    echo $DNS_SERVERS | tr ',' '\n' | while read server; do echo "nameserver $server"; done > /etc/resolv.conf
elif [[ ! -z "$DEFAULT_GATEWAY" ]]; then
    echo "Warning: DNS_SERVERS is not set. Set it to prevent DNS lookups from bypassing $DEFAULT_GATEWAY"
fi

if [[ ! -z "$DEFAULT_GATEWAY" ]]; then
    OLD_DEFAULT_GATEWAY="$(ip route show default | awk '/default/ {print $3}')"
    echo "Changing default gateway from $OLD_DEFAULT_GATEWAY to $DEFAULT_GATEWAY"

    if ! route add default gw $DEFAULT_GATEWAY dev eth0; then
        echo "Failed to change the default gateway. Is NET_ADMIN added, and is $DEFAULT_GATEWAY on the same network?" >&2
        exit 1
    fi

    route del default gw $OLD_DEFAULT_GATEWAY dev eth0
fi

if [[ ! -f "/data/rtorrent.rc" ]]; then
    cp /etc/rtorrent/rtorrent.rc /data/rtorrent.rc
fi

if grep -q "^network\.port_random\.set" /data/rtorrent.rc; then
    echo "Migrating network.port_random.set to network.listen.port.random.set"
    sed -i "s/^network\.port_random\.set[[:space:]]*=\(.*\)$/network.listen.port.random.set =\1/g" /data/rtorrent.rc
fi

if grep -q "^network\.port_range\.set" /data/rtorrent.rc; then
    echo "Migrating network.port_range.set to network.listen.port.set"
    sed -i "s/^network\.port_range\.set[[:space:]]*=[[:space:]]*\([0-9]*\)-\([0-9]*\)[[:space:]]*$/network.listen.port.set = \1/g" /data/rtorrent.rc
fi

# Log levels that rTorrent doesn't accept, and what they are replaced with
old_log='^([[:space:]]*log\.add_output[[:space:]]*=[[:space:]]*)"?'
if grep -qE "$old_log(critical|error|warn|notice|info|debug|storage|(storage|torrent)_(critical|error|warn|notice|info))\"?[[:space:]]*," /data/rtorrent.rc; then
    echo "Migrating log.add_output to the new log levels"
    sed -i -E \
        -e "s/$old_log(critical|error|warn)\"?([[:space:]]*,.*)/\1\"errors\"\3\n\1\"torrent_events\"\3/" \
        -e "s/$old_log(notice|info)\"?([[:space:]]*,.*)/\1\"errors\"\3\n\1\"events\"\3\n\1\"torrent_events\"\3/" \
        -e "s/$old_log(debug)\"?([[:space:]]*,.*)/\1\"errors\"\3\n\1\"events\"\3\n\1\"debug_trace\"\3\n\1\"torrent_events\"\3/" \
        -e "s/$old_log(torrent_(critical|error|warn|notice|info))\"?([[:space:]]*,.*)/\1\"torrent_events\"\4/" \
        -e "s/$old_log(storage(_(critical|error|warn|notice|info))?)\"?([[:space:]]*,.*)/\1\"storage_errors\"\5\n\1\"storage_events\"\5/" \
        /data/rtorrent.rc

    # Several old levels can have the same replacement, so only keep the first of each line
    awk '!/^[[:space:]]*log\.add_output/ || !seen[$0]++' /data/rtorrent.rc > /tmp/rtorrent.rc &&
        cat /tmp/rtorrent.rc > /data/rtorrent.rc
    rm -f /tmp/rtorrent.rc
fi

echo "Setting rTorrent incoming port to $INCOMING_PORT"
grep -q "^network\.listen\.port\.set" /data/rtorrent.rc
if [[ $? == 0 ]]; then
    sed -i "s/^network\.listen\.port\.set.*/network.listen.port.set = $INCOMING_PORT/g" /data/rtorrent.rc
else
    sed -i "$ a ## Set the incoming port" /data/rtorrent.rc
    sed -i "$ a network.listen.port.set = $INCOMING_PORT" /data/rtorrent.rc
fi

chown "$PUID:$PGID" /data /data/rtorrent.rc

# Take over the files of an existing setup, in case PUID or PGID has changed
# The downloads themselves are not changed, since there can be a lot of them
if [ -d /data/session ]; then
    chown "$PUID:$PGID" /data/downloads
    chown -R "$PUID:$PGID" /data/log /data/session /data/watch
fi

echo "Starting rTorrent as $PUID:$PGID"
exec su-exec "$PUID:$PGID" rtorrent -o import=/data/rtorrent.rc -o system.daemon.set=true
