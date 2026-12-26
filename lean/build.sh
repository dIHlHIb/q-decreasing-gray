#!/bin/sh
# Serial build from sources, including the axiom audit. No Lake or downloads.
set -eu
cd "$(dirname "$0")"
if grep -n -w -E 'sorry|sorryAx|admit|axiom|unsafe|native_decide|implemented_by|extern|ofReduceBool|ofReduceNat' ./*.lean; then
  echo 'forbidden word found' >&2
  exit 1
fi
while IFS= read -r module; do
  if [ "${MEASURE:-0}" = 1 ]; then
    python3 measure.py "$module" </dev/null
  else
    sh one.sh "$module" </dev/null
  fi
done < order
echo 'all files checked'
