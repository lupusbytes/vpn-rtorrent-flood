# Changelog

## [1.6.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.16...wireguard-router@v1.6.0) (2026-12-28)


### New features

* add a healthcheck for the wireguard tunnel ([dd145c9](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/dd145c9ec54858c2c93f291d2906b78ba1c92d52))
* use the docker host's dns when dns_servers env variable is empty ([77384e9](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/77384e90a000882f3c91c1b732073be1ff1a2fb9))


### Bug fixes

* block traffic outside the tunnel, preventing leaks ([10380fa](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/10380fad57c5602a8dc35c29434a759ec8644172))
* ignore dns settings from the wireguard config instead of crashing ([91427dc](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/91427dcbda7d439eccf0bdc0740c7215c37c2048))
* output the name of the wg interface on startup ([a9df95e](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/a9df95e4e35b58c77f4fe33231fe55d5152343e0))
* remove incorrect (and harmless) volume declaration for the wireguard config ([a42a0e6](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/a42a0e6dbe146cfaad86e0675ee3cd3592ac7b9d))
* stop the container when the tunnel fails to start ([55c849c](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/55c849c026de705ab9d27e7341eca1d426179ad9))

## [1.5.16](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.15...wireguard-router@v1.5.16) (2026-12-26)


### Upgrades

* **deps:** update alpine docker tag to v3.25.1 ([68a8fe1](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/68a8fe198e1b9338e3a17533a47068435a4836af))

## [1.5.15](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.14...wireguard-router@v1.5.15) (2026-12-04)


### Upgrades

* **deps:** update alpine docker tag to v3.25.0 ([8036add](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8036add8d39134fdd8e3523613b95dfae3dff1d2))

## [1.5.14](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.13...wireguard-router@v1.5.14) (2026-11-07)


### Upgrades

* **deps:** update alpine docker tag to v3.24.4 ([cdbaeb1](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/cdbaeb15b58874aa75d43d082d86a0ecb4e8c609))

## [1.5.13](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.12...wireguard-router@v1.5.13) (2026-10-22)


### Upgrades

* **deps:** update alpine docker tag to v3.24.3 ([86acdbe](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/86acdbe9efd21d79c56d5676c0ff86eb1b88e2bb))

## [1.5.12](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.11...wireguard-router@v1.5.12) (2026-06-16)


### Upgrades

* **deps:** update alpine docker tag to v3.24.1 ([c22ca51](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/c22ca5165daf46426df1bd3fd95d7d7346912018))

## [1.5.11](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.10...wireguard-router@v1.5.11) (2026-05-14)


### Upgrades

* **deps:** update alpine docker tag to v3.23.4 ([8e2b9d2](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8e2b9d274f523bbfeb8c2728b321cb153c404e50))

## [1.5.10](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.9...wireguard-router@v1.5.10) (2026-02-15)


### Upgrades

* **deps:** update alpine docker tag to v3.23.3 ([2359a43](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/2359a4335718aa584738bb33c0d08698d8359bb9))

## [1.5.9](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.8...wireguard-router@v1.5.9) (2025-12-18)


### Upgrades

* **deps:** update alpine docker tag to v3.23.2 ([8fb17ef](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8fb17ef07e68cf3a31fc6dea17329857f6791106))

## [1.5.8](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.7...wireguard-router@v1.5.8) (2025-11-11)


### Upgrades

* **deps:** update alpine docker tag to v3.22.2 ([69f0f32](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/69f0f329f07b02b0eee523165dc29f50c16cb7fe))

## [1.5.7](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.6...wireguard-router@v1.5.7) (2025-07-15)


### Upgrades

* **deps:** update alpine docker tag to v3.22.1 ([7578a82](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/7578a82856de164dd771aba5bf11321e9da7512d))

## [1.5.6](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.5...wireguard-router@v1.5.6) (2025-06-11)


### Upgrades

* **deps:** update alpine docker tag to v3.22.0 ([f1e5812](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/f1e5812b55adf3fb0855683cb29858d02cb4bbc1))

## [1.5.5](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.4...wireguard-router@v1.5.5) (2025-02-17)


### Upgrades

* **deps:** update alpine docker tag to v3.21.3 ([550f62e](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/550f62eb68ad0ee57aeba8ff56dcabfc186437ec))

## [1.5.4](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.3...wireguard-router@v1.5.4) (2025-01-09)


### Upgrades

* **deps:** update alpine docker tag to v3.21.2 ([d0d852c](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/d0d852c50b31526714cb4f3a2554e0d52d456541))

## [1.5.3](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.2...wireguard-router@v1.5.3) (2025-01-08)


### Upgrades

* **deps:** update alpine docker tag to v3.21.1 ([7c5ba72](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/7c5ba72592283d0abef42ebf2b462e09711b3733))

## [1.5.2](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router@v1.5.1...wireguard-router@v1.5.2) (2024-12-07)


### Bug Fixes

* **deps:** update alpine docker tag to v3.21.0 ([faf6de9](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/faf6de94ad563cdfb2f854bd446e783c2643ee2e))

## [1.5.1](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/wireguard-router-v1.5.0...wireguard-router@v1.5.1) (2024-11-13)


### Bug Fixes

* **deps:** update alpine docker tag to v3.20.3 ([a8a1036](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/a8a10367916e91fd60a5062286b7c7a1ccd5316f))

## [1.5.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.4.0...v1.5.0) (2024-07-08)


### Features

* **wireguard-router:** update alpine image to 3.20.1 ([add88e9](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/add88e93598cb76653f9a429c98a41be499314ba))

## [1.2.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.1.2...v1.2.0) (2024-04-08)


### Features

* **wireguard-router:** update alpine image to 3.19.1 ([cd05e6c](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/cd05e6c0552e0b5592be85e35df4f957ee385dc7))

## [1.1.1](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.1.0...v1.1.1) (2024-01-09)


### Bug Fixes

* **wireguard:** update alpine image to 3.18.5 ([693b023](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/693b023e026a82854fbfdd84d843da7fa3c1ccc4))

## [1.1.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.0.0...v1.1.0) (2023-12-03)


### Features

* **wireguard-router:** add dockerfile ([c68a487](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/c68a48769e9ac07316088f88b7276c9d4dd39aaa))
