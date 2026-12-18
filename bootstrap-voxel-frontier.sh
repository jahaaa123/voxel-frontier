#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ARCHIVE="$ROOT/.bootstrap/voxel-frontier-source.zip"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

if [[ ! -f "$ARCHIVE" ]]; then
  echo "Missing source archive: $ARCHIVE" >&2
  exit 1
fi

python3 - "$ARCHIVE" "$WORK" <<'PY'
import sys
import zipfile

archive_path, destination = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(archive_path) as archive:
    damaged = archive.testzip()
    if damaged:
        raise SystemExit(f"Archive integrity check failed: {damaged}")
    archive.extractall(destination)
PY

SOURCE="$WORK/voxel-frontier"
if [[ ! -f "$SOURCE/package.json" || ! -d "$SOURCE/src" ]]; then
  echo "The source archive does not contain the expected Voxel Frontier project." >&2
  exit 1
fi

cp -a "$SOURCE/." "$ROOT/"

# Use the Dev Container's Python 3.12 when available. Otherwise use its default
# Python inside an isolated virtual environment so packages never touch system Python.
PYTHON_BIN="python3"
if command -v python3.12 >/dev/null 2>&1; then
  PYTHON_BIN="python3.12"
fi

if [[ ! -x "$ROOT/.venv/bin/python" ]]; then
  "$PYTHON_BIN" -m venv "$ROOT/.venv"
fi

"$ROOT/.venv/bin/python" -m pip install --upgrade pip
"$ROOT/.venv/bin/python" -m pip install -r "$ROOT/tools/requirements.txt"

echo
echo "Running JavaScript tests..."
npm test

echo
echo "Running Python mesh-to-voxel tests..."
"$ROOT/.venv/bin/python" -m unittest discover -s "$ROOT/tests" -p 'test_*.py' -v

echo
echo "Voxel Frontier source restored and dependencies installed."
echo "Start the game with: npm start"
echo "Open the forwarded port 4173 in Codespaces."
