#!/usr/bin/env bash
# Sync the ep5 episode of ~/workspace/animated-shorts into this farm package.
# Copies project code + EVERY registered episode's data files (the bundler
# resolves all of Root.tsx), re-encodes binaries under public/ as *.b64,
# regenerates ci-assets.sha256 from the DECODED bytes, and rebuilds
# package-files.txt from a `find` listing. Never copies the project's own
# remotion.config.ts (the farm keeps its guarded config).
set -euo pipefail

SRC="${1:-$HOME/workspace/animated-shorts}"
PKG="$(cd "$(dirname "$0")/.." && pwd)"

echo "syncing $SRC -> $PKG (episode ep5, all episode data)"

# --- project code (all of src/, minus junk) ---
mkdir -p "$PKG/src"
rsync -a --delete --exclude '*.orig' "$SRC/src/" "$PKG/src/"

# --- episode data for EVERY episode registered in Root.tsx ---
for ep in ep1 ep1long ep2 ep4 ep5; do
  mkdir -p "$PKG/episodes/$ep"
  rsync -a --delete --exclude 'out/' --exclude 'chunks/' \
    --exclude '*.mp4' --exclude '*.mp3' --exclude '*.log' --exclude '*.png' \
    "$SRC/episodes/$ep/" "$PKG/episodes/$ep/"
done
cp "$SRC/package.json" "$SRC/package-lock.json" "$SRC/tsconfig.json" "$PKG/"

# --- public/: ep5 audio + fonts; binaries become *.b64 ---
mkdir -p "$PKG/public/ep5" "$PKG/public/fonts"
rsync -a --delete --exclude 'voice-orig.wav' "$SRC/public/ep5/" "$PKG/public/ep5/"
rsync -a --delete "$SRC/public/fonts/" "$PKG/public/fonts/"

is_binary() {
  case "$1" in
    *.mp3|*.wav|*.m4a|*.aac|*.ogg|*.ttf|*.otf|*.woff|*.woff2|*.glb|*.gltf|*.png|*.jpg|*.jpeg|*.webp|*.gif|*.mp4) return 0 ;;
    *) return 1 ;;
  esac
}

: > "$PKG/ci-assets.sha256"
while IFS= read -r f; do
  rel="${f#"$PKG"/}"
  if is_binary "$f"; then
    ( cd "$PKG" && sha256sum "$rel" ) >> "$PKG/ci-assets.sha256"
    base64 "$f" > "$f.b64"
    rm "$f"
    echo "encoded $rel -> $rel.b64"
  fi
done < <(find "$PKG/public" -type f ! -name '*.b64' | sort)

sort -o "$PKG/ci-assets.sha256" "$PKG/ci-assets.sha256"
echo "manifest: $(wc -l < "$PKG/ci-assets.sha256") assets"

( cd "$PKG" && find . -type f ! -path './node_modules/*' ! -path './out/*' | sort ) > "$PKG/package-files.txt"
echo "package-files.txt rebuilt: $(wc -l < "$PKG/package-files.txt") files"
echo "done."
