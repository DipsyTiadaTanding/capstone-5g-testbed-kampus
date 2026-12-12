#!/usr/bin/env bash
# VM-1: Backup database subscriber (rutin / sebelum eksperimen berisiko)
set -euo pipefail
OUT="$HOME/mongo_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUT"
mongodump --uri mongodb://localhost:27017/open5gs --out "$OUT"
tar czf "$OUT.tar.gz" -C "$(dirname "$OUT")" "$(basename "$OUT")"
echo "Backup: $OUT.tar.gz | Restore: mongorestore --uri mongodb://localhost:27017 --drop $OUT/open5gs"
