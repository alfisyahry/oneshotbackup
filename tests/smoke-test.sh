#!/usr/bin/env bash
set -Eeuo pipefail
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CMD="$PROJECT_DIR/bin/oneshotbackup"
[[ -f "$PROJECT_DIR/config/config.example.env" ]]
bash -n "$CMD"
"$CMD" --help >/dev/null
"$CMD" --version >/dev/null
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT; mkdir -p "$tmp/src" "$tmp/dst"; echo demo > "$tmp/src/file.txt"; "$CMD" --source "$tmp/src" --dest "$tmp/dst" --encrypt --dry-run >/dev/null
echo "smoke-test PASS: oneshotbackup"
