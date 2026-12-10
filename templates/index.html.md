# index.html

## Function
Home page: intro text from `content/_index.md`, every work in the grid, then the full statement of intent.

## Interface
- Renders `section.content` as the intro.
- Pulls works from `get_section(path="works/_index.md")`.
- Renders all of `content/statement.md` (via `get_page`) below the grid in `section#statement`, with its own placeholder notice while that page has `extra.placeholder = true`.

## Implementation
- Art-first: the home page *is* the portfolio; `/works/` exists as a stable link target.
- The section is fetched into `works` first because Tera can't take `.pages` off a function call directly.

- Statement sits below the grid so the art comes first. The text has one source, `statement.md`, which also renders standalone at `/statement/`.
- The statement gets its own placeholder notice because the page-level banner only reads the home section's own flag.

## Assertions
- Shows all works, in the works section's sort order.
- Statement text is never duplicated into `_index.md`; home and `/statement/` render the same file.
