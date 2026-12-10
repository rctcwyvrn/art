# Dev environment for the portfolio site — the single source of truth for
# tools. CI builds through this same file (.github/workflows/deploy.yml runs
# `nix-shell --run "zola build"`), so local and deployed builds use the same
# zola. There are no project libraries.
{ pkgs ? import (builtins.fetchTarball {
    # nixos-unstable as of 2026-12-10, pinned for zola 0.23.6 (matches the
    # zola in ~/.nix-profile). Bump by taking a new rev + hash.
    url = "https://github.com/NixOS/nixpkgs/archive/f13cc2263db2091fb4650f8029eb334455cbde33.tar.gz";
    sha256 = "101xhac7fam2s52l79qrajwx95svjpipr0jhvc54r0f0hz2ajhri";
  }) {} }:

pkgs.mkShell {
  packages = with pkgs; [
    zola
    exiftool  # strip GPS etc. from photos before committing (see README)
  ];
}
