#!/usr/bin/env bash
# Publish what is on main after an automatic upstream update: push the next tag. The Release
# workflow publishes it (and points the README at it) only after every platform has built.
set -euo pipefail
LINKED="$(grep -oE 'releases/download/v[^/]+' README.md | head -1 | sed 's|.*/||')"
PREFIX="${LINKED%.*}."
# The highest tag of this series, published or not: a failed build keeps its number.
OLD="$(git ls-remote --tags --refs origin "refs/tags/${PREFIX}*" | sed 's|.*refs/tags/||' | sort -V | tail -1)"
NEW="${PREFIX}$(( ${OLD##*.} + 1 ))"
git push origin HEAD:main
git tag "$NEW"
git push origin "$NEW"   # the tag starts the Release workflow
