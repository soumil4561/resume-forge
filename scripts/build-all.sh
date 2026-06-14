#!/usr/bin/env bash
set -e

for dir in formats/*; do
  if [ -d "$dir" ]; then
    echo "🔨 Building format: $dir"

    mkdir -p "$dir/output"

    latexmk -xelatex \
      -interaction=nonstopmode \
      -file-line-error \
      -outdir="$dir/output" \
      "$dir/resume.tex"

    echo "✅ Done: $dir"
    echo ""
  fi
done