# social_meta.html

## Function
Link-preview tags (Open Graph + Twitter card) so a link pasted into a chat app or social site shows an image, title and description.

## Interface
- Included inside the head element by `templates/base.html`.
- Reads `config.extra.og_image`, `og_image_alt`, `og_width` (see `config.toml.md`).
- On a page with `extra.image` (every work), previews that work's own image and alt text instead.
- Emits `og:site_name og:type og:title og:description og:url og:image og:image:width og:image:height og:image:alt` and `twitter:card = summary_large_image`.

## Implementation
- Default image is the Misgendering (2026) piece, chosen by the user; work pages override it with their own image so a shared work link previews that work.
- Image is resized with `op="fit"` into an `og_width` square: the longest side is at most 1200px and the art is never cropped. Chat apps don't need the 1.91:1 social-card ratio, and cropping a painting is worse than letterboxing.
- `resize_image` URLs are absolute (they include `base_url`), which Open Graph requires.
- Title/URL fall back page, then section, then config, so the 404 page (no page or section) still renders.

## Assertions
- `og:image` is always an absolute URL.
- Every page emits exactly one `og:image`.
- Art is never cropped for previews.
