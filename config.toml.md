# config.toml

## Function
Site-wide zola config: URL, title, build switches, and image sizes the templates read.

## Interface
- `base_url` = `https://art.ririryn.com` (must agree with `static/CNAME`).
- `title` → site name in header, footer, `<title>`.
- `description` → default `<meta name="description">` in `templates/base.html` and fallback link-preview description in `templates/partials/social_meta.html`.
- `default_language` → `<html lang>`.
- `extra.thumb_width` (grid thumbnails), `extra.full_width` (piece page image), in px.
- `extra.og_image` (path relative to `content/`, currently `works/misgendering/image.jpg`), `extra.og_image_alt`, `extra.og_width`: default link-preview image, read by `templates/partials/social_meta.html`.

## Implementation
- Feeds and search index off: a portfolio has no posts to subscribe to and nothing worth indexing client-side.
- Image widths live here, not in templates, so one edit retunes every resize.

## Assertions
- `extra.og_image` points at an existing file under `content/` (otherwise the build fails).
- `base_url` host == contents of `static/CNAME`.
- `compile_sass = true` (style.css comes from `sass/style.scss`).
