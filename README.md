# luci-theme-sk

A clean, responsive LuCI theme for OpenWrt 25.12. The interface displays the
name **OpenWrt**, includes no logo, and supports light and dark color modes.

This is an independent community project. It is not an official OpenWrt theme
or an official OpenWrt package repository.

Current release: `v1.0.2` / APK `1.0.2-r1`.

![Light overview](screenshots/overview-light.png)
![Dark overview](screenshots/overview-dark.png)
![Mobile overview](screenshots/overview-mobile.png)

## Compatibility

The source and published package target:

- OpenWrt `25.12`, tested on `25.12.6` x86/64;
- apk-tools `3.0.5`;
- LuCI commit `75a306df84a020c57a631ef5b4c02ace56d93387`.

The APK is architecture-independent (`noarch`/`all`) but should only be used
with the stated OpenWrt release series.

## Naming

| Namespace | Value |
| --- | --- |
| UI display name | `OpenWrt` |
| Source/package directory | `luci-theme-sk` |
| Package | `luci-theme-sk` |
| UCI key | `luci.themes.sk` |
| Media/template slug | `sk` |

OpenWrt already ships an official package named `luci-theme-openwrt`. The
separate package name avoids package and file-ownership conflicts.

## Install from the signed repository

Adding a third-party key and repository changes the packages your router
trusts. Review this repository and verify the public-key SHA-256 before
installing.

```sh
wget -O /tmp/luci-theme-sk-repository-v1.pem \
  https://data-cd-sky.github.io/luci-theme-sk/repository-v1.pem
echo '1b15e2f7bd329cbe1b1a6a06241d61c49cb185bfe35bad47beff4b291c499244  /tmp/luci-theme-sk-repository-v1.pem' | sha256sum -c -
cp /tmp/luci-theme-sk-repository-v1.pem /etc/apk/keys/luci-theme-sk-repository-v1.pem
chmod 0644 /etc/apk/keys/luci-theme-sk-repository-v1.pem
echo 'ndx https://data-cd-sky.github.io/luci-theme-sk/openwrt-25.12/noarch/packages.adb' >> /etc/apk/repositories.d/customfeeds.list
apk --force-refresh update
apk add luci-theme-sk
rm -f /tmp/luci-indexcache.*
rm -rf /tmp/luci-modulecache/
/etc/init.d/uhttpd restart
```

No `--allow-untrusted` flag is needed or recommended.

## Verify one release APK

Download the APK and `SHA256SUMS` from the same GitHub Release, then verify
the download:

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

The SHA-256 checksum verifies the individual download. Trust for installation
comes from the signed `packages.adb` repository index, which records the APK's
SHA-256 integrity hash. Install through the repository with `apk add
luci-theme-sk`; OpenWrt 25.12 does not require or normally emit a separate
signature on each APK file.

## Roll back completely

Select another installed theme before removal when possible. The package
removal hook also tries Bootstrap, OpenWrt 2020, then the official OpenWrt
theme as fallbacks.

```sh
apk del luci-theme-sk
sed -i '\|ndx https://data-cd-sky.github.io/luci-theme-sk/openwrt-25.12/noarch/packages.adb|d' /etc/apk/repositories.d/customfeeds.list
rm -f /etc/apk/keys/luci-theme-sk-repository-v1.pem
apk update
rm -f /tmp/luci-indexcache.*
rm -rf /tmp/luci-modulecache/
/etc/init.d/uhttpd restart
```

## Build from source

Use the OpenWrt 25.12.6 SDK for your target. Clone this repository into the SDK
package directory and build it:

```sh
git clone https://github.com/data-cd-sky/luci-theme-sk.git package/luci-theme-sk
make defconfig
make package/luci-theme-sk/clean
make package/luci-theme-sk/compile V=s
```

OpenWrt 25.12 emits an APK below `bin/packages/<architecture>/base/`. The
package declares `LUCI_PKGARCH:=all`, so its APK metadata is architecture
independent even when the SDK output directory is target-specific.

For a LuCI source checkout, place this repository at
`themes/luci-theme-sk/`. The Makefile detects that layout and includes
`../../luci.mk`.

## Theme behavior

A fresh install registers and selects the theme. An upgrade preserves the
current theme selection. To select it manually:

```sh
uci set luci.main.mediaurlbase='/luci-static/sk'
uci commit luci
rm -f /tmp/luci-indexcache.*
rm -rf /tmp/luci-modulecache/
/etc/init.d/uhttpd restart
```

The initial color mode follows `prefers-color-scheme`. The header button saves
the browser-local preference under `sk-theme-mode`. The theme adds no backend
service, menu entry, RPC permission, settings page, external web asset, logo,
or font; it ships only a local ICO favicon.

## Changelog

### v1.0.2

- Added the centered ring browser favicon in the page header and at
  `/favicon.ico`.
- Normalized the favicon container and added 16, 32, and 48 pixel sizes.
- Versioned the favicon URL to refresh browser caches after an upgrade.

### v1.0.1

- Improved dark-mode contrast for buttons, interface headers, zone badges, and
  LuCI semantic colors.
- Prevented the hostname from being shown twice when it is `OpenWrt`.
- Improved long-value wrapping on mobile layouts.
- Prevented inactive realtime tab panels from shifting the page layout.

See [CHANGELOG.md](CHANGELOG.md) for the full release history.

## Source tree

```text
htdocs/favicon.ico
htdocs/luci-static/resources/menu-sk.js
htdocs/luci-static/sk/{cascade.css,theme.css,favicon-ring.ico}
root/etc/uci-defaults/30_luci-theme-sk
ucode/template/themes/sk/{header.ut,footer.ut}
```

## License

Licensed under the Apache License 2.0. See [LICENSE](LICENSE). Upstream LuCI
attribution and modification notes are in [NOTICE](NOTICE).
