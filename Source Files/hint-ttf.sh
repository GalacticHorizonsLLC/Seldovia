#!/bin/sh
# Apply TrueType autohinting to generated Seldovia master fonts.
# Usage: ./hint-ttf.sh INPUT_TTF_DIR OUTPUT_TTF_DIR
set -eu

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 INPUT_TTF_DIR OUTPUT_TTF_DIR" >&2
  exit 2
fi
input_dir=$1
output_dir=$2
mkdir -p "$output_dir"

for style in Light Regular Bold; do
  ttfautohint --composites --windows-compatibility --no-info \
    "$input_dir/Seldovia-$style.ttf" \
    "$output_dir/Seldovia-$style.ttf"
done
