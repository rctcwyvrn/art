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

## 18:10 Import art from Immich share
**User:** Add from https://photos.wintergarden.systems/s/lilysart
**Asked:**
- "Fetching the album hits clover's immich-public-proxy (via nixos1 nginx). What I'd run, from this machine only: (1) `curl -sL https://photos.wintergarden.systems/s/lilysart` once to read the album page and list the asset IDs; (2) one `curl` per photo for its original, via the proxy's `/share/photo/<key>/<id>/original` path, or its single album-zip download if it offers one. That's read-only on the public share link: no ssh, nothing run on clover. OK to run that, or would you rather download it yourself?" Options: Yes, run those curls / I'll download it myself. → **Yes, run those curls**
- "There are 6 placeholder works in `content/works/placeholder-1..6/`. What happens to them when the real art comes in?" Options: Delete all 6 (Recommended) / Keep them for now. → **Delete all 6 (Recommended)**
- "Each piece's page shows title, year, medium and size. Immich gives me the filename, the EXIF/upload date, and any description you typed in Immich. Nothing else. Where should each piece's metadata come from?" Options: Immich data + flag as TODO / 'Untitled' + date only / I'll give a list. → **'Untitled' + date only**
- "I left Git LFS out, so the image files live in git. Phone and camera originals are often 4–15 MB each, and every version stays in history forever. Should I shrink them before committing?" Options: Downscale to 2400px (Recommended) / Commit originals as-is / Originals via Git LFS. → **Commit originals as-is**

**Did:**
- Downloaded 12 originals (1 page GET + 12 GETs to the share link); replaced placeholders with `content/works/untitled-01..12` (date-sorted, descriptive alt text, `extra.immich_id`).
- Found GPS in 9/12 EXIF + 2 embedded motion-photo videos; stripped GPS/XMP/trailers in the working tree (pixels untouched), left uncommitted pending user decision. #10/#11 are the same painting (easel shot + close-up).

## 18:30 Metadata + duplicate decisions
**Asked:**
- "9 of the 12 phone JPEGs had exact GPS in their EXIF: 8 at one spot in midtown Manhattan (~40°45'59"N 73°58'50"W, which looks like the studio) and the water lilies (`untitled-12`) at ~40°40'06"N 73°57'35"W in Brooklyn, which might be home. #01 and #09 are also Pixel motion photos with 1.8 MB and 2.5 MB of video (possibly with audio) stuck on the end of the JPEG. You chose 'originals as-is' for size. The working tree currently has the stripped copies: same pixels and resolution, but GPS, XMP and the video trailers removed. Which version should be committed?" Options: Commit stripped (Recommended) / Strip everything / Commit true originals. → **Strip everything**
- "`untitled-10` (studio shot on the easel) and `untitled-11` (close-up) are the same painting, the three blue-headed figures from 2026-12-09. Right now they're two separate grid entries. The template only supports one image per work." Options: Keep only the close-up / Keep both as separate entries / One work, two images. → **One work, two images**

**Did:**
- `exiftool -all=` on all images, then restored ICC profiles from originals (10/12 are Display P3; my "usually sRGB" premise was wrong). Merged the duplicate into `untitled-10` (close-up main + `studio.jpg`); renumbered to 11 works.
- Added optional `[[extra.images]]` to `templates/piece.html` + `.piece-images` in `sass/_piece.scss`; exiftool added to `shell.nix`; README, sidecars, and lesson updated. Committed, not pushed.

## 18:50 Statement on home page
**User:** Add a section on the homepage for an artist statement of intent
**Asked:**
- "A statement page already exists: `content/statement.md` → `/statement/`, linked in the nav, still placeholder text (three sections: What I make / Why / What's next). The home page (`templates/index.html`) currently shows only the one-line intro from `content/_index.md` followed by the grid. How should the home-page statement relate to that page?" Options: Excerpt + link (Recommended) / Full text on home / Move it to home only / Separate short version. → **Full text on home**
- "Where on the home page should the statement sit relative to the grid of works?" Options: Below the grid / Above the grid / Beside the grid (wide screens). → **Below the grid**

**Did:**
- `templates/index.html` renders all of `statement.md` via `get_page` below the grid in `section#statement`, with its own placeholder notice; `.home-statement` styles in `sass/_prose.scss`; sidecars updated. Committed, not pushed.

## 19:05 Home blurb (interrupted)
**User:** Add a short blurb section before the images
**Asked:** "The home page already has a slot before the images: … Is that the blurb you mean, or something separate?" (Make the intro the blurb (Recommended) / Add a separate blurb / Blurb with a heading) + "What should the blurb say? …" (Leave a placeholder / Draft from the work / I'll paste it) → both **[No preference]**, then user interrupted.
**Did:** nothing; user later filled `_index.md` themselves in commit 7509711.

## 21:10 Link preview image
**User:** change the default preview image for links pasted into chat windows to preview the misgendering (2026) piece
**Did:**
- New `templates/partials/social_meta.html` (OG + Twitter tags); default image `config.extra.og_image` = `works/misgendering/image.jpg`, works preview their own image; fit into 1200px square, no crop.
- Found my bug: `static/processed_images/` (zola resize cache, 20 MB) was committed since 121b5b4; now gitignored + untracked. Lesson added. Committed, not pushed.

## 21:20 Already pushed
**User:** ive already pushed
**Did:**
- origin/main is at 7509711 (cache already in public history); 93231f5 is 1 commit ahead, unpushed. Dropped the history-rewrite offer; updated the image-cache lesson.
