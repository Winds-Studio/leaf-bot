#!/usr/bin/env bash
set -euo pipefail

bundle="$RUNNER_TEMP/bundle"
mkdir -p "$bundle"
cp -R package.json bun.lock bunfig.toml patches koishi.yml README.md "$bundle/"
for plugin in external/*; do
  [[ "$plugin" == external/spark ]] && continue
  mkdir -p "$bundle/$plugin"
  cp -R "$plugin/package.json" "$plugin/lib" "$bundle/$plugin/"
done

cd "$bundle"
bun install --production --frozen-lockfile
zip_flags=-9qry
if [[ $OSTYPE == msys* ]]; then
  zip_flags=-9qr
fi
zip "$zip_flags" ../bundle.zip .
