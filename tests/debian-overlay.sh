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

# sigmaos-archive-keyring must actually ship the keyring + sources entry.
KEYRING_GPG="$ROOT/debian/sigmaos-meta/sigmaos-archive-keyring.gpg"
KEYRING_INSTALL="$ROOT/debian/sigmaos-meta/debian/sigmaos-archive-keyring.install"
SOURCES_FILE="$ROOT/debian/sigmaos-meta/sigmaos.sources"
[[ -s "$KEYRING_GPG" ]] || { echo "missing vendored archive keyring: $KEYRING_GPG" >&2; exit 1; }
if command -v gpg >/dev/null 2>&1; then
  gpg --show-keys "$KEYRING_GPG" >/dev/null 2>&1 \
    || { echo "vendored keyring is not a valid GPG keyring" >&2; exit 1; }
fi
[[ -s "$KEYRING_INSTALL" ]] || { echo "missing sigmaos-archive-keyring.install" >&2; exit 1; }
grep -Fq 'sigmaos-archive-keyring.gpg usr/share/keyrings/' "$KEYRING_INSTALL" \
  || { echo "keyring install rule missing" >&2; exit 1; }
grep -Fq 'sigmaos.sources etc/apt/sources.list.d/' "$KEYRING_INSTALL" \
  || { echo "sources install rule missing" >&2; exit 1; }
[[ -s "$SOURCES_FILE" ]] || { echo "missing sigmaos.sources" >&2; exit 1; }
grep -Fq 'Signed-By: /usr/share/keyrings/sigmaos-archive-keyring.gpg' "$SOURCES_FILE" \
  || { echo "sigmaos.sources missing Signed-By keyring" >&2; exit 1; }
grep -Fq 'trixie-sigmaos-security' "$SOURCES_FILE" \
  || { echo "sigmaos.sources missing security suite" >&2; exit 1; }
! grep -qi 'apt-key' "$SOURCES_FILE" || { echo "sigmaos.sources must not reference apt-key" >&2; exit 1; }

echo "PASS: SigmaOS Debian trixie-sigmaos overlay verified."
