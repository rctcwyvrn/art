# _tokens.scss

## Function
Colours, fonts, and spacing as CSS custom properties, light and dark.

## Interface
- `--bg --fg --muted --rule --accent --warn-bg --warn-fg --font-body --font-ui --gap --measure --page-max`.

## Implementation
- CSS custom properties, not Sass variables, so dark mode is a single media-query override.
- System font stacks only — no webfont requests.

## Assertions
- Every colour token is redefined under `prefers-color-scheme: dark`.
