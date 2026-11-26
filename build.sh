#!/bin/bash
# Nothing to compile: the module is a folder with a manifest. Check that the manifest is valid JSON and copy it to build/out.
#   make -C apps/gothi-ssh build
# Output: /project/build/out/gothi-ssh-$VERSION/module/
set -euo pipefail
VERSION="${VERSION:-0.1.0}"
PROJ=/project
HERE="$PROJ/apps/gothi-ssh"
OUT="$PROJ/build/out/gothi-ssh-$VERSION"
python3 -I -c 'import json,sys; d = json.load(open(sys.argv[1])); assert d["type"] == "switch" and all(d[k] for k in ("status", "start", "stop")); print("manifest ok:", d["title"])' "$HERE/module/module.json"
rm -rf "$OUT"; mkdir -p "$OUT"
cp -r "$HERE/module" "$OUT/module"
