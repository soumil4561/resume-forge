#!/usr/bin/env bash
set -euo pipefail

root="${PAGES_URL%/}/"
pdf="${root}${PRIMARY_PDF}"
probe="?run=${GITHUB_RUN_ID}-${GITHUB_RUN_ATTEMPT}"
for attempt in {1..12}; do
  if curl -fsS --max-time 10 "${root}${probe}&check=$attempt" -o published.html &&
    grep -Fq "content=\"0; url=./$PRIMARY_PDF\"" published.html &&
    content_type=$(curl -fsS --max-time 10 -w '%{content_type}' -o published.pdf "${pdf}${probe}&check=$attempt") &&
    [[ "$content_type" == application/pdf ]] &&
    cmp -s "resume-pdfs/$PRIMARY_PDF" published.pdf; then
    sha256sum published.pdf
    exit 0
  fi
  sleep 5
done
echo 'The Pages redirect or PDF did not match the build artifact.' >&2
exit 1
