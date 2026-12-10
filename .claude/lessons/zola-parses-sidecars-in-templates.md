Zola loads every file under `templates/` as a Tera template, including `.md` sidecars, so Tera delimiters in a template's sidecar break the build.

- Found 2026-12-10 with zola 0.23.6: `templates/partials/grid.html.md` mentioning a Tera include tag failed with `Found '%}' but expected string`.
- The `.md` files don't reach `public/`; they're only parsed.
- Fix: describe tags in words in `templates/**/*.md` (no brace-percent / double-brace / brace-hash). `sass/*.md` is unaffected — zola only compiles `.scss`/`.sass` there.
