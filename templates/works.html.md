# works.html

## Function
Works section index (`/works/`): title, optional intro, the grid.

## Interface
- Set as `template` in `content/works/_index.md`.
- Uses `section.pages` → `partials/grid.html`.

## Implementation
- Thin on purpose; layout lives in the grid partial so home and `/works/` can't drift.

## Assertions
- Order comes from `sort_by = "date"` in the section front matter (newest first).
