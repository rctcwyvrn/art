# piece.html

## Function
One work's page: large image, title/year/medium/size, notes, prev/next.

## Interface
- Set as `page_template` for `content/works/`.
- Front matter: `extra.image` (required), `extra.alt`, `extra.images` (optional array of tables with `file` + `alt`: detail/context shots shown under the main image), `extra.medium`, `extra.dimensions`, `date`; body = notes.
- Each image links to the unresized original at `<permalink><image>`.

## Implementation
- Display image resized to `config.extra.full_width`; the original is still published for anyone who clicks through.
- With `sort_by = "date"`, `page.lower` is the *newer* neighbour, so it goes on the left to match the newest-first grid.

## Assertions
- The grid and the page's first image both use `extra.image`; `extra.images` only appear on the piece page.
- Prev/next order matches grid order.
- Missing optional metadata hides its row instead of printing blanks.
