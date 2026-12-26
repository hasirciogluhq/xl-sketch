#!/usr/bin/env bash
# What CI runs: the inline tests at -O0 and -O2.
set -u
cd "$(dirname "$0")/.."
fail=0
for opt in -O0 -O2; do
  echo "== xl test $opt"
  xl test "$opt" || fail=1
done
exit $fail
