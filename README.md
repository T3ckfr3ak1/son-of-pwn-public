# CommunityWatch — Raspberry Pi image overlay (public slice)

This branch contains **only** the **`image/`** tree (filesystem overlay, pi-gen hooks, build helpers) and **operator-facing** documentation—intended for **public** sharing alongside pre-built SD images.

**Application source** (`sensor/` Python package), internal architecture notes, Android integration spec, and maintainer tooling live on the private `main` branch.

## ⚠️ GitHub visibility

GitHub **does not** expose branches to anonymous viewers while the repository is **private**. To make this content public you can:

1. **Create an empty public repository** (for example `son-of-pwn-public`), then push this branch:

   ```bash
   git remote add public https://github.com/YOU/son-of-pwn-public.git
   git push public public:main
   ```

2. Or **change this repository visibility** to public (reveals **all** branches unless you maintain a separate repo).

See **`docs/PUBLIC_VISIBILITY.md`**.

## What’s included

| Path | Description |
|------|--------------|
| `image/overlay/` | Rootfs drop-ins: systemd units, hostapd/dnsmasq, sysctl, tmpfiles |
| `image/config/` | Default `sensor.defaults.yaml` baked at image-build time |
| `image/pigen-*` | Fragment + CUSTOM `pi-gen` stage wired to **`COMMUNITYWATCH_SRC`** (repo root); **expects `sensor/` when building from source—see BUILD note inside `docs/FLASHING.md`** |
| `image/scripts/` | `prepare-pi-gen-tree.sh`, Docker build launcher, optional hot-install script |
| `docs/FLASHING.md` | Flashing pre-built images & bring-up checklist |

Hardware is aimed at Raspberry Pi **4 (2 GB)** reference SKU and **Pi 5** on the same 64‑bit lite line—see flashing doc for details.

## License

Licensed under **GNU GPLv3** — see `LICENSE`.
