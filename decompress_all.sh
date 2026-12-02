#!/usr/bin/env bash
# Restores the original (uncompressed) files from all *.xz files in this repository.
# The .xz files are kept. Afterwards, checks the restored files against SHA256SUMS.
set -euo pipefail
cd "$(dirname "$0")"
find . -name '*.xz' -not -path './.git/*' -print0 | xargs -0 -n1 xz -dkf
sha256sum -c SHA256SUMS
