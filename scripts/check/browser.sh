#!/usr/bin/env bash
# The check's browser step: the browser tier on the browse page, over dist/, in the pinned
# chrome-headless-shell, and the screenshots command and the preview script once each, their
# captures under a scratch TMPDIR. It reads dist/, so the build runs first.
set -euo pipefail
cd "$(dirname "$0")/../.."
scripts/preflight.sh browser
BROWSER_EXECUTABLE=$(mise which chrome-headless-shell) node --test 'test/browser/*.test.ts'
