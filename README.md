# Triumvirat render farm — ep5 "Presiden Dibunuh Pas Wapres Udah Mundur"

GitHub Actions farm package for the animated-shorts episode **ep5**
("Gimana jadinya kalo presiden dibunuh pas wapres baru aja mengundurkan
diri", Ricks Clips family style): Remotion + three.js, **1080×1920, 30 fps,
3,896 frames** (129.84 s — the Andra VO, 113.24 s, plus 16.60 s of inserted
silence for the hard VO pauses at the 13 meme-SFX cues; `totalFrames5(30)`
in the project is the source of truth).

Pattern copied from the proven sawit-farm package (b64 assets + sha256
manifest, pinned Chrome for Testing 153 headless shell, swangle software
WebGL, ffmpeg installed in every job that calls it, ffprobe counts piped
through `tr -dc '0-9'`).

## Package layout

| Path | What it is |
|---|---|
| `.github/workflows/render.yml` | plan → 16 parallel chunk renders (muted) → assemble (frame-count proof, setpts re-stamp, mux `public/ep5/mix.wav` as AAC 192k, artifact `triumvirat-ep5-final`) |
| `scripts/decode-assets.sh` | CI: decode `public/**/*.b64`, verify `ci-assets.sha256` |
| `scripts/sync-from-project.sh` | Local: refresh the package from `~/workspace/animated-shorts` |
| `remotion.config.ts` | **Farm** config — guarded browser pin. Never overwrite with the project's config |
| `ci-assets.sha256` | sha256 of every decoded binary asset |
| `package-files.txt` | File list rebuilt by the sync script from a `find` listing |
| `src/`, `episodes/`, `public/` | Synced project files (binaries under `public/` ride as `*.b64`) |

## Sync

Run `bash scripts/sync-from-project.sh` from this package. It copies all of
`src/`, the data files of every episode registered in `src/Root.tsx`
(ep1, ep1long, ep2, ep4, ep5), `public/ep5/` (voice.wav = hard-paused VO,
mix.wav = final mix, sfx/) and `public/fonts/`.
