#!/usr/bin/env bash
# Switch the portfolio's display name (current name -> a new display name).
# Keeps URLs (nullchalant.github.io) and handle links (github.com/nullchalant) intact.
set -euo pipefail

usage() {
	cat <<'EOF'
usage: ./rename.sh "Your Real Name" [--dry-run]

  --dry-run   preview how many replacements would happen; change nothing
  -h, --help  show this help

Only display text is replaced (nav, hero, avatar, about, footer, title/meta,
404, README). URLs and the GitHub handle are intentionally left untouched.
EOF
}

DRY=0
NAME=""
for arg in "$@"; do
	case "$arg" in
	--dry-run) DRY=1 ;;
	-h | --help)
		usage
		exit 0
		;;
	-*)
		echo "error: unknown option: $arg" >&2
		usage >&2
		exit 2
		;;
	*)
		if [ -n "$NAME" ]; then
			echo "error: only one name argument is allowed" >&2
			exit 2
		fi
		NAME="$arg"
		;;
	esac
done

if [ -z "$NAME" ]; then
	usage >&2
	exit 2
fi
case "$NAME" in
*$'\n'* | *$'\r'*)
	echo "error: name must be a single line" >&2
	exit 2
	;;
esac

cd "$(dirname "$0")"

python3 -I - "$NAME" "$DRY" <<'PY'
import sys

name, dry = sys.argv[1], sys.argv[2] == "1"
files = ["index.html", "404.html", "README.md"]

initial = name[:1].upper()
rest = name[1:].lstrip()

subs = [
    ("R Bercasio — Independent Security Researcher &amp; Red Teamer",
     f"{name} — Independent Security Researcher &amp; Red Teamer"),
    ("R Bercasio is an independent information security researcher",
     f"{name} is an independent information security researcher"),
    ('<span class="brand"><b>R</b>&nbsp;Bercasio</span>',
     f'<span class="brand"><b>{initial}</b>&nbsp;{rest}</span>'),
    ('"R Bercasio" appears in the title/meta',
     f'"{name}" appears in the title/meta'),
    ("whoami → R Bercasio", f"whoami → {name}"),
    ('<div class="name">R Bercasio</div>', f'<div class="name">{name}</div>'),
    ("I'm <b>R Bercasio</b>", f"I'm <b>{name}</b>"),
    ("© 2026 R Bercasio", f"© 2026 {name}"),
    ("404 — R Bercasio", f"404 — {name}"),
    ("Personal portfolio site for **R Bercasio**", f"Personal portfolio site for **{name}**"),
]

total = 0
for fn in files:
    s = open(fn, encoding="utf-8").read()
    out, n = s, 0
    for a, b in subs:
        c = out.count(a)
        if c:
            out = out.replace(a, b)
            n += c
    print(f"{fn}: {n} replacement(s)")
    total += n
    if not dry and n:
        open(fn, "w", encoding="utf-8").write(out)

print(("DRY-RUN — " if dry else "") + f"total {total} replacement(s)")
if dry:
    print("no files were changed")
PY

cat <<'EOF'

Notes:
- Display text lang ang nabago. Hindi ginalaw ang:
    nullchalant.github.io   (site URL)
    github.com/nullchalant  (account links)
- Kung i-rename mo rin ang GitHub account, magbabago ang URL at ang ARAH
  module path (go.mod + imports) + repo links — separate migration 'yon.
- I-review ang diff bago i-push:  git diff
EOF
