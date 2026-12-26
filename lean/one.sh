#!/bin/sh
# Compile the named modules in order. LEAN may name another command, with
# arguments, that runs Lean 4.19.0. OUT may name another output directory.
set -eu
cd "$(dirname "$0")"
dest=${OUT:-build}
mkdir -p "$dest"
export LEAN_PATH="$PWD/$dest"
for module do
  echo "$module"
  # The command is split at spaces on purpose.
  ${LEAN:-lean} "$module.lean" -j1 -o "$dest/$module.olean"
done
