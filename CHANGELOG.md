# Changelog

All notable changes to `luci-theme-sk` are documented here.

## v1.0.2 - 2026-12-01

- Added the centered ring browser favicon in the page header and at
  `/favicon.ico`.
- Normalized the favicon to a valid ICO container and added 16, 32, and 48
  pixel sizes for crisp browser tabs.
- Versioned the favicon URL so browsers refresh it after an upgrade.

## v1.0.1 - 2026-11-30

- Improved dark-mode contrast for primary and destructive buttons, interface
  headers, zone badges, and LuCI semantic color variables.
- Prevented a duplicate hostname in the header when the router hostname is
  `OpenWrt`.
- Allowed long table values to wrap cleanly on mobile screens.
- Prevented inactive realtime tab panels from shifting the page layout.

## v1.0.0 - 2026-11-30

- Published the first independent release for OpenWrt 25.12.
- Added responsive desktop and mobile layouts.
- Added light and dark color modes.
- Published a signed APKv3 repository for the architecture-independent package.
