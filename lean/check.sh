#!/usr/bin/env bash
# check.sh — compile every Lean file and fail on any error, 'sorry', 'axiom' or 'admit'.
set -u
cd "$(dirname "$0")"
LEAN="${LEAN:-/home/box/.elan/bin/lean}"
fail=0
"$LEAN" --version
for f in Analytik Dialektik Methodenlehre; do
  if "$LEAN" -o "$f.olean" "$f.lean"; then echo "OK   $f.lean"; else echo "FAIL $f.lean"; fail=1; fi
done
if LEAN_PATH=. "$LEAN" KpV.lean; then echo "OK   KpV.lean"; else echo "FAIL KpV.lean"; fail=1; fi
if grep -nE '\b(sorry|axiom|admit|native_decide|implemented_by|extern)\b' *.lean; then
  echo "FAIL forbidden token found"; fail=1
else
  echo "OK   no sorry / axiom / admit / native_decide in any .lean file"
fi
rm -f ./*.olean ./*.ilean
exit $fail
