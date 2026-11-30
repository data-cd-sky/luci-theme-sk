# OpenWrt LuCI theme

A clean, responsive LuCI theme for OpenWrt 25.12. The interface displays the
name **OpenWrt**, includes no logo, supports light and dark color modes, and
uses LuCI's existing views and data APIs.

## Compatibility

The source targets the LuCI revision pinned by OpenWrt 25.12.6:

- OpenWrt: `v25.12.6`
- LuCI: `75a306df84a020c57a631ef5b4c02ace56d93387`

The package follows the `openwrt-25.12` theme API: ucode header/footer
templates, UCI theme registration, and a LuCI menu JavaScript module. It does
not add backend services, menu entries, or RPC permissions.

## Naming

The visible product name and internal theme identifiers are deliberately
separate:

| Namespace | Value |
| --- | --- |
| UI display name | `OpenWrt` |
| Source/package directory | `luci-theme-sk` |
| Package | `luci-theme-sk` |
| UCI key | `luci.themes.sk` |
| Media/template slug | `sk` |
| Menu module | `menu-sk.js` |

OpenWrt 25.12 already ships an official package named `luci-theme-openwrt`.
Using `luci-theme-sk` avoids a package and file-ownership conflict. The UI
still displays the required name **OpenWrt**.

## Source tree

```text
luci-theme-sk/
├── Makefile
├── LICENSE
├── NOTICE
├── htdocs/luci-static/sk/
│   ├── cascade.css
│   └── theme.css
├── htdocs/luci-static/resources/menu-sk.js
├── root/etc/uci-defaults/30_luci-theme-sk
└── ucode/template/themes/sk/
    ├── header.ut
    └── footer.ut
```

No logo, icon file, font, external web asset, settings page, ACL, or new data
source is included.

## Add to an independent feed

Place `luci-theme-sk` at the root of a custom feed repository. In the OpenWrt
25.12.6 build tree, add the feed URL and branch to `feeds.conf`:

```text
src-git custom_theme https://example.invalid/your/feed.git;main
```

Then update and install the feed package metadata:

```sh
./scripts/feeds update custom_theme
./scripts/feeds install luci-theme-sk
make menuconfig
```

Select **LuCI → Themes → luci-theme-sk**, then build the package:

```sh
make package/feeds/custom_theme/luci-theme-sk/compile V=s
```

OpenWrt 25.12 uses APK packages. The resulting `.apk` is written below
`bin/packages/<architecture>/custom_theme/`.

## Add to a LuCI source tree

Copy this directory to `themes/luci-theme-sk/`. The Makefile detects that
layout and includes `../../luci.mk`. Install the package metadata and build
with the normal OpenWrt/LuCI workflow.

## Install on OpenWrt 25.12

Use an APK built for the device's exact OpenWrt release and package
architecture. Copy it to the router and run:

```sh
apk add --allow-untrusted /tmp/luci-theme-sk-*.apk
rm -f /tmp/luci-indexcache.*
rm -rf /tmp/luci-modulecache/
/etc/init.d/uhttpd restart
```

`--allow-untrusted` is appropriate only for a local package you built and
transferred yourself. A published feed should be signed and installed without
that option.

On a fresh install, the UCI defaults script registers and selects the theme.
On package upgrade, it preserves the user's current theme selection. To select
it manually:

```sh
uci set luci.main.mediaurlbase='/luci-static/sk'
uci commit luci
rm -f /tmp/luci-indexcache.*
rm -rf /tmp/luci-modulecache/
/etc/init.d/uhttpd restart
```

## Uninstall safely

The removal hook switches away from this theme before deleting its UCI entry.
It tries Bootstrap, OpenWrt 2020, then the official OpenWrt theme. For a manual
uninstall, select another installed theme first, then run:

```sh
apk del luci-theme-sk
```

## Color mode

The initial mode follows `prefers-color-scheme`. The top-right button switches
between light and dark and saves the choice in browser `localStorage` under
`sk-theme-mode`. The preference is browser-local and does not need an RPC or
UCI settings page.

## Validation before release

Build and device validation should cover:

- login, overview, status, network, system, software, and package pages;
- tables, forms, validation errors, modals, progress and empty states;
- desktop and narrow/mobile viewports;
- light and dark modes, keyboard focus, and reduced motion;
- fresh install, upgrade, manual theme switching, and uninstall fallback;
- the exact generated APK on OpenWrt 25.12.6.

See `NOTICE` for upstream attribution. The package is licensed under
Apache-2.0.
