#!/usr/bin/env bash
set -euo pipefail

mkdir site
cp "resume-pdfs/$PRIMARY_PDF" site/

template=$(<.github/pages/index.html)
printf '%s\n' "${template//__PRIMARY_PDF__/"$PRIMARY_PDF"}" > site/index.html
