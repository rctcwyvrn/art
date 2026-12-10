# grid.html

## Function
Thumbnail grid of works, shared by the home page and the works index.

## Interface
- Expects `grid_pages` (array of work pages) in scope before the `include` tag.
- Each page needs `extra.image` (filename colocated beside its `index.md`); optional `extra.alt`, `date`.

## Implementation
- Thumbnails via `resize_image(op="fit_width", width=config.extra.thumb_width)`; width/height attrs are emitted so layout doesn't shift while lazy images load.
- Include + pre-set variable instead of a macro: macros can't see `config` without passing it in.

## Assertions
- Never crops: `fit_width` only, and the CSS uses columns not fixed-aspect cells.
- Every `<img>` has `alt`, `width`, `height`.
