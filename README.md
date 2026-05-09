# CommunityWatch Sensor (Raspberry Pi)

**CommunityWatch Sensor** is a Raspberry Pi–based image for teams that need **authorized, defensive visibility** on **networks and equipment they operate** or have **explicit written permission** to assess. It is meant to work alongside other CommunityWatch clients so operators can provision, monitor health, and manage configuration through normal tools—**not** for eavesdropping on unrelated networks or interfering with radios you do not own.

**Target hardware:** Raspberry Pi **4** (2 GB is a common reference) and **Pi 5** on the same 64‑bit Raspberry Pi OS line; use a quality SD card or USB boot per Raspberry Pi guidance.

---

## Flash a release image (what most people need)

1. **Download** the published **`.img.xz`** for your release from **GitHub Releases** on this repository (or the download location your operator provides).
2. **Verify** the checksum published with that release.
3. **Write** the image with **Raspberry Pi Imager**, **balenaEtcher**, or another trusted imager.
4. **First boot:** prefer **Ethernet** until the device is enrolled and updated; Wi‑Fi details are easier to fix when you already have reachability.

Step-by-step detail, first-boot tips, and light troubleshooting: **[`docs/FLASHING.md`](docs/FLASHING.md)**.

---

## What you get (without the engineering tour)

After imaging, the Pi runs a **headless sensor stack** maintained as **free software** under the **GNU GPL v3 (or later)**. Outwardly you should expect:

- A **small Linux appliance** purpose-built for the CommunityWatch role—not a generic desktop.
- **Provisioning and health** flows designed to be completed with your **normal operator tooling** (for example the CommunityWatch mobile app), rather than by hand-editing low-level service configuration.
- **Updates and policy** that your organization controls; treat default credentials and factory-style settings as **temporary** and rotate them as soon as the device is on your network.

This public project publishes **release images**, **flashing guidance**, and the **license**. It does **not** document internal architecture, custom protocols, or implementation specifics—those stay with the private engineering tree.

---

## License

Licensed under the **GNU General Public License v3.0** (or, at your option, any later version). Full text: [`LICENSE`](LICENSE). Canonical summary of user rights: [https://www.gnu.org/licenses/gpl-3.0.html](https://www.gnu.org/licenses/gpl-3.0.html).

You are responsible for complying with **local law**, **spectrum rules**, **computer misuse rules**, and any **contracts** that apply where you deploy the sensor.

<!-- SPDX-License-Identifier: GPL-3.0-or-later -->
