#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PANDOC_COMMAND="${PANDOC_COMMAND:-pandoc}"
PDF_ENGINE="${PDF_ENGINE:-xelatex}"

if [ $# -ne 1 ]; then
  echo "Usage: $0 <course-apuntes-folder>" >&2
  echo "Example: $0 programacion/apuntes" >&2
  exit 1
fi

target="$1"
[ -d "$ROOT_DIR/$target" ] && target="$ROOT_DIR/$target"

find "$target" -type f -name '*.md' \
  ! -name 'README.md' \
  -print0 | sort -z | while IFS= read -r -d '' md_file; do
  base_name="$(basename "$md_file")"
  # Skip auxiliary files that are not classes
  case "$base_name" in
    README.md|LICENSE.md)
      continue
      ;;
  esac

  dir_name="$(dirname "$md_file")"
  output_name="${base_name%.md}.pdf"
  rel_dir="${dir_name#$ROOT_DIR/}"

  echo "Generating ${rel_dir}/${output_name}"
  (
    cd "$dir_name"
    "$PANDOC_COMMAND" -t beamer --pdf-engine="$PDF_ENGINE" "$base_name" -o "$output_name"
  )
done
