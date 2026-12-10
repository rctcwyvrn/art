## 17:30 Zola portfolio site
**User:** create a zola website to be hosted on github pages, hosting a portfolio of art, a resume, and a statement of intent. get ready to push to origin
**Asked:**
- "`~/code` itself was `git init`ed today at 17:24 (no commits) with origin `https://github.com/rctcwyvrn/art.git`, while `~/code/art-portfolio/` is empty with no `.git` of its own. Committing from `~/code` as-is would sweep all 40 of your projects into the art repo. Where should the site live?" Options: Move .git into art-portfolio (Recommended) / Fresh repo in art-portfolio / Fresh repo, delete ~/code/.git. → **Move .git into art-portfolio (Recommended)**
- "Your user-site repo `rctcwyvrn.github.io` already serves `blog.ririryn.com` via CNAME. GitHub serves project repos under the user site's custom domain, so an `art` repo with no CNAME lands at `https://blog.ririryn.com/art/`. That decides `base_url` and whether a `static/CNAME` is added." Options: art.ririryn.com subdomain / blog.ririryn.com/art/ / Apex ririryn.com. → **art.ririryn.com subdomain**
- "What real content do you have for me right now? Nothing in ~/code or your home dir looks like art files, a resume, or a statement." Options: Placeholders for now / I'll give paths / Placeholders + resume PDF. → **Placeholders for now**
- "How should the site look? Your blog uses hand-written templates + sass (no theme in themes/)." Options: Hand-written, art-first / Match the blog's style / Third-party Zola theme. → **Hand-written, art-first**

**Did:**
- Moved `~/code/.git` → `~/code/art-portfolio/.git`; built hand-written zola site (templates, sass partials, 6 placeholder works, statement, resume), pinned `shell.nix`, nix-based Pages workflow, `static/CNAME` art.ririryn.com, sidecars + `.claude/sidecar.json`.
- Lessons: zola parses `.md` sidecars under `templates/` as Tera; project pages inherit the user site's custom domain.
- Committed on `main`, not pushed.
