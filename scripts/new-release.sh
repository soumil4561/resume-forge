#!/usr/bin/env bash
set -euo pipefail

if (( $# == 0 )); then
  read -r -p "Release version (e.g. v1.0.1): " version
else
  version=$1
fi

if [[ ! $version =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?(\+[0-9A-Za-z.-]+)?$ ]] ||
   ! git check-ref-format "refs/tags/$version"; then
  echo "Enter a version like v1.0.1 or v1.0.1-alpha." >&2
  exit 1
fi

ref="refs/tags/$version"
# Allow retries after a failed push without moving an existing tag.
if git show-ref --verify --quiet "$ref"; then
  if [[ $(git rev-parse "$ref^{commit}") != "$(git rev-parse HEAD)" ]]; then
    echo "$version already points to another commit." >&2
    exit 1
  fi
else
  git tag "$version" HEAD
fi

git push origin "$ref"
