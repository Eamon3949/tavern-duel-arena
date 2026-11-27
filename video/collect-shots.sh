#!/usr/bin/env bash
set -uo pipefail
CACHE="/mnt/c/Users/Administrator/.cache/opencode/browser-exports"
WORK="/mnt/d/Documents/Default Project/tavern-duels/video/shots"
mkdir -p "$WORK"

copy() { cp "$1" "$WORK/$2"; }

# captured screenshots (from browser exports)
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/e9ee1d92-77ab-4acb-afd7-831c22b57c3a/0/screenshot.jpeg" 01-title.jpeg
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/7cd51124-2f45-4217-87ee-5c5061e37da6/0/screenshot.jpeg" 02-arena.jpeg
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/a531d765-4d16-4709-a83c-38faa4ddd5fb/0/screenshot.jpeg" 03-duel.jpeg
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/848bab1e-80d9-4195-a1b2-a72bdffcc786/0/screenshot.jpeg" 04-terminal.jpeg
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/efc010a8-4e53-4de1-bfc4-7360cbcd4e92/0/screenshot.jpeg" 05-stats.jpeg
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/764711e7-61a5-4e63-9d0c-4c54a73b87af/0/screenshot.jpeg" 06-leaderboard.jpeg
copy "$CACHE/69bc565a6a9d96c039095fc9c3e17c693848f5e39cade0d5f5830d794d9e695a/96e60315-d3f6-4dcd-b9d9-06e3ab811d61/0/screenshot.jpeg" 07-end.jpeg

ls -la "$WORK"