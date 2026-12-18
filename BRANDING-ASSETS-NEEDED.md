# Branding assets still needed — Snipe Photo

Working list of everything the rebrand can't finish without new art, a running app, or an
upstream-side decision. Companion to the same document in SnipeVector.

## Done in this pass

- `assets/app-icon/` regenerated from `SNIPEPHOTO-icon.png`: `snipephoto.svg`,
  `snipephoto-small.svg`, `snipephoto-1024.png`, `snipephoto-macos-512.png`, `snipephoto.ico`,
  `snipephoto.icns`, full hicolor set under `com.snipebrowser.snipe-photo`.
- `docs/brand/snipe-photo-wordmark.png` + `snipe-photo-icon.png` from the Craft exports.
- `docs/brand/LICENSE-brand.txt` rewritten for the Snipe marks (Snipe Group Limited).
- `NOTICE` brand clause rewritten; upstream ArtCraft marks removed from the tree (see POTATO
  deletion note below).
- `assets/app-icon/LICENSE.txt` + `README.md` rewritten for the new art.
- File format: writes `.snipephoto`, reads `.snipephoto` and `.pcraft`
  (`craft_pcraft_format::LEGACY_EXTENSION`); OS registrations (mime.xml, Info.plist, WiX)
  list both.
- Portable mode accepts `PhotoCraft.portable` and reuses an existing `PhotoCraftData` dir.
- All git deps resolve from `steve12345585/snipe-*` forks; `Cargo.lock` has zero storytold
  sources. snipe-libs pinned at `e1500011` (snipe-sync incl. the EXTENSION flip commit).

## Needs a running app (multipass)

- **UI screenshots**: `docs/images/snipephoto-*.jpg` (9 files, renamed) still show the
  PhotoCraft UI/branding. Re-capture after a build runs.
- **Nightly icons**: `snipephoto-nightly-*` still carry the upstream fox art. Re-render
  against the new masters; `nightly-provenance.json` documents the old recipe.
- **macOS DMG background**: `packaging/macos/dmg/` art derives from the old fox icon — re-render.
- **True vector masters**: `snipephoto.svg`/`snipephoto-small.svg` embed the raster original;
  a real trace is the long-term fix (needs resvg/trace tooling).

## Upstream-config items to decide

- `sonar-project.properties`: still `storytold_snipephoto` / `sonar.organization=storytold` —
  needs a Snipe SonarCloud project or removal.
- `discord.gg/vs3eh5YhX` links remain (README, `crates/ui-egui/src/links.rs`, metainfo,
  WiX ARPHELPLINK): upstream's community invite, kept because no Snipe Discord exists.
- `storytold/photocraft-corpus` (xtask `corpus_pins.rs`): test corpus repo, not forked.
  Fetch is dev-only (`cargo xtask corpus`), not a build dep. Fork if the no-upstream rule
  should cover it.
- `Snipe-i18n` ships `locales/*/photocraft.tsv`: the build embeds it by that filename, so it
  works as-is; rename to `snipephoto.tsv` belongs to an i18n pass (keep both names during
  transition).
- `craft-update` suite table in snipe-libs still calls this app `vectorcraft`-style upstream
  rows (`suite::PHOTOCRAFT` = "photocraft"/"PhotoCraft"/"storytold/photocraft") — the suite
  metadata needs a Snipe row in a libs pass.
- `packaging/linux/flatpak-oci.sh`: `GITHUB_ACTOR` default is `storytold` (CI-only default).

## Deliberately preserved

- `craft-pcraft-format` crate name and the `.pcraft` read path (external crate name unchanged;
  `craft_pcraft_format` is not renamed).
- `PhotoCraft`/`ArtCraft` strings in `LICENSE-MIT`, `NOTICE` copyright line, `ATTRIBUTION.md`
  provenance rows, image `LICENSE-*` files, and code comments citing upstream issue numbers.
- `docs/images/*/LICENSE-MIT` files (third-party image provenance).

## POTATO deletions

- `docs/brand/artcraft-*` (8 files): upstream trademark files, deleted with user
  authorization after `snipe-photo-wordmark.png`/`snipe-photo-icon.png` were placed.
  Recoverable from git history.
