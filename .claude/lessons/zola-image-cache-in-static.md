Zola 0.23 writes its `resize_image` cache to `static/processed_images/`, inside the source tree, so it must be gitignored.

- Found 2026-12-10: the first commit tracked 20 MB of generated thumbnails, including stale ones from deleted works, because `.gitignore` only listed `public/`.
- Fixed by ignoring `static/processed_images/` and `git rm --cached` (93231f5). The 20 MB stays in history: it was already pushed to origin, and rewriting public history was judged not worth a force-push.
- When starting any zola site: ignore both `public/` and `static/processed_images/` from the first commit.
