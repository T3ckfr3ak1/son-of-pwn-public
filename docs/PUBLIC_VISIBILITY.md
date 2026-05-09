# Publishing this `public` branch

GitHub treats **every branch of a private repository as private.** Anonymous users receive **404** everywhere until the repo (or fork) visibility changes.

Typical setups:

### Option 1 — separate **public mirror** repo (recommended)

```bash
# One-time: clone your private mono-repo or fetch this branch elsewhere
git checkout public
git remote add publication https://github.com/OWNER/son-of-pwn-public.git
git push publication public:main
```

Keep syncing whenever marketing-facing overlay changes land:

```bash
git push publication public:main
```

Attach **`.img.xz` plus SHA256 sums** exclusively through **GitHub Releases** on the public mirror.

### Option 2 — toggle entire repository visibility

Switching **`T3ckfr3ak1/son-of-pwn`** itself to **Public** exposes *all branches* (`main`, `public`, experimentation). Prefer Option 1 unless the whole project is intentionally public.
