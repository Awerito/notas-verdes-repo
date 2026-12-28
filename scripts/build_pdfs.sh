#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PANDOC_COMMAND="${PANDOC_COMMAND:-pandoc}"
PDF_ENGINE="${PDF_ENGINE:-xelatex}"
export ROOT_DIR PANDOC_COMMAND PDF_ENGINE

if [ $# -ne 1 ]; then
  echo "Usage: $0 <course-apuntes-folder>" >&2
  echo "Example: $0 programacion/apuntes" >&2
  exit 1
fi

target="$1"
[ -d "$ROOT_DIR/$target" ] && target="$ROOT_DIR/$target"

build_one() {
  md_file="$1"
  base_name="$(basename "$md_file")"
  dir_name="$(dirname "$md_file")"
  output_name="${base_name%.md}.pdf"
  rel_dir="${dir_name#$ROOT_DIR/}"
  course="${rel_dir%%/*}"

  echo "Generating ${rel_dir}/${output_name}"
  cd "$dir_name"
  "$PANDOC_COMMAND" -t beamer --pdf-engine="$PDF_ENGINE" -H "$ROOT_DIR/scripts/colores/$course.tex" "$base_name" -o "$output_name"
}
export -f build_one

# One pandoc per CPU core
find "$target" -type f -path '*/[0-9][0-9]-*/[0-9][0-9]-*.md' -print0 \
  | xargs -0 -P "$(nproc)" -n 1 bash -c 'build_one "$1"' _
