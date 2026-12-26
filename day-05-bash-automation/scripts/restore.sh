#!/usr/bin/env bash
#
# Restore script

usage() {
  cat << 'USAGE'

Usage: ./restore.sh BACKUP_PATH RESTORE_PATH
BACKUP_PATH: Path of backup file that you want to restore it.
RESTORE_PATH: Where the restored file stores.
Example: ./restore.sh ~/test/backup/backup1.tar.gz ~/

USAGE
}

main() {
  if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "err"
  fi

  restore_path=${2:-.}
  restore_data "$1" "$restore_path"
}

main "$@"
