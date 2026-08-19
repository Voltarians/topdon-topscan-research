#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
photo_dir="$root_dir/photos"
out_dir="$photo_dir/annotated"
mkdir -p "$out_dir"

annotate() {
  local source="$1"
  local output="$2"
  shift 2
  local args=()
  while (( "$#" )); do
    local label="$1" x="$2" y="$3"
    shift 3
    args+=(
      -fill '#ffd400' -stroke '#111111' -strokewidth 4
      -draw "circle $x,$y $((x + 34)),$y"
      -fill '#111111' -stroke none -font DejaVu-Sans-Bold -pointsize 25
      -gravity NorthWest -annotate "+$((x - 18))+$((y - 17))" "$label"
    )
  done
  convert "$source" "${args[@]}" -quality 94 "$output"
}

annotate "$photo_dir/obd-mainboard-mcu-side.jpg" \
  "$out_dir/obd-mainboard-mcu-side-annotated.jpg" \
  M1 500 325 U1 210 570 IO1 505 1055 PS1 950 915 P1 545 1400

annotate "$photo_dir/obd-mainboard-interface-side.jpg" \
  "$out_dir/obd-mainboard-interface-side-annotated.jpg" \
  D1 155 625 U2 515 690 U3 470 285 U4 200 470 U5 875 785 \
  IO2 545 1055 J1 1000 510 P1 545 1400

annotate "$photo_dir/typec-board-component-side.jpg" \
  "$out_dir/typec-board-component-side-annotated.jpg" \
  A1 115 470 R1 500 470 BZ1 875 875 U6 875 285 PS2 700 430 J2 575 40

annotate "$photo_dir/typec-board-back.jpg" \
  "$out_dir/typec-board-back-annotated.jpg" \
  J2 575 85 J1 195 420 ID1 550 1170

echo "Annotated board photographs written to $out_dir"
