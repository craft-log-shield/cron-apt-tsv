#!/usr/bin/env sh
set -eu
trap 'exit 0' PIPE
src="${1:?file path required}"
while IFS=' ' read -r pkg ver; do
  [ -n "$pkg" ] || continue
  printf '%s\t%s\n' "$pkg" "$ver"
done < "$src"