#!/bin/bash -e

CW_SRC="__CW_ROOT__"

if [ ! -d "${CW_SRC}/sensor/communitywatch_sensor" ]; then
	echo "COMMUNITYWATCH sensor sources missing below ${CW_SRC}" >&2
	exit 2
fi

install -Dm644 "${CW_SRC}/image/config/sensor.defaults.yaml" \
	"${ROOTFS_DIR}/etc/communitywatch/sensor.defaults.yaml"

rsync -a "${CW_SRC}/image/overlay/" "${ROOTFS_DIR}/"

chmod 0755 "${ROOTFS_DIR}/usr/local/sbin/cw-ap-up.sh" || true

install -d "${ROOTFS_DIR}/opt/communitywatch/sensor-src"
rsync -a --delete \
	"${CW_SRC}/sensor/" "${ROOTFS_DIR}/opt/communitywatch/sensor-src/" \
	--exclude ".pytest_cache" \
	--exclude "__pycache__" \
	--exclude ".ruff_cache" \
	--exclude "*.pyc"
