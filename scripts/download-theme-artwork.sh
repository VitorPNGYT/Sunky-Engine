#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="$ROOT_DIR/assets/shared/images/sunkyThemes"
TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT

mkdir -p "$OUTPUT_DIR"

if ! command -v convert >/dev/null 2>&1; then
  echo "ImageMagick is required. Install it with: sudo apt-get install imagemagick" >&2
  exit 1
fi

download_theme() {
  local id="$1"
  local url="$2"
  local extension="$3"
  local source="$TEMP_DIR/$id.$extension"
  local destination="$OUTPUT_DIR/$id.png"

  echo "Downloading theme artwork: $id"
  curl --fail --location --retry 4 --retry-delay 2 --retry-all-errors \
    --user-agent "Sunky-Engine-theme-artwork/0.2 (https://github.com/VitorPNGYT/Sunky-Engine)" \
    "$url" --output "$source"

  test -s "$source"
  convert "$source" -auto-orient -thumbnail '1200x360^' -gravity center \
    -extent 1200x360 -strip -define png:compression-level=9 "$destination"
  test -s "$destination"
}

download_theme "sunky" "https://upload.wikimedia.org/wikipedia/commons/4/4a/Bowl_of_cereal_and_milk.jpg" "jpg"
download_theme "troll" "https://upload.wikimedia.org/wikipedia/commons/6/63/TrollFace_2.0.jpg" "jpg"
download_theme "shrek" "https://upload.wikimedia.org/wikipedia/commons/0/06/Green_high_swamp_grass_in_water_landscape.jpg" "jpg"
download_theme "specialist" "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1a/A_large_crowd_enjoys_a_music_concert_illuminated_by_colorful_lights_and_a_stunning_stage_display.jpg/960px-A_large_crowd_enjoys_a_music_concert_illuminated_by_colorful_lights_and_a_stunning_stage_display.jpg" "jpg"
download_theme "skeleton" "https://upload.wikimedia.org/wikipedia/commons/2/2e/Skeleton_illustration.png" "png"
download_theme "jarvis" "https://upload.wikimedia.org/wikipedia/commons/6/68/Computer_motherboard.jpg" "jpg"
download_theme "clip" "https://thumb.wikimedia.org/wikipedia/commons/thumb/8/82/Movie_clapperboard.svg/960px-Movie_clapperboard.svg.png" "png"
download_theme "alan" "https://upload.wikimedia.org/wikipedia/commons/9/9c/Water_Splashing.jpg" "jpg"

echo "Theme artwork saved to $OUTPUT_DIR"
