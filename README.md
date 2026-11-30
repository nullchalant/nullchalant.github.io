# nullchalant.github.io

Personal portfolio site for **nullchalant** — hand-written static HTML, GitHub Pages.

Featured project: **ARAH** (Adaptive Recon & Assessment Harness) — started as a portfolio
project, now used by bug bounty hunters to speed up the first pass on a host.
Project page: https://nullchalant.github.io/arah/ · source: https://github.com/nullchalant/arah

## Structure

| File | Purpose |
|---|---|
| `index.html` | Single-page portfolio (hero, featured work, about, links) |
| `404.html` | GitHub Pages custom 404 (inherits the same look) |
| `.nojekyll` | Skip Jekyll processing |
| `rename.sh` | Swap the display name (`nullchalant` → your real name) without touching URLs |

## Switching to your real name

```bash
./rename.sh "Your Real Name" --dry-run   # preview counts
./rename.sh "Your Real Name"             # apply
git diff                                 # review
```

- Replaces **display text only** in `index.html`, `404.html`, `README.md` (nav, hero,
  avatar, about, footer, title/meta).
- If the executable bit is lost on clone: `chmod +x rename.sh` (or run `bash rename.sh`).
- Leaves these intact on purpose: `nullchalant.github.io` (site URL) and
  `github.com/nullchalant` (account links).
- If you also rename the **GitHub account**, the site URL changes
  (`yourname.github.io`) and ARAH's module path/imports + repo links need a separate
  migration — not handled by this script.

No build step, no external fonts/JS/trackers. Same design system as the ARAH project page
(colors, mono logo, cards).

## Deploy (GitHub Pages, user site)

This folder is meant to be the repo **`nullchalant.github.io`** — the special name that makes
GitHub Pages serve it at the domain root.

1. Create the public repo `nullchalant/nullchalant.github.io` on GitHub.
2. Push this folder to `main`:

```bash
cd /mnt/e/portfolio/nullchalant.github.io
git init -b main
git remote add origin https://github.com/nullchalant/nullchalant.github.io.git
git add -A
git commit -m "Portfolio site"
git push -u origin main
```

3. Repo → **Settings → Pages** → Deploy from a branch → `main` / **`/ (root)`** → Save.
4. Live at **https://nullchalant.github.io/** (build takes ~1 min).

## Links to keep in sync

- ARAH project page: `https://nullchalant.github.io/arah/`
- ARAH source: `https://github.com/nullchalant/arah`
- Update the ARAH version badge (`v0.4.2`) on releases.

## Scope

Public-safe content only: no engagement details, client names, private captures, or
personal data. Authorized-testing reminder stays on the page.
