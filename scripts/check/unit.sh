#!/usr/bin/env bash
# The check's unit step: the unit tier on the generator, its fixture sets, the plugin and its Vite
# fixtures, the release's manifest, and a pack of the build. It reads dist/, so the build runs
# first.
set -euo pipefail
cd "$(dirname "$0")/../.."
scripts/preflight.sh
node --test 'test/unit/*.test.ts'
