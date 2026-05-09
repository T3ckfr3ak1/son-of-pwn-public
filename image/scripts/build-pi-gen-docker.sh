#!/usr/bin/env bash
# Run pi-gen inside Docker — requires privileged container + ample disk (>20 GB recommended).
#
# Usage (from Ubuntu host or GitHub-hosted runner):
#   export COMMUNITYWATCH_SRC="$( cd 'Son of Pwn/..' && pwd )" # repo root holding Son of Pwn/
#   export PI_GEN_DIR="$PWD/work/pi-gen"
#   ./Son\ of\ Pwn/image/scripts/prepare-pi-gen-tree.sh
#   sudo ./Son\ of\ Pwn/image/scripts/build-pi-gen-docker.sh
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SON_OF_PWN="$(cd "${SCRIPT_DIR}/../.." && pwd)"

export COMMUNITYWATCH_SRC="${COMMUNITYWATCH_SRC:-${SON_OF_PWN}}"

PI_GEN_DEFAULT="${PWD}/pi-gen"
export PI_GEN_DIR="${PI_GEN_DIR:-${PI_GEN_DEFAULT}}"

export CLONE_PI_GEN="${CLONE_PI_GEN:-1}"
"${SCRIPT_DIR}/prepare-pi-gen-tree.sh"

cd "${PI_GEN_DIR}"

sudo env COMMUNITYWATCH_SRC="${COMMUNITYWATCH_SRC}" ./build-docker.sh

echo "Artifacts under ${PI_GEN_DIR}/deploy/"
