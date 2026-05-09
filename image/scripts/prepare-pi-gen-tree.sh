#!/usr/bin/env bash
# Prepare pi-gen checkout with lite skips + CommunityWatch injection.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SON_OF_PWN="$(cd "${SCRIPT_DIR}/../.." && pwd)"
PI_GEN_DIR="${PI_GEN_DIR:-$(pwd)/pi-gen}"

COMMUNITYWATCH_SRC="${COMMUNITYWATCH_SRC:-${SON_OF_PWN}}"

CLONE_PI_GEN="${CLONE_PI_GEN:-1}"

if [[ "${CLONE_PI_GEN}" != "0" ]]; then
	if [[ ! -d "${PI_GEN_DIR}/.git" ]]; then
		echo "Cloning pi-gen arm64 branch into ${PI_GEN_DIR}"
		git clone --depth 1 --branch arm64 https://github.com/RPi-Distro/pi-gen.git "${PI_GEN_DIR}"
	fi
else
	echo "CLONE_PI_GEN=0 — assuming ${PI_GEN_DIR} exists"
fi

SRC_STAGE="${SCRIPT_DIR}/../pigen-stage/stage2/99-communitywatch"
DST_STAGE="${PI_GEN_DIR}/stage2/99-communitywatch"

echo "Installing ${DST_STAGE}"

rm -rf "${DST_STAGE}"
mkdir -p "${DST_STAGE}"

cp "${SRC_STAGE}/00-packages-nr" "${DST_STAGE}/"

cp "${SRC_STAGE}/02-run-chroot.sh" "${DST_STAGE}/02-run-chroot.sh"
chmod 0755 "${DST_STAGE}/02-run-chroot.sh"

cp "${SRC_STAGE}/01-run.sh" "${DST_STAGE}/01-run.sh"
chmod 0755 "${DST_STAGE}/01-run.sh"
sed -i "s|__CW_ROOT__|${COMMUNITYWATCH_SRC}|g" "${DST_STAGE}/01-run.sh"

install -Dm644 "${SCRIPT_DIR}/../pigen-config/config" "${PI_GEN_DIR}/config"

echo "Applying lite SKIP markers (desktop stages skipped)."
touch "${PI_GEN_DIR}/stage3/SKIP" "${PI_GEN_DIR}/stage3/SKIP_IMAGES"
touch "${PI_GEN_DIR}/stage4/SKIP" "${PI_GEN_DIR}/stage4/SKIP_IMAGES"
touch "${PI_GEN_DIR}/stage5/SKIP" "${PI_GEN_DIR}/stage5/SKIP_IMAGES"

echo "Prepared pi-gen at ${PI_GEN_DIR} (CommunityWatch CUSTOM stage appended)."
