# deploy.yml

## Function
Builds the site with the repo's `shell.nix` on every push to `main` and deploys it to GitHub Pages.

## Interface
- Trigger: push to `main`, or manual `workflow_dispatch`.
- Output: Pages deployment in the `github-pages` environment.
- Requires repo Settings → Pages → Source = **GitHub Actions**.

## Implementation
- Builds through `nix-shell` rather than a zola-specific action so CI uses exactly the pinned zola (the blog repo's `shalzz/zola-deploy-action` pins its own zola instead).
- Uses the official upload/deploy-pages actions: no `gh-pages` branch, no token setup.
- `concurrency: pages` cancels superseded deploys.

## Assertions
- Build command is `nix-shell --run "zola build"` and publishes `public/`.
- Only `main` deploys.
- Permissions stay limited to `contents: read`, `pages: write`, `id-token: write`.
