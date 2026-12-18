#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Verify the SigmaOS Debian trixie overlay metadata and reprepro layout.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/debian/conf/distributions"
CTRL="$ROOT/debian/sigmaos-meta/debian/control"
CHLOG="$ROOT/debian/sigmaos-meta/debian/changelog"
RULES="$ROOT/debian/sigmaos-meta/debian/rules"

for f in "$DIST" "$CTRL" "$CHLOG" "$RULES" "$ROOT/debian/sigmaos-meta/debian/copyright"; do
  [[ -s "$f" ]] || { echo "Missing or empty Debian overlay file: $f" >&2; exit 1; }
done

[[ -x "$RULES" ]] || { echo "debian/rules is not executable" >&2; exit 1; }
grep -Fq 'Codename: trixie-sigmaos' "$DIST" || { echo "distributions missing trixie-sigmaos codename" >&2; exit 1; }
! grep -qiE '^Suite:\s*stable\b' "$DIST" || { echo "distributions must not use floating stable suite" >&2; exit 1; }

for pkg in sigmaos-archive-keyring sigmaos-base sigmaos-desktop-xfce; do
  grep -Fq "Package: $pkg" "$CTRL" || { echo "control missing Package: $pkg" >&2; exit 1; }
done

if command -v dpkg-parsechangelog >/dev/null 2>&1; then
  dpkg-parsechangelog -l "$CHLOG" >/dev/null
fi

echo "PASS: SigmaOS Debian trixie-sigmaos overlay verified."
