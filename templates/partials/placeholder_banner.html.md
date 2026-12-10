# placeholder_banner.html

## Function
Shows a warning strip on any page or section whose front matter sets `extra.placeholder = true`.

## Interface
- Reads `page.extra.placeholder` or `section.extra.placeholder`.
- Emits `<p class="placeholder-banner">` or nothing.

## Implementation
- Exists so placeholder content can't ship unnoticed: `grep -rl 'placeholder = true' content/` lists what's still unfinished.

## Assertions
- Renders nothing when the flag is absent or false.
- Safe when `page`/`section` are undefined.
