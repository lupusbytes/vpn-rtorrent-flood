FROM alpine:3.25.1 AS build
# Also used for libtorrent, which is released together with rTorrent under the same version number
# renovate: datasource=github-tags depName=rakshasa/rtorrent extractVersion=^v(?<version>.*)$
ARG RTORRENT_VERSION=0.16.25

RUN apk add --no-cache \
    autoconf \
    autoconf-archive \
    automake \
    build-base \
    curl-dev \
    libtool \
    linux-headers \
    ncurses-dev \
    openssl-dev \
    pkgconf \
    xmlrpc-c-dev \
    zlib-dev

# Build libtorrent (static, so it embeds into the rtorrent binary)
RUN wget -O /tmp/libtorrent.tar.gz "https://github.com/rakshasa/libtorrent/archive/refs/tags/v${RTORRENT_VERSION}.tar.gz" \
    && tar -xzf /tmp/libtorrent.tar.gz -C /tmp \
    && cd "/tmp/libtorrent-${RTORRENT_VERSION}" \
    && autoreconf -i \
    && ./configure \
        --prefix=/usr \
        --disable-debug \
        --enable-static \
        --disable-shared \
    && make -j"$(nproc)" \
    && make install

# Build rtorrent
RUN wget -O /tmp/rtorrent.tar.gz "https://github.com/rakshasa/rtorrent/archive/refs/tags/v${RTORRENT_VERSION}.tar.gz" \
    && tar -xzf /tmp/rtorrent.tar.gz -C /tmp \
    && cd "/tmp/rtorrent-${RTORRENT_VERSION}" \
    && autoreconf -i \
    && ./configure \
        --prefix=/usr \
        --disable-debug \
        --with-xmlrpc-c \
    && make -j"$(nproc)" \
    && make install

# Final stage/image (minimal rtorrent runtime)
FROM alpine:3.25.1

ENV PUID=1000
ENV PGID=1000
ENV INCOMING_PORT=50000

# Optional ENV's
ENV DEFAULT_GATEWAY=
ENV DNS_SERVERS=

COPY --from=build /usr/bin/rtorrent /usr/bin/rtorrent

# Install runtime dependencies
RUN apk add --no-cache \
    curl \
    libstdc++ \
    ncurses \
    openssl \
    su-exec \
    tini \
    xmlrpc-c \
    zlib

# Create volumes/directories with correct ownerships
RUN mkdir "/data" && chown "$PUID":"$PGID" "/data"
VOLUME [ "/data" ]

COPY rtorrent.rc /etc/rtorrent/rtorrent.rc
COPY entrypoint.sh /run/entrypoint.sh

# Healthy when rTorrent listens for incoming connections. Checks every second during startup, and then every 30 seconds.
HEALTHCHECK --start-period=30s --start-interval=1s CMD netstat -ltn | grep -q ":$INCOMING_PORT "

ENTRYPOINT ["/sbin/tini", "--", "/run/entrypoint.sh"]