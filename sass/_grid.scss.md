# _grid.scss

## Function
Works grid layout.

## Interface
- Classes: `.grid .grid-item .grid-caption` (markup in `templates/partials/grid.html`).

## Implementation
- CSS multi-column (`columns: 18rem`) gives a masonry look that keeps each image's aspect ratio, with no JS. Cost: items flow down columns, so reading order is column-major.

## Assertions
- Images are never cropped (no `object-fit`, no fixed aspect).
