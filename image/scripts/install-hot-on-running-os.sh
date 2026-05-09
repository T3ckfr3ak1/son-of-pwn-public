#!/usr/bin/env bash
# Apply CommunityWatch overlays + reinstall sensor on already-running aarch64 Debian / Raspberry Pi OS.
set -euo pipefail

SON_OF_PWN="$(realpath "${1:? pass path to Son of Pwn dir}")"

if [[ ! -d "${SON_OF_PWN}/sensor/communitywatch_sensor" ]]; then
	echo "Son of Pwn repo missing sensors at ${SON_OF_PWN}" >&2
	exit 2
fi

install -Dm644 "${SON_OF_PWN}/image/config/sensor.defaults.yaml" /etc/communitywatch/sensor.defaults.yaml

rsync -a "${SON_OF_PWN}/image/overlay/" /
chmod 0755 /usr/local/sbin/cw-ap-up.sh || true

rm -rf /opt/communitywatch/sensor-src
mkdir -p /opt/communitywatch/sensor-src
rsync -a "${SON_OF_PWN}/sensor/" /opt/communitywatch/sensor-src/ \
	--exclude ".pytest_cache" \
	--exclude "__pycache__"

mkdir -p /var/log/communitywatch /var/lib/communitywatch
python3 -m venv /opt/communitywatch/sensor-venv
/opt/communitywatch/sensor-venv/bin/pip install --upgrade pip setuptools wheel
/opt/communitywatch/sensor-venv/bin/pip install /opt/communitywatch/sensor-src

systemctl daemon-reload
systemctl enable communitywatch-provision-ap.service communitywatch-sensor.service
systemctl restart communitywatch-provision-ap.service communitywatch-sensor.service

echo "Applied CommunityWatch overlays; services restarted."
