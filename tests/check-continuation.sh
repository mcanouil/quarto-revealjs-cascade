#!/usr/bin/env bash
# Render the numbered fixture and check that a slide after `---` shows the
# number of the section it continues, without adding a section or an entry
# to the table of contents.
set -euo pipefail

cd "$(dirname "$0")"
rsync -a --delete ../_extensions/ _extensions/
QUARTO_SCHEMA_STRICT=1 quarto render . >/dev/null

page=_continuation-fixture.html
fail=0

check() {
  local label=$1 expected=$2 actual=$3
  if [ "${actual}" != "${expected}" ]; then
    echo "FAIL: ${label}: expected ${expected}, got ${actual}." >&2
    fail=1
  fi
}

numbers=$(grep -o '<h2><span class="header-section-number">[0-9.]*</span> Repeated Title</h2>' "${page}" |
  sed 's/.*">\([0-9.]*\)<.*/\1/' | tr '\n' ' ')
check "numbers of the repeated headings" "2 2 2 2 " "${numbers}"

last=$(grep -o '<h2><span class="header-section-number">[0-9.]*</span> Last</h2>' "${page}" |
  sed 's/.*">\([0-9.]*\)<.*/\1/')
check "number of the section after the repeats" "3" "${last}"

toc=$(grep -c 'id="/toc-repeated-title"' "${page}" || true)
check "table of contents entries for the repeated heading" "1" "${toc}"

if [ "${fail}" -eq 0 ]; then
  echo "OK: continuation slides keep the section number."
fi
exit "${fail}"
