# page.html

## Function
Generic prose page — the statement and the resume.

## Interface
- Default template for top-level `content/*.md`.
- Optional `extra.class` is added to the `<article>` (resume uses `resume`).

## Implementation
- One template for both pages; the resume's differences are CSS only, keyed on `extra.class`.

## Assertions
- Title rendered as the page's only `<h1>`; content headings start at `##`.
