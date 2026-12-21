# Changelog

## Unreleased

### Added

- add trixie-sigmaos reprepro layout, sigmaos-meta deb packaging, and verification test (2026-12-18, `12ea656`)
- Add sigmaos-setup-wizard recipe (first-boot wizard) (2026-12-06, `03542e2`)
- Add calamares and sigmaos-calamares recipes (2026-12-06, `198e76f`)

### Fixed

- point Dockerfile mirrors at the SigmaOS channels (2026-12-15, `47dedfa`)
- update sha256sums for renamed payload files (2026-12-15, `b60724b`)
- finish sigmaos-pkg-builder rename in builder scripts (2026-12-15, `dd0463d`)
- Fix sigmaos-steam-fex recipe branding leftovers (2026-12-06, `4fa2de5`)
- Fix sigmaos-keyring recipe and repoint dependents (2026-12-06, `a5f01ac`)

### Changed

- 1.5.1-1 -> 1.5.5-2, rebase disable-update-check patch (2026-12-21, `82e16cc`)
- give sigmaos-archive-keyring a real payload (2026-12-20, `d270518`)
- align sigmaos-meta metapackages with pkgs-deb overlay (2026-12-20, `45c5828`)
- drop stale sigmaos-keyring entry (2026-12-15, `00bb43d`)
- finish omarchy->sigmaos sweep in package scripts and metadata (2026-12-06, `80169bf`)
- Point third-party package scriptlets at SigmaOS commands and paths (2026-12-06, `0f7987d`)
- Migrate core packages and release tooling to the SigmaOS contract (2026-12-06, `d72f64b`)
- sigmaos-setup-wizard: use full commit sha for _commit (2026-12-06, `9b404cb`)
- sigmaos-setup-wizard: pin _commit to the binary-adding commit (2026-12-06, `6a45a91`)
- register sigmaos-setup-wizard (2026-12-06, `99356a8`)
- sigmaos-setup-wizard: add package metadata (2026-12-06, `69d2690`)
- SigmaOS fork of omarchy-pkgs: rebrand + fork policy (2026-11-23, `fdb7af2`)
