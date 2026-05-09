# Publishing this `public` branch

GitHub treats **every branch of a private repository as private.** Anonymous users receive **404** everywhere until the repo (or fork) visibility changes.

Typical setups:

### Option 1 — separate **public mirror** repo (recommended)

```bash
# One-time from your private clone:
git checkout public
git remote add public https://github.com/T3ckfr3ak1/son-of-pwn-public.git
git push public public:main
```

Keep the mirror current:

```bash
git push public public:main
```

Attach **`.img.xz` plus SHA256 sums** through **GitHub Releases** on **[son-of-pwn-public](https://github.com/T3ckfr3ak1/son-of-pwn-public)** when you publish builds.

### Option 2 — toggle entire repository visibility

Switching **`T3ckfr3ak1/son-of-pwn`** itself to **Public** exposes *all branches* (`main`, `public`, experimentation). Prefer Option 1 unless the whole project is intentionally public.
