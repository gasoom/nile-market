#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; . ./.env; set +a

mkdir -p backups
OUT="backups/${POSTGRES_DB}_$(date +%Y%m%d_%H%M%S).sql.gz"
docker compose exec -T db pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB" | gzip > "$OUT"

if [ -s "$OUT" ]; then
  echo "backup ok: $OUT"
else
  echo "backup failed"; rm -f "$OUT"; exit 1
fi
