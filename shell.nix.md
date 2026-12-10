# shell.nix

## Function
Dev environment: pins nixpkgs and provides `zola` (builds the site) and `exiftool` (strips photo metadata before commit).

## Interface
- `nix-shell` → `zola` (0.23.6 at the current pin) and `exiftool` on PATH.
- CI runs `nix-shell --run "zola build"`; this file is the CI toolchain too.

## Implementation
- Pin is nixos-unstable rev `f13cc226…` (2026-12-10), chosen so zola matches the one in `~/.nix-profile`.
- No project libraries exist, so there is no package-manager lockfile.

## Assertions
- nixpkgs is pinned by rev + sha256, never a channel.
- Any tool a build step needs is listed in `packages`.
