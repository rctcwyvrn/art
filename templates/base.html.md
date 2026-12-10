# base.html

## Function
Page shell every template extends: head, header nav, placeholder banner, footer.

## Interface
- Blocks: `title`, `description`, `content`.
- Nav links to `@/works/_index.md`, `@/statement.md`, `@/resume.md` — removing any of those content files breaks the build.
- Includes `partials/placeholder_banner.html`, and `partials/social_meta.html` in the head (link-preview tags).
- Loads `/style.css` with cachebust.

## Implementation
- Nav uses `@/` internal links so a renamed page fails the build instead of 404ing.
- `lang` comes from `config.default_language` because the 404 context has no `lang`.
- No JS, no external fonts or CDNs.

## Assertions
- Exactly one stylesheet, served from the site itself.
- Works without `page` or `section` in context (404).
- Every file under `templates/`, sidecars included, is parsed by Tera at build time: no Tera delimiters (brace-percent, double-brace, brace-hash) may appear in any `templates/**/*.md`. See `.claude/lessons/zola-parses-sidecars-in-templates.md`.
