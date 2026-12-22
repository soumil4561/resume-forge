#!/usr/bin/env bash
set -euo pipefail

FIRST_NAME="Soumil"
LAST_NAME="Singh"
PRIMARY_FORMAT="single-col" # Leave empty to use the first format alphabetically.

formats=()
primary_found=false
for dir in formats/*; do
  [[ -d "$dir" ]] || continue
  format_name=${dir##*/}
  formats+=("$format_name")
  if [[ -z "$PRIMARY_FORMAT" ]]; then
    PRIMARY_FORMAT=$format_name
  fi
  if [[ "$format_name" == "$PRIMARY_FORMAT" && -f "$dir/resume.tex" ]]; then
    primary_found=true
  fi
done

if [[ "$primary_found" == false ]]; then
  echo "Missing primary format. Check PRIMARY_FORMAT and formats/$PRIMARY_FORMAT/resume.tex." >&2
  exit 1
fi

base_name="${FIRST_NAME}_${LAST_NAME}_Resume"

if [[ "${1:-}" == "--print-primary" ]]; then
  printf '{\n  "primaryFormat": "%s",\n  "sourcePath": "%s"\n}\n' \
    "$PRIMARY_FORMAT" \
    "formats/$PRIMARY_FORMAT/resume.tex"
  exit 0
fi

for format_name in "${formats[@]}"; do
  pdf_name="$base_name"
  previous_name="$base_name-$format_name"
  if [[ "$format_name" != "$PRIMARY_FORMAT" ]]; then
    pdf_name="$base_name-$format_name"
    previous_name="$base_name"
  fi

  echo "Building $format_name as $pdf_name.pdf"
  (
    cd "formats/$format_name"
    mkdir -p output
    TEXINPUTS=.: latexmk -xelatex \
      -interaction=nonstopmode \
      -file-line-error \
      -outdir=output \
      resume.tex

    mv output/resume.pdf "output/$pdf_name.pdf"
    # Remove the old filename if this format changed roles.
    rm -f "output/$previous_name.pdf"
  )
done

if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
  printf 'primary_format=%s\nprimary_pdf=%s.pdf\n' "$PRIMARY_FORMAT" "$base_name" >> "$GITHUB_OUTPUT"
fi
