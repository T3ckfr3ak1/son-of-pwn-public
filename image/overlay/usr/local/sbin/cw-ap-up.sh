#!/usr/bin/env bash
set -euo pipefail

IFACE="${CW_WLAN_AP:-wlan0}"

if [[ -f /etc/communitywatch/feature-flags/disable-provision-ap ]]; then
	echo "cw-ap-up: provisioning AP disabled by feature flag." >&2
	exit 0
fi

if command -v nmcli >/dev/null 2>&1; then
	nmcli device set "$IFACE" managed no || true
fi

ip addr flush dev "$IFACE" 2>/dev/null || true
if ! ip addr add 192.168.4.1/24 dev "$IFACE" 2>/dev/null; then
	ip addr replace 192.168.4.1/24 dev "$IFACE" || true
fi

ip link set "$IFACE" up

cleanup() {
	if [[ -f /run/communitywatch-hostapd.pid ]]; then
		kill "$(cat /run/communitywatch-hostapd.pid)" || true
	fi
}

trap cleanup EXIT INT TERM

mkdir -p /run/communitywatch
HP_DEF=/etc/communitywatch/hostapd/open.conf

if grep -q "^interface=$IFACE" "$HP_DEF"; then
	HP_RUNTIME="$HP_DEF"
else
	sed -e "s/^interface=.*/interface=$IFACE/" "$HP_DEF" >/run/communitywatch/hostapd-runtime.conf
	HP_RUNTIME=/run/communitywatch/hostapd-runtime.conf
fi

/usr/sbin/hostapd -B -P /run/communitywatch-hostapd.pid "$HP_RUNTIME"

exec /usr/sbin/dnsmasq -C /etc/communitywatch/dnsmasq/ap.conf \
	-k -x /run/communitywatch-dnsmasq.pid --bind-dynamic
