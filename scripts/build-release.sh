#!/usr/bin/env bash
# Build release bundles and collect the installable artifacts into ./releases/
# (gitignored). Raw bundler output stays under src-tauri/target/release/bundle/.
#
# Usage:
#   npm run release                    # all configured targets (deb/rpm/AppImage)
#   npm run release -- --bundles deb   # a subset, extra args pass through

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RELEASES_DIR="$REPO_ROOT/releases"

(cd "$REPO_ROOT" && npm run tauri build -- "$@")

# Tauri leaves older versions' bundles in place, so start clean and copy only
# this version's packages.
VERSION="$(node -p "require('$REPO_ROOT/src-tauri/tauri.conf.json').version")"
rm -rf "$RELEASES_DIR"
mkdir -p "$RELEASES_DIR"
# target/release/bundle, or target/<triple>/release/bundle with --target
find "$REPO_ROOT/src-tauri/target" -maxdepth 5 -type f -path '*/release/bundle/*' -name "*$VERSION*" \
    \( -name '*.deb' -o -name '*.rpm' -o -name '*.AppImage' \) \
    -exec cp -f {} "$RELEASES_DIR/" \;

echo ""
echo "Release artifacts in $RELEASES_DIR:"
ls -lh "$RELEASES_DIR"
