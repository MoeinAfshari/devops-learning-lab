#!/usr/bin/env bash
#
# Linux automated backup manager

set -euo pipefail
umask 077

# Usage of the script
usage() {
  cat << 'USAGE'

Usage: ./automated_backup_manager.sh SOURCE_DIR BACKUP_DIR

SOURCE_DIR: The path for which we want to a backup.
BACKUP_DIR: The path of backup directory.
Note: Backup directory can't be inside source directory.
Example: ./automated_backup_manager.sh ../examples/logs /tmp/backup

USAGE
}

# Error template
err() {
  local prompt
  prompt="[$(date +'%FT%T%z')]"
  printf "%s: %s\n" "$prompt" "$*" >&2
}

# Check source & backup directories
check_dir() {
  local source_dir backup_dir

  if [[ ! -d "$1" || ! -r "$1" || ! -x "$1" ]]; then
    err "$1 directory doesn't exist or it's not readable or searchable."
    return 1
  fi
  
  source_dir="$(realpath -e "$1")" || return 1
  backup_dir="$(realpath -m "$2")" || return 1

  if [[ "$source_dir" == "/" ||
	"$backup_dir" == "$source_dir" ||
	"$backup_dir" == "$source_dir/"* ]]; then
    err "Backup directory cannot be inside source directory!"
    return 1
  fi

  if ! mkdir -p -- "$backup_dir"; then
    err "Backup directory creation failed!"
    return 1
  fi

  if [[ ! -w "$backup_dir" || ! -x "$backup_dir" ]]; then
    err "Backup directory isn't writable or accessible!"
    return 1
  fi
}

# Verify created backup
backup_verification() {
  local backup="$1"
  local source_dir="$2"

  if [[ ! -f "$backup" || ! -s "$backup" ]]; then
    err "Backup missing or empty!"
    return 1
  fi

  if ! tar -tzf "$backup" > /dev/null 2>&1; then
    err "Backup archive is corrupted!"
    return 1
  fi

  # Test restoration
  TEST_DIR="$(mktemp -d)"
  trap 'rm -rf "$TEST_DIR"' EXIT

  if ! tar -xzf "$backup" -C "$TEST_DIR"; then
    err "Backup extraction failed!"
    return 1
  fi

  # Verify extracted content
  if ! diff -qr -- "$source_dir" "$TEST_DIR" >/dev/null; then
    err "Backup content verification failed!"
    return 1
  fi

  printf "Backup created and verified successfully: %s\n" "$backup"
}

# Simple retention backups script
retention() {
  local backups days
  days=7
  backups="$(find "$1" -type f -name "*.tar.gz" -mtime +"$days" -print)" 
  count="$(find "$1" -type f -name "*.tar.gz" -mtime +"$days" -printf '.' | wc -c)"
  printf "========== Backups before %d days ago ==========\n" "$days"
  printf "Total: %d\n" "$count"
  printf "Backup files: \n%s\n\n" "$backups"
}

# Make backups
make_backup() {
  local source_dir backup_dir backup_name backup

  source_dir="$(realpath -e -- "$1")"
  backup_dir="$(realpath -e -- "$2")"

  retention "$backup_dir"

  backup_name="backup_$(date +'%F_%H-%M-%S')_$$.tar.gz"
  backup="$backup_dir/$backup_name"

  if tar -czf "$backup" -C "$source_dir" .; then
    backup_verification "$backup" "$source_dir"
  else
    rm -f -- "$backup"
    err "Backup creation failed!"
    return 1
  fi
}

main() {
  if [ $# -ne 2 ]; then
    err "Please enter exactly two arguments."
    exit 2
  fi

  # Check directories
  check_dir "$1" "$2"

  # Make backup
  make_backup "$1" "$2"
}

main "$@"
