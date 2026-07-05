#!/bin/bash
set -euo pipefail

source /opt/homelab/.backup-env
export RESTIC_REPOSITORY=/opt/homelab/backups/restic
export RESTIC_PASSWORD

LOG=/var/log/restic-backup.log
echo "=== Backup started: $(date) ===" >> "$LOG"

restic backup /opt/homelab \
  --exclude=/opt/homelab/backups \
  --tag homelab >> "$LOG" 2>&1

restic forget \
  --keep-daily 7 \
  --keep-weekly 4 \
  --keep-monthly 3 \
  --prune >> "$LOG" 2>&1

echo "=== Backup finished: $(date) ===" >> "$LOG"
