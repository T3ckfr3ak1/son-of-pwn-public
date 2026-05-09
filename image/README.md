# Image artefacts (filesystem overlay & pi‑gen wiring)

Contents:

| Folder / file | Role |
|----------------|------|
| **`overlay/`** | Drops into Raspberry Pi OS rootfs (`/etc`, `/usr/local/sbin`, …): systemd units, **`hostapd`**, **`dnsmasq`**, tmpfiles snippets. |
| **`config/sensor.defaults.yaml`** | Shipped read-only to **`/etc/communitywatch/`** inside baked images—override at runtime via the sensor API (**`/etc/communitywatch/sensor.yaml`**) once paired. |
| **`pigen-config/config`** | `pi-gen` `IMG_NAME`, locale, **`DEPLOY_COMPRESSION`**, **`ENABLE_SSH`**, Debian **`RELEASE`** pin. |
| **`pigen-stage/stage2/99-communitywatch/`** | Debian package installs + **`pip install`** CUSTOM stage—**requires **`sensor/`** sources at **`COMMUNITYWATCH_SRC`** for full reproducible firmware builds.** |
| **`scripts/`** | Prepare injection + Docker build driver + developer hot-overlay helper referencing sources. |

High-level flashing & bring-up checklist: **`../docs/FLASHING.md`**.
