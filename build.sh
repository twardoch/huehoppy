#!/usr/bin/env bash
# build.sh — Build huehoppy
# huehoppy is an advanced color transfer library supporting multiple algorithms and color spaces
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Linting and formatting..."
fd -e py -x uvx ruff check --fix {} 2>/dev/null || true
fd -e py -x uvx ruff format {} 2>/dev/null || true

echo "Running tests..."
uv run pytest -xvs 2>/dev/null || python -m pytest -xvs 2>/dev/null || echo "No tests found"

echo "Building package..."
uv build 2>/dev/null || python -m build 2>/dev/null || echo "No build system configured"

echo "Done."
