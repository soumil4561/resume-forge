#!/usr/bin/env bash
set -euo pipefail

./scripts/build-all.sh
mkdir resume-pdfs
cp formats/*/output/*.pdf resume-pdfs/
