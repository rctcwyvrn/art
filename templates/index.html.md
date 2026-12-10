# index.html

## Function
Home page: intro text from `content/_index.md`, then every work in the grid.

## Interface
- Renders `section.content` as the intro.
- Pulls works from `get_section(path="works/_index.md")`.

## Implementation
- Art-first: the home page *is* the portfolio; `/works/` exists as a stable link target.
- The section is fetched into `works` first because Tera can't take `.pages` off a function call directly.

## Assertions
- Shows all works, in the works section's sort order.
