# SigmaOS-pkgs

Package build recipes (`pkgbuilds/`) and Debian `trixie-sigmaos` `.deb` overlay metadata (`debian/`) for SigmaOS (`GPL-3.0-or-later`).

## Debian `trixie-sigmaos` Overlay (`debian/`)

- `debian/conf/distributions`: `reprepro` repository layout (`Codename: trixie-sigmaos`, `amd64`, `arm64`, `source`).
- `debian/sigmaos-meta/debian/`: `debhelper-compat (= 13)` packaging for:
  - `sigmaos-archive-keyring` (`/usr/share/keyrings/` GPG keyrings for `Signed-By=`)
  - `sigmaos-base` (`apparmor`, `apt-listchanges`, `needrestart`, `pipewire`, `wireplumber`, `ufw`, `unattended-upgrades`)
  - `sigmaos-desktop-xfce` (`task-xfce-desktop`, `blueman`, `bluez`, `cups`, `firefox-esr`, `orca`, `network-manager-gnome`)

## Verification

- `bash tests/debian-overlay.sh` (validates `distributions`, `control`, `changelog` via `dpkg-parsechangelog`, `copyright`, and executable `rules`).

## Roadmap

- Build and publish `sigmaos-meta` `.deb` packages into `trixie-sigmaos` via `SigmaOS-reprepro` and `SigmaOS-lintian` CI gates.
