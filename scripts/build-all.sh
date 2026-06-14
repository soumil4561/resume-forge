#!/usr/bin/env bash
set -e

ROOT=$(pwd)

for dir in formats/*; do
  if [ -d "$dir" ]; then
    echo "🔨 Building format: $dir"

    mkdir -p "$dir/output"

    (
      cd "$dir"
      TEXINPUTS=.: latexmk -xelatex \
        -interaction=nonstopmode \
        -file-line-error \
        -outdir=output \
        resume.tex
    )

    echo "✅ Done: $dir"
    echo ""
  fi
done