#!/usr/bin/env bash
# Refresh vendor/ponytail (unmodified copy of DietrichGebert/ponytail, default: latest main).
# Usage: scripts/update-ponytail.sh [commit-sha]
set -euo pipefail
cd "$(dirname "$0")/.."
REF="${1:-main}"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
git clone -q --filter=blob:none https://github.com/DietrichGebert/ponytail.git "$tmp/src"
git -C "$tmp/src" checkout -q "$REF"
SHA="$(git -C "$tmp/src" rev-parse HEAD)"
rm -rf vendor/ponytail && mkdir -p vendor
git -C "$tmp/src" archive --format=tar --prefix=ponytail/ "$SHA" | tar -x -C vendor
echo "$SHA" > vendor/ponytail.PIN

# vendor/ponytail stays unmodified; the agentic marketplace lists it as its own plugin (ponytail@agentic)
ver="$(python3 -c 'import json;print(json.load(open("vendor/ponytail/.claude-plugin/plugin.json"))["version"])')"
python3 - "$ver" <<'PY2'
import json, sys
k = ".claude-plugin/marketplace.json"; m = json.load(open(k))
for x in m["plugins"]:
    if x["name"] == "ponytail": x["version"] = sys.argv[1]
open(k, "w").write(json.dumps(m, indent=2) + "\n")
PY2

echo "ponytail -> ${SHA:0:7}. Next: claude plugin validate vendor/ponytail, commit, push, agentic plugin update ponytail@agentic"
