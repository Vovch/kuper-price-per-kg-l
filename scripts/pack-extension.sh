#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="${1:-"$ROOT_DIR/dist"}"

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required to package this extension." >&2
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

python3 - "$ROOT_DIR" "$OUTPUT_DIR" <<'PY'
import json
import re
import subprocess
import sys
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

root = Path(sys.argv[1])
out_dir = Path(sys.argv[2])

manifest_path = root / "manifest.json"
if not manifest_path.exists():
    raise SystemExit("manifest.json was not found in repository root.")

manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
name = manifest.get("name", "extension")
version = manifest.get("version", "0.0.0")

slug = re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-") or "extension"
archive_path = out_dir / f"{slug}-{version}-edge.zip"

ignore_prefixes = (
    "dist/",
    ".github/",
    ".cursor/",
    "scripts/",
)
ignore_exact = {
    ".gitignore",
    "README.md",
    "LICENSE",
}

tracked_files = (
    subprocess.check_output(["git", "-C", str(root), "ls-files"], text=True)
    .strip()
    .splitlines()
)

files_to_pack = []
for file_path in tracked_files:
    if file_path in ignore_exact:
        continue
    if any(file_path.startswith(prefix) for prefix in ignore_prefixes):
        continue
    files_to_pack.append(file_path)

if not files_to_pack:
    raise SystemExit("No extension files found to package.")

archive_path.parent.mkdir(parents=True, exist_ok=True)
if archive_path.exists():
    archive_path.unlink()

with ZipFile(archive_path, "w", compression=ZIP_DEFLATED) as archive:
    for relative_path in files_to_pack:
        absolute_path = root / relative_path
        archive.write(absolute_path, arcname=relative_path)

print(f"Packed {len(files_to_pack)} files into: {archive_path}")
PY
