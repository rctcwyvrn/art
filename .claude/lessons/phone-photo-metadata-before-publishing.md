Pixel photos carry GPS, an embedded motion-photo video, and a Display P3 color profile, so strip metadata before publishing but copy the ICC profile back.

- Found 2026-12-10 importing the Immich album: 9/12 JPEGs had exact GPS; 2 had 1.8–2.5 MB MP4 trailers (`MotionPhoto=1`); 10/12 were tagged Display P3.
- `exiftool -all=` alone drops the ICC profile, and P3 pixels read as sRGB look washed out. Use `exiftool -all= -tagsfromfile @ -icc_profile <files>`: GPS and video gone, colors intact.
- I first assumed phone shots were sRGB, which was wrong for Pixels; check `-ProfileDescription` before calling a profile safe to drop.
- Zola's `resize_image` keeps the ICC profile in thumbnails (0.23.6), so the source profile is what matters.
- Immich share pages (immich-public-proxy 3.4) list every asset in a `<script id="ipp-init">` JSON blob with `downloadUrl` → `/share/photo/<key>/<id>/original`.
