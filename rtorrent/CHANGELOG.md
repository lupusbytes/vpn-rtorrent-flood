# Changelog

## [3.0.1](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v3.0.0...rtorrent@v3.0.1) (2027-01-01)


### Upgrades

* **deps:** update dependency rakshasa/rtorrent to v0.16.33 ([fea3c58](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/fea3c58dc91b278564712df5a9c83f230ec631b2))

## [3.0.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v2.1.4...rtorrent@v3.0.0) (2026-12-28)


### ⚠ BREAKING CHANGES

* remove automatic network.port_range config migration from 2.1.0 (2026-07-21)
* actually run rtorrent as the configured puid and pgid instead of 1000:1000

### New features

* add a healthcheck for rtorrent ([6281a3f](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/6281a3f17f115743e2ee7adc6190207458d6598e))
* give the configured pgid write access by default ([184fbb1](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/184fbb1603bb70a725403aba9ae77c0750f97b3d))
* warn when default_gateway is set without dns_servers ([c148d07](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/c148d07aba94dd847531a777d6549b9fc2fc16bd))


### Upgrades

* **deps:** update rakshasa-rtorrent to 0.16.32 ([8d8a9b1](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8d8a9b1b15c316b49afcdcf415cb6be8edc13073))


### Bug fixes

* actually run rtorrent as the configured puid and pgid instead of 1000:1000 ([e0cca3d](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/e0cca3d2bae5362bd6d7e04da0c72f03e2262d90))
* apply incoming_port when the setting is commented out ([869f2e7](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/869f2e793af4ef2aeb7022371357e9e828f86092))
* remove automatic network.port_range config migration from 2.1.0 (2026-07-21) ([1456e21](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/1456e21dee28309e410dec77afe0a7cd5071dd0f))
* stop the container when the default gateway can't be changed ([9b1d040](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/9b1d040832feb5c27afa0213770d61bf773664ff))

## [2.1.4](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v2.1.3...rtorrent@v2.1.4) (2026-12-26)


### Upgrades

* **deps:** update alpine docker tag to v3.25.1 ([68a8fe1](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/68a8fe198e1b9338e3a17533a47068435a4836af))

## [2.1.3](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v2.1.2...rtorrent@v2.1.3) (2026-12-04)


### Upgrades

* **deps:** update alpine docker tag to v3.25.0 ([8036add](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8036add8d39134fdd8e3523613b95dfae3dff1d2))

## [2.1.2](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v2.1.1...rtorrent@v2.1.2) (2026-11-08)


### Upgrades

* **deps:** update alpine docker tag to v3.24.4 ([cdbaeb1](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/cdbaeb15b58874aa75d43d082d86a0ecb4e8c609))

## [2.1.1](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v2.1.0...rtorrent@v2.1.1) (2026-10-22)


### Upgrades

* **deps:** update alpine docker tag to v3.24.3 ([86acdbe](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/86acdbe9efd21d79c56d5676c0ff86eb1b88e2bb))
* **deps:** update rakshasa-rtorrent to 0.16.25 ([17fabdb](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/17fabdba6c27cf996294b591acb14af399edd382))

## [2.1.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v2.0.0...rtorrent@v2.1.0) (2026-07-20)


### New features

* **config:** add automatic migration from obsolete `network.port_random.set` to `network.listen.port.random.set` ([28cdc2c](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/28cdc2cbe88216bd85aa81396e73f96bce3e4752))
* **config:** add automatic migration from obsolete `network.port_range.set` to `network.listen.port.set` ([208a58a](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/208a58a8df158329ddd43472ba1eef18f0824546))
* **config:** use non-obsolete commands to set incoming port ([8e89237](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8e89237cc7b3ae70667cd7ffb2bff6c60955af38))


### Upgrades

* **deps:** upgrade rtorrent to version 0.16.18 ([866e817](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/866e81713943175472a9182cde8bb99af59855c2))

## [2.0.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.14...rtorrent@v2.0.0) (2026-06-21)


### ⚠ BREAKING CHANGES

* remove deprecated or removed commands and redirects from config
* build rtorrent 0.16.14 from source

### New features

* use tini to init rtorrent ([6ca1cfb](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/6ca1cfb2b6d42f22581f239503fef83e19460076))


### Bug fixes

* build rtorrent 0.16.14 from source ([71b0b53](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/71b0b5342318ba0b002850eb62efc94054f867b3))
* remove deprecated or removed commands and redirects from config ([b4becfd](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/b4becfdd4c7c0418953588f71c413e875557dc4d))

## [1.4.14](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.13...rtorrent@v1.4.14) (2026-06-16)


### Upgrades

* **deps:** update alpine docker tag to v3.24.1 ([c22ca51](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/c22ca5165daf46426df1bd3fd95d7d7346912018))

## [1.4.13](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.12...rtorrent@v1.4.13) (2026-05-14)


### Upgrades

