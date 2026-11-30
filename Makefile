# SPDX-License-Identifier: Apache-2.0

include $(TOPDIR)/rules.mk

PKG_NAME:=luci-theme-sk
PKG_VERSION:=1.0.0
PKG_RELEASE:=1

LUCI_TITLE:=OpenWrt LuCI theme
LUCI_DESCRIPTION:=A clean, responsive light and dark LuCI theme displayed as OpenWrt.
LUCI_DEPENDS:=+luci-base
LUCI_PKGARCH:=all
LUCI_MINIFY_CSS:=0
LUCI_MINIFY_JS:=0
LUCI_URL:=https://github.com/data-cd-sky/luci-theme-sk
LUCI_MAINTAINER:=data-cd-sky

PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE

# The internal package name is intentionally luci-theme-sk.
define Package/luci-theme-sk/postrm
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] || [ "$${PKG_UPGRADE}" = 1 ] || {
	if [ "$$(uci -q get luci.main.mediaurlbase)" = "/luci-static/sk" ]; then
		for fallback in Bootstrap OpenWrt2020 OpenWrt; do
			path="$$(uci -q get luci.themes.$$fallback)"
			[ -n "$$path" ] || continue
			uci set luci.main.mediaurlbase="$$path"
			break
		done
		[ -n "$$path" ] || uci -q delete luci.main.mediaurlbase
	fi
	uci -q delete luci.themes.sk
	uci commit luci
}
endef

ifneq ($(wildcard ../../luci.mk),)
include ../../luci.mk
else
include $(TOPDIR)/feeds/luci/luci.mk
endif

# call BuildPackage - OpenWrt buildroot signature
