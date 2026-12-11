Scrub a published file from history by swapping its blob with `git filter-repo --blob-callback`, then re-add `origin` and force-push, and remember GitHub still serves the old commits by SHA.

- `git filter-repo` comes from nix (`nix-shell -p git-filter-repo`). It refuses to run on a dirty tree, so stash first. It rewrites the stash too, so `stash pop` still works afterwards.
- To replace one file everywhere and keep its path: store the new version with `git hash-object -w`, then in `--blob-callback` match `blob.original_id == b"<old blob sha>"` and set `blob.data`.
- filter-repo **removes the `origin` remote** on purpose. Re-add it, then push with `--force-with-lease=main:<old remote sha>`.
- Afterwards, check that `git cat-file -e <old sha>` fails.
- A force-push does not purge the data from GitHub: the old commits stay reachable by SHA, and in Actions artifacts, until GitHub support garbage-collects them. Any local `public/` build output or backup bundle also still holds the old file.
- The resume PDF is built from LaTeX in `/mnt/h/Documents/work/resumes/2026` (`make resume-swe.pdf`). The site copy should be built from a scratch copy without the `\phone` line, leaving the job-application source unchanged.
