Zola 0.23 writes its `resize_image` cache to `static/processed_images/`, inside the source tree, so it must be gitignored.

- Found 2026-12-10: the first commit tracked 20 MB of generated thumbnails, including stale ones from deleted works, because `.gitignore` only listed `public/`.
- Fixed by ignoring `static/processed_images/` and `git rm --cached`; the files are still in history from `121b5b4` until/unless history is rewritten before the first push.
- When starting any zola site: ignore both `public/` and `static/processed_images/` from the first commit.
