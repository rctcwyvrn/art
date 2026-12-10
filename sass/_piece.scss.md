# _piece.scss

## Function
Single work page layout.

## Interface
- Classes: `.piece .piece-images .piece-figure .piece-meta .piece-nav`.

## Implementation
- Image and metadata side by side from 60rem; stacked below.
- `.piece-images` stacks the main image and any extra images in the left column.
- Image capped at 85vh so a tall piece is visible whole.

## Assertions
- Image never upscaled past its resized width.
