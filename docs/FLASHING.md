# Flashing CommunityWatch Sensor images

This guide is for **operators** flashing a **published release**. It stays high level on purpose.

---

## 1. Download and verify

1. Open **GitHub Releases** for this repository (or your vendor’s download page).
2. Download the **`.img.xz`** (or equivalent) for the build you intend to run.
3. **Verify** the checksum your release notes publish (SHA‑256 or as provided). Do not skip this on shared or untrusted links.

---

## 2. Write the SD card

Use **Raspberry Pi Imager** or **balenaEtcher** if you want a guided flow. Advanced users can decompress and write with `dd` or another imager they trust.

**Tips:**

- Use a known-good SD card; avoid “too good to be true” cheap cards for production.
- Double-check the **target disk** so you do not overwrite a workstation drive.
- After writing, let the tool **eject** cleanly before removing the card.

---

## 3. First boot and reachability

1. Insert the card, apply power, and wait for the first boot sequence to finish (a few minutes on first start is normal).
2. **Ethernet (DHCP)** is the most reliable way to get the device on your network the first time. Use it if you can.
3. If your release notes describe a **temporary setup Wi‑Fi** for provisioning, use that only in a **controlled** environment and follow the **pairing / enrollment** flow in your **operator app** or the **printed quick-start** from your team.
4. **Change default passwords** and any **factory-style credentials** as soon as you have access through your normal admin path.

---

## 4. If something does not come up

| Symptom | What to try first |
|--------|-------------------|
| No response on the network | Confirm Ethernet link and DHCP; try a different cable or switch port. |
| Setup Wi‑Fi missing or unstable | Power-cycle once; move the Pi away from metal enclosures; check release notes for radio requirements. |
| Enrollment or app cannot “see” the device | Complete Ethernet bring-up first, then retry the app; ensure phone and Pi are on the intended management network. |

If problems persist, collect **power, link, and LED** observations and work with **your internal maintainer** or vendor support—this public doc does not describe internal services or debug hooks.

---

## Builds from this repository

**Supported path for the public project:** use **published release images**. Reproducing firmware from a partial public tree is **not** documented here and may not match what releases ship.

Maintainers who need reproducible builds should use the **private engineering repository** and published build runbooks—not this file.
