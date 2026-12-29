#!/usr/bin/env bash
# Checks firebase-json.jq: what is in allowed/ has to pass, and what is in denied/ must not. For the files in service/ the
# site has the Cloud Run service "users", and for the others it has none.
cd "$(dirname "$0")" || exit 1
fail=0
passes() { jq -e --arg site s --arg service "$2" -f ../firebase-json.jq "$1" > /dev/null; }
check() {
  for f in "$1"/allowed/*.json; do passes "$f" "$2" || { echo "::error::should pass: $f"; fail=1; }; done
  for f in "$1"/denied/*.json; do passes "$f" "$2" && { echo "::error::should fail: $f"; fail=1; }; done
}
check . ''
check service users
exit $fail
