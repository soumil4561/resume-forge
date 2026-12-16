#!/usr/bin/env bash
set -euo pipefail

# Check under each publisher's concurrency lock. A rerun can have an old checkout.
tags=$(git -c versionsort.suffix=- ls-remote --tags --refs --sort=-version:refname origin 'v*')
latest=$(awk -F 'refs/tags/' '$2 ~ /^v[0-9]+\.[0-9]+\.[0-9]+([-+][0-9A-Za-z.+-]+)?$/ {print $2; exit}' <<< "$tags")
if [[ -z "$latest" ]]; then
  echo "No release version found on origin" >&2
  exit 1
fi

if [[ "$VERSION" == "$latest" ]]; then
  echo 'current=true' >> "$GITHUB_OUTPUT"
else
  echo "Keeping $VERSION as a historical release. Latest tag is $latest."
  echo 'current=false' >> "$GITHUB_OUTPUT"
fi
