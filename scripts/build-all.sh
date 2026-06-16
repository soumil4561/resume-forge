#!/usr/bin/env bash
set -e

ROOT=$(pwd)

for dir in formats/*; do
  if [ -d "$dir" ]; then
    format_name=$(basename "$dir")

    echo "🔨 Building format: $format_name"

    mkdir -p "$dir/output"

    (
      cd "$dir"

      tex_file="resume.tex"
      base_name=$(basename "$tex_file" .tex)

      TEXINPUTS=.: latexmk -xelatex \
        -interaction=nonstopmode \
        -file-line-error \
        -outdir=output \
        "$tex_file"

      # Rename output PDF
      mv "output/${base_name}.pdf" "output/${format_name}-${base_name}.pdf"
    )

    echo "✅ Done: $format_name"
    echo ""
  fi
done