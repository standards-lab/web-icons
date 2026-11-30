#!/usr/bin/env bash
# The check's browse type-check: tsc over browse/tsconfig.json, the browse page's modules under
# the DOM's lib, never emitting.
set -euo pipefail
cd "$(dirname "$0")/../.."
scripts/preflight.sh
tsc -p browse
