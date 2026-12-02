#!/usr/bin/env bash
# Push <unit>/api-specs/ (api-design.md, api-tasks.md) to the engineering repo.
# Usage: scripts/push-api-specs.sh [unit-path]   (default: AXW/C001/U001)
exec "$(dirname "$0")/push-specs.sh" api "$@"