* **deps:** update alpine docker tag to v3.23.4 ([8e2b9d2](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8e2b9d274f523bbfeb8c2728b321cb153c404e50))

## [1.4.12](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.11...rtorrent@v1.4.12) (2026-02-15)


### Upgrades

* **deps:** update alpine docker tag to v3.23.3 ([2359a43](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/2359a4335718aa584738bb33c0d08698d8359bb9))

## [1.4.11](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.10...rtorrent@v1.4.11) (2025-12-18)


### Upgrades

* **deps:** update alpine docker tag to v3.23.2 ([8fb17ef](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/8fb17ef07e68cf3a31fc6dea17329857f6791106))

## [1.4.10](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.9...rtorrent@v1.4.10) (2025-11-11)


### Upgrades

* **deps:** update alpine docker tag to v3.22.2 ([69f0f32](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/69f0f329f07b02b0eee523165dc29f50c16cb7fe))

## [1.4.9](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.8...rtorrent@v1.4.9) (2025-07-15)


### Upgrades

* **deps:** update alpine docker tag to v3.22.1 ([7578a82](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/7578a82856de164dd771aba5bf11321e9da7512d))

## [1.4.8](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.7...rtorrent@v1.4.8) (2025-06-12)


### Bug fixes

* **rtorrent:** fix compatibility between flood:4.9.5 and rtorrent:0.15.2 [#48](https://github.com/lupusbytes/vpn-rtorrent-flood/issues/48) ([cce2f99](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/cce2f99f830b12ddd3dd502b1243cfbd58406d40))

## [1.4.7](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.6...rtorrent@v1.4.7) (2025-06-11)


### Upgrades

* **deps:** update alpine docker tag to v3.22.0 ([f1e5812](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/f1e5812b55adf3fb0855683cb29858d02cb4bbc1))

## [1.4.6](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.5...rtorrent@v1.4.6) (2025-02-17)


### Upgrades

* **deps:** update alpine docker tag to v3.21.3 ([550f62e](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/550f62eb68ad0ee57aeba8ff56dcabfc186437ec))

## [1.4.5](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.4...rtorrent@v1.4.5) (2025-01-09)


### Upgrades

* **deps:** update alpine docker tag to v3.21.2 ([d0d852c](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/d0d852c50b31526714cb4f3a2554e0d52d456541))

## [1.4.4](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.3...rtorrent@v1.4.4) (2025-01-08)


### Upgrades

* **deps:** update alpine docker tag to v3.21.1 ([7c5ba72](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/7c5ba72592283d0abef42ebf2b462e09711b3733))

## [1.4.3](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.2...rtorrent@v1.4.3) (2025-01-05)


### Bug Fixes

* **rtorrent:** set default network.xmlrpc.size_limit to 8m ([b838fab](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/b838fab4090be762c83aa0b975660a3af3f3ad37)), closes [#30](https://github.com/lupusbytes/vpn-rtorrent-flood/issues/30)

## [1.4.2](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent@v1.4.1...rtorrent@v1.4.2) (2024-12-07)


### Bug Fixes

* **deps:** update alpine docker tag to v3.21.0 ([faf6de9](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/faf6de94ad563cdfb2f854bd446e783c2643ee2e))

## [1.4.1](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/rtorrent-v1.4.0...rtorrent@v1.4.1) (2024-11-13)


### Bug Fixes

* **deps:** update alpine docker tag to v3.20.3 ([a8a1036](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/a8a10367916e91fd60a5062286b7c7a1ccd5316f))

## [1.4.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.3.0...v1.4.0) (2024-07-08)


### Features

* **rtorrent:** update alpine image to 3.20.1 ([530bde5](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/530bde5222ca6333205bfce57bf8c0dc7cd6e7f0))

## [1.3.0](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.2.0...v1.3.0) (2024-04-08)


### Features

* **rtorrent:** update alpine image to 3.19.1 ([1554822](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/1554822b1c39fad2141271838ad35c755fb2c632))

## [1.1.2](https://github.com/lupusbytes/vpn-rtorrent-flood/compare/v1.1.1...v1.1.2) (2024-01-09)


### Bug Fixes

* **rtorrent:** update alpine image to 3.18.5 ([b629c54](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/b629c54413cc82736132dc5a23879e7d0b1a90ce))

## 1.0.0 (2023-11-28)


### Features

* **rtorrent:** add dockerfile ([33f098a](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/33f098a49d14bf4655e956ac4079643dfc5611b6))
* **rtorrent:** add incoming port variable and default rtorrent.rc ([9fd1337](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/9fd133735c02f2dce0e7ac79a1d9d6b8ff7bd1b8))
* **rtorrent:** allow comma seperated array of dns server ([b079fec](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/b079fecf69da784697f0b76ec99fa23dffa025e1))


### Bug Fixes

* force docker re-release ([4a8db5f](https://github.com/lupusbytes/vpn-rtorrent-flood/commit/4a8db5f7530d17deda5daed187c8bb3ffda51b1f))
