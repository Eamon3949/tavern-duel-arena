#!/usr/bin/env bash
set -uo pipefail
SHOTS="/mnt/d/Documents/Default Project/tavern-duels/video/shots"
OUT="/mnt/d/Documents/Default Project/tavern-duels/video"
TMP=/tmp/duelvideo
mkdir -p "$TMP"

segs=()
for f in 01-title 02-arena 03-duel 04-terminal 05-stats 06-leaderboard 07-end; do
  ffmpeg -y -loglevel error -loop 1 -i "$SHOTS/$f.jpeg" \
    -vf "scale=1408:-2:force_original_aspect_ratio=increase,crop=1280:720,zoompan=z='min(1+0.0009*on,1.10)':x='iw/2-(iw/zoom)/2':y='ih/2-(ih/zoom)/2':d=180:s=1280x720:fps=30,format=yuv420p,fade=t=in:st=0:d=0.5,fade=t=out:st=5.5:d=0.5" \
    -t 6 -r 30 "$TMP/$f.mp4" || exit 1
  segs+=("$TMP/$f.mp4")
done

printf "file '%s'\n" "${segs[@]}" > "$TMP/list.txt"
ffmpeg -y -loglevel error -f concat -safe 0 -i "$TMP/list.txt" -c copy "$OUT/tavern-duel-arena-demo.mp4" || exit 1
ls -la "$OUT/tavern-duel-arena-demo.mp4"
ffprobe -v error -show_entries format=duration,size -of default=noprint_wrappers=1 "$OUT/tavern-duel-arena-demo.mp4"