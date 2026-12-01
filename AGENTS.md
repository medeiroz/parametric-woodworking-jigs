# Repository rules

## Photos of printed parts

Always run `tools/clean_photos.sh` before a photo is committed or published, on GitHub,
MakerWorld or anywhere else. Phone photos carry GPS data and this repository is public.

1. Copy the originals into `<project>/photos/raw/` (ignored by git).
2. Run `<project>/tools/clean_photos.sh`. Its default (longest side 2048 px, quality 78) is the
   size that goes into git. For full-size MakerWorld uploads run it with `FULL=1`; those copies
   land in `<project>/photos/raw/full/` and are not committed.
3. Use only the copies it writes into `<project>/photos/`.

Never put a photo into `photos/` by hand, and never publish a file from `photos/raw/`.
