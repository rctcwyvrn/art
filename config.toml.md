# config.toml

## Function
Site-wide zola config: URL, title, build switches, and image sizes the templates read.

## Interface
- `base_url` = `https://art.ririryn.com` (must agree with `static/CNAME`).
- `title` → site name in header, footer, `<title>`.
- `default_language` → `<html lang>`.
- `extra.thumb_width` (grid thumbnails), `extra.full_width` (piece page image), in px.

## Implementation
- Feeds and search index off: a portfolio has no posts to subscribe to and nothing worth indexing client-side.
- Image widths live here, not in templates, so one edit retunes every resize.

## Assertions
- `base_url` host == contents of `static/CNAME`.
- `compile_sass = true` (style.css comes from `sass/style.scss`).
