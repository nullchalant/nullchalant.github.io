# nullchalant.github.io

Personal portfolio site for **R Bercasio** — hand-written static HTML, GitHub Pages.

Featured project: **ARAH** (Adaptive Recon & Assessment Harness) — one host, full surface:
fingerprint → JS/source-map mapping → detection checks → reflection/DOM → replayable findings.
Started as a portfolio project, now used by bug bounty hunters to speed up the first pass on a host.
Project page: https://nullchalant.github.io/arah/ · source: https://github.com/nullchalant/arah

## Structure

| File | Purpose |
|---|---|
| `index.html` | Single-page portfolio (hero, featured work, about, links) |
| `404.html` | GitHub Pages custom 404 (inherits the same look) |
| `assets/fonts.css` | `@font-face` for the self-hosted fonts |
| `assets/fonts/*.woff2` | Space Grotesk (display), Inter (body), JetBrains Mono (code) — latin subset, OFL |
| `.nojekyll` | Skip Jekyll processing |
| `rename.sh` | Swap the display name (current → new) without touching URLs |

## Switching the display name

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

No build step, no external JS/CDN/trackers — fonts are self-hosted (Space Grotesk, Inter,
JetBrains Mono). Dark blue/violet theme inspired by modern security lab sites.

## Deploy (GitHub Pages, user site)

**Live:** https://nullchalant.github.io/ — repo `nullchalant/nullchalant.github.io`
(public), Pages source `main` / `(root)`.

To update the site, just commit and push:

```bash
cd /mnt/e/portfolio/nullchalant.github.io
git add -A && git commit -m "Update portfolio"
git push
```

Pages rebuilds automatically (~1 min).

## Links to keep in sync

- ARAH project page: `https://nullchalant.github.io/arah/`
- ARAH source: `https://github.com/nullchalant/arah`
- Update the ARAH version badge (`v0.4.2`) on releases.

## Scope

Public-safe content only: no engagement details, client names, private captures, or
personal data. Authorized-testing reminder stays on the page.
