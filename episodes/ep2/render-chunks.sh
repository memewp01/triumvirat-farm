#!/bin/bash
# Chunked FAST render of ep2 Short2 — one mp4 per shot, resumable.
# Skips chunks that already exist with the expected duration.
cd ~/workspace/animated-shorts || exit 1
export TMPDIR=~/workspace/.hf-tmp
mkdir -p episodes/ep2/chunks episodes/ep2/out
LOG=episodes/ep2/chunks/chunks.log
RANGES="0-213 214-370 371-488 489-554 555-659 660-777 778-916 917-1069 1070-1242 1243-1344 1345-1485 1486-1564 1565-1704 1705-1901 1902-2149 2150-2286 2287-2477"
i=0
for r in $RANGES; do
  i=$((i+1))
  a=${r%-*}; b=${r#*-}
  frames=$((b-a+1))
  exp=$(python3 -c "print($frames/30)")
  out=$(printf "episodes/ep2/chunks/s%02d.mp4" $i)
  if [ -f "$out" ]; then
    dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$out" 2>/dev/null)
    ok=$(python3 -c "print(1 if abs(float('${dur:-0}')-$exp)<0.25 else 0)" 2>/dev/null)
    if [ "$ok" = "1" ]; then echo "$(date +%H:%M:%S) SKIP s$i ($r) already done" >> $LOG; continue; fi
  fi
  echo "$(date +%H:%M:%S) START s$i frames $r ($frames)" >> $LOG
  npx remotion render src/index.ts Short2 "$out" --codec=h264 --crf=18 --frames=$r --scale=0.6666666666666666 --muted >> $LOG 2>&1
  echo "$(date +%H:%M:%S) DONE s$i" >> $LOG
done
echo "ALL_DONE $(date +%H:%M:%S)" >> $LOG
