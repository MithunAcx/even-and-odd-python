#!/usr/bin/env bash
# Push one specs folder of a unit to the downstream engineering repo via git subtree.
#
# Usage: scripts/push-specs.sh <api|ui> [unit-path]
#   unit-path defaults to AXW/C001/U001
#
# Pushes <unit-path>/<kind>-specs/ to branch "<unit-id>/<kind>-specs" on the
# downstream remote, e.g. AXW/C001/U001/api-specs -> engg:AXW-C001-U001/api-specs.
# The folder's contents land at the root of that branch.
#
# Override defaults with env vars:
#   ENGG_REMOTE (default: engg)
#   ENGG_URL    (default: https://github.com/shinypriscilla-j/odd_or_even_engg.git)
set -euo pipefail

kind="${1:-}"
unit="${2:-AXW/C001/U001}"
remote="${ENGG_REMOTE:-engg}"
url="${ENGG_URL:-https://github.com/shinypriscilla-j/odd_or_even_engg.git}"

case "$kind" in
  api|ui) ;;
  *) echo "Usage: $0 <api|ui> [unit-path]" >&2; exit 1 ;;
esac

cd "$(git rev-parse --show-toplevel)"

unit="${unit%/}"
prefix="$unit/$kind-specs"
branch="${unit//\//-}/$kind-specs"

if [ ! -d "$prefix" ]; then
  echo "Error: $prefix does not exist." >&2
  exit 1
fi

# subtree only sees committed content; refuse to push with pending changes in the folder.
if [ -n "$(git status --porcelain -- "$prefix")" ]; then
  echo "Error: uncommitted changes in $prefix. Commit them first." >&2
  git status --short -- "$prefix" >&2
  exit 1
fi

if ! git remote get-url "$remote" >/dev/null 2>&1; then
  echo "Adding remote '$remote' -> $url"
  git remote add "$remote" "$url"
fi

echo "Pushing $prefix -> $remote:$branch"
git subtree push --prefix="$prefix" "$remote" "$branch"
