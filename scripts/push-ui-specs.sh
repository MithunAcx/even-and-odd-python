#!/usr/bin/env bash
# Push <unit>/ui-specs/ (ui-design.md, ui-tasks.md) to the engineering repo.
# Usage: scripts/push-ui-specs.sh [unit-path]   (default: AXW/C001/U001)
exec "$(dirname "$0")/push-specs.sh" ui "$@"
