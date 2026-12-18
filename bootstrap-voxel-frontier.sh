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

# Keep this repository's Codespaces-first instructions after copying the project README.
cat > "$ROOT/README.md" <<'EOF'
# Voxel Frontier

Open-world voxel wilderness prototype built around a 2 cm voxel grid.

## Run

```bash
npm test
python3 -m unittest discover -s tests -v
npm start
```

Open the forwarded port 4173 in the Codespaces Ports panel.

## Controls

- WASD: move
- Mouse: look
- Space: jump
- Left click: break blocks
- Right click: place blocks
- E: collect debris

See the source modules under `src/`, the mesh-to-voxel converter under `tools/`, and tests under `tests/`.
EOF

echo "Voxel Frontier source restored into: $ROOT"
echo "Next: npm test && python3 -m unittest discover -s tests -v && npm start"
