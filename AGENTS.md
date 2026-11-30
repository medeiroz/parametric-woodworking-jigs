# Repository rules

## Photos of printed parts

Always run `tools/clean_photos.sh` before a photo is committed or published, on GitHub,
MakerWorld or anywhere else. Phone photos carry GPS data and this repository is public.

1. Copy the originals into `<project>/photos/raw/` (ignored by git).
2. Run `<project>/tools/clean_photos.sh`. Use `MAX=2048` for larger MakerWorld uploads.
3. Use only the copies it writes into `<project>/photos/`.

Never put a photo into `photos/` by hand, and never publish a file from `photos/raw/`.
