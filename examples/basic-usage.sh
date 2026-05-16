#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
./bin/oneshotbackup --help >/dev/null
./bin/oneshotbackup --version
./bin/oneshotbackup --source /var/www --dest ~/backups --encrypt --dry-run
