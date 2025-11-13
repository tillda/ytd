#!/usr/bin/env bash
#
# download_playlist.sh
# A script to download multiple YouTube playlists using yt-dlp,
# accepting either complete playlist URLs or just playlist IDs.

# Exit on any error
set -e

# Check for at least one argument
if [[ "$#" -eq 0 ]]; then
  echo "Usage: $0 <playlist_url_or_id> [playlist_url_or_id] ..."
  exit 1
fi

# Loop through each provided argument
for arg in "$@"; do
  # Determine if the argument is a full URL or just a playlist ID
  if [[ "$arg" =~ ^https?:// ]]; then
    PLAYLIST="$arg"
  else
    PLAYLIST="https://www.youtube.com/playlist?list=$arg"
  fi

  echo "Downloading playlist: $PLAYLIST"

  # Run yt-dlp to download each playlist
  yt-dlp \
    --cookies-from-browser chrome \
    -f "bestvideo[ext=mp4][vcodec^=hevc]+bestaudio[ext=m4a]/bestvideo[ext=mp4][vcodec^=avc]+bestaudio[ext=m4a]/best[ext=mp4]" \
    --merge-output-format mp4 \
    -o "%(channel)s - %(playlist)s/%(playlist_index)s %(title)s.%(ext)s" \
    "$PLAYLIST"
done
