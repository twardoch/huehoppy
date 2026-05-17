#!/usr/bin/env bash
# install.sh — Install huehoppy locally
# huehoppy is an advanced color transfer library supporting multiple algorithms and color spaces
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Installing huehoppy..."
uv pip install -e . 2>/dev/null || pip install -e . 2>/dev/null || echo "Install failed"
echo "Done."
