# Flashing CommunityWatch sensor images (public operators)

Two paths:

---

## A) Flash a **pre-built** image (recommended for most users)

1. Download **`*.img.xz`** from **GitHub Releases** (or wherever your team publishes artefacts).
2. Verify checksums supplied with the release.
3. Flash with **Raspberry Pi Imager**, **balenaEtcher**, or:

   ```bash
   xzcat communitywatch-sensor-*.img.xz | sudo dd of=/dev/sdX bs=4M conv=fsync status=progress
   ```

4. **First-boot checklist:**
   - **Ethernet** DHCP is the most reliable path if Wi‑Fi is misconfigured.
   - **Provisioning access point**: SSID **`CommunityWatch-Sensor`**, gadget gets **`192.168.4.0/24`**, sensor API **`http://192.168.4.1:8787/v1/health`** when the stack is enabled.
   - **Pair before enabling remote admin**: companion app **`POST /v1/bootstrap/pair`** supplies the Bearer token used on later calls.
   - **Rotate defaults**: change the **`pi`** user credential via Raspberry Pi OS first‑boot tooling or SSH once reachable.

**Disable provisioning AP temporarily (bench / EMI troubleshooting):**

```bash
sudo mkdir -p /etc/communitywatch/feature-flags
sudo touch /etc/communitywatch/feature-flags/disable-provision-ap
sudo systemctl restart communitywatch-provision-ap
```

---

## B) **Build** an image from this repository slice

Scripts under **`image/scripts/`** drive Raspberry Pi **`pi-gen`** (privileged Docker on Linux):

```bash
export PI_GEN_DIR="$(pwd)/work/pi-gen"
COMMUNITYWATCH_SRC="$(pwd)" ./image/scripts/prepare-pi-gen-tree.sh
sudo ./image/scripts/build-pi-gen-docker.sh
```

**Important:** the CUSTOM **`image/pigen-stage`** hooks copy and `pip install` the **`sensor/`** Python package from **`COMMUNITYWATCH_SRC`**. That package is omitted from this **`public`** branch intentionally; **full reproducible firmware builds currently require cloning the matching private revision** (same tree root so `sensor/` exists alongside `image/`) **or adapting the stage scripts** to unpack a packaged wheel tarball you supply.

Upstream **`pi-gen`** expectations: Debian/Ubuntu builder, **Docker + binfmt+qemu** for cross-arch, **Linux native filesystem paths**—not NTFS, not flaky WSL binds.

Artifacts land in **`${PI_GEN_DIR}/deploy/`** as **`*.img.xz`** (exact prefix follows `IMG_NAME` in `image/pigen-config/config`).

---

## Applying **overlay-only** tweaks on Raspberry Pi OS Lite (advanced)

Operators can selectively merge **`image/overlay`** onto an already-installed system (paths like `/etc/...`, `/usr/local/sbin/`)—review **`rsync`** targets first. The maintainer **`install-hot-on-running-os.sh`** script expects unpackaged **`sensor/`** sources; omit or edit that invocation if using release wheels instead.

Ensure shell snippets stay **LF-terminated** (`file`/`dos2unix`) before running on Linux hosts.

---

## Troubleshooting snapshot

| Symptom | Things to verify |
|---------|-------------------|
| No SSID **`CommunityWatch-Sensor`** | Radio name may not be **`wlan0`**—mirror the interface in **`/etc/communitywatch/hostapd/open.conf`** and `/etc/communitywatch/dnsmasq/ap.conf`. |
| `hostapd` fails | Conflicting **`NetworkManager`**—script attempts `nmcli device set wlan0 managed no`. |
| `RELEASE` Debian drift | Edit **`image/pigen-config/config`** **`RELEASE`** to match **`pi-gen`** `arm64` branch expectations before rebuilding. |
