# style.scss

## Function
Stylesheet entry point; zola compiles it to `/style.css`.

## Interface
- Output: `/style.css`, loaded by `templates/base.html`.

## Implementation
- Only `@use`s partials, in cascade order; no rules of its own.

## Assertions
- `_tokens` is used first so every later partial can read the custom properties.
