#!/usr/bin/env bash
# Render the fixtures and check that `enabled: false` leaves the page untouched.
set -euo pipefail

cd "$(dirname "$0")"
rsync -a --delete ../_extensions/ _extensions/
QUARTO_SCHEMA_STRICT=1 quarto render . >/dev/null

count() {
  grep -c '<h2[^>]*>Repeated Title</h2>' "$1" || true
}

fail=0
enabled=$(count _enabled-fixture.html)
disabled=$(count _disabled-fixture.html)
if [ "${enabled}" -ne 2 ]; then
  echo "FAIL: the enabled page has ${enabled} headings, expected 2." >&2
  fail=1
fi
if [ "${disabled}" -ne 1 ]; then
  echo "FAIL: the disabled page has ${disabled} headings, expected 1." >&2
  fail=1
fi
if [ "${fail}" -eq 0 ]; then
  echo "OK: the enabled switch works."
fi
exit "${fail}"
