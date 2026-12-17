#!/usr/bin/env bash
# Scan the repo for stale references to the old base path.
# Usage: ./check-links-for-bad-link.sh [root-dir]

set -u

ROOT="${1:-.}"
PATTERN='/zigsim/'
SELF="$(basename "$0")"
EXCLUDES=(--exclude-dir=node_modules --exclude-dir=.git --exclude="$SELF")

echo "Scanning: $ROOT"
echo "Pattern : $PATTERN"
echo "----------------------------------------"

matches=$(grep -rnI "${EXCLUDES[@]}" "$PATTERN" "$ROOT" 2>/dev/null)

if [ -z "$matches" ]; then
  echo "OK: no stale '$PATTERN' references found."
  exit 0
fi

echo "Found stale references:"
echo
echo "$matches"
echo
echo "----------------------------------------"
echo "Summary by file:"
echo "$matches" | cut -d: -f1 | sort | uniq -c | sort -rn
echo
echo "Total: $(echo "$matches" | wc -l) occurrence(s) in $(echo "$matches" | cut -d: -f1 | sort -u | wc -l) file(s)."
exit 1
