#!/bin/sh
set -eu
. /config/backup.env

echo "=== Backup started $(date) ==="

restic backup --tag factor --stdin-filename dev-factor.sql \
  --stdin-from-command -- \
  pg_dump -h factor-postgres -U factor factor

restic forget --tag factor --prune \
  --keep-daily 30 --keep-weekly 12 --keep-monthly 24 --keep-yearly 7

echo "=== Backup finished $(date) ==="
