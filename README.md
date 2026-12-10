# art

Art portfolio, resume, and statement of intent — a [Zola](https://www.getzola.org) site deployed to GitHub Pages at <https://art.ririryn.com>.

## Develop

```sh
nix-shell --run "zola serve"   # http://127.0.0.1:1111
```

## Add a work

```
content/works/<slug>/
  index.md     # front matter below, body = notes
  image.jpg    # the original; thumbnails are generated
```

```toml
+++
title = "Title"
date = 2026-03-01          # sorts the grid, newest first; year is shown
[extra]
image = "image.jpg"
alt = "What the image shows"
medium = "Oil on linen"
dimensions = "40 × 50 cm"

# Optional extra shots (detail, in-studio), shown under the main image:
[[extra.images]]
file = "studio.jpg"
alt = "The piece on an easel"
+++
```

## Image metadata

Strip metadata from phone photos before committing; they carry GPS. Keep the color profile, because most Pixel shots are Display P3:

```sh
nix-shell --run 'exiftool -overwrite_original -all= -tagsfromfile @ -icc_profile content/works/<slug>/*.jpg'
```

## Before publishing

`grep -rl 'placeholder = true' content/` lists every page still showing the placeholder banner.

## Deploy

Push to `main`. One-time setup: Settings → Pages → Source = GitHub Actions; custom domain `art.ririryn.com` (DNS: `CNAME art → rctcwyvrn.github.io`).
