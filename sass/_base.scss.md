# _base.scss

## Function
Element-level defaults: box sizing, body type, links, images.

## Interface
- Styles `body`, `a`, `img`.

## Implementation
- Links are `--link` pink with a faint pink underline that goes solid on hover. Nav links and grid captions set their own colour in `_layout.scss` and `_grid.scss`, so they stay muted.
- `img { height: auto }` lets the width/height attrs from templates reserve space without distorting.

## Assertions
- No class selectors here.
