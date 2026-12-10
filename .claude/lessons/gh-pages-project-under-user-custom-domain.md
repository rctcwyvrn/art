A GitHub Pages project repo with no CNAME of its own is served under the user site's custom domain, not under `<user>.github.io`.

- `rctcwyvrn.github.io` has CNAME `blog.ririryn.com`, so a bare `art` repo would land at `https://blog.ririryn.com/art/`.
- This site sets `static/CNAME` = `art.ririryn.com` instead, which needs a DNS CNAME `art → rctcwyvrn.github.io` and the custom domain set in the repo's Pages settings.
- Keep `config.toml` `base_url` and `static/CNAME` in agreement.
