#!/usr/bin/env bash
# publish.sh — Build, install, and publish huehoppy to PyPI
# huehoppy is an advanced color transfer library supporting multiple algorithms and color spaces
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Building..."
bash "$SCRIPT_DIR/build.sh"

echo "Installing..."
bash "$SCRIPT_DIR/install.sh"

echo "Tagging next version..."
uvx gitnextver@latest

echo "Publishing to PyPI..."
uv build
uv publish

echo "Done."
