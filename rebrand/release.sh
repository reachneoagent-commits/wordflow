#!/usr/bin/env bash
# Publish what is on main after an automatic upstream update.
set -euo pipefail
OLD="$(gh release list --limit 1 --json tagName -q '.[0].tagName')"
NEW="${OLD%.*}.$(( ${OLD##*.} + 1 ))"
sed -i "/releases\/download/ s/${OLD#v}/${NEW#v}/g" README.md
git diff --quiet || git commit -qam "README: point downloads at $NEW"
git push origin HEAD:main
git tag "$NEW"
git push origin "$NEW"   # the tag starts the Release workflow
