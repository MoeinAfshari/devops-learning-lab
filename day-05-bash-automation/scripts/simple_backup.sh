#!/usr/bin/env bash
#
# Simple manual backup script & restore

usage() {
  cat << 'USAGE'

Usage: ./simple_backup.sh SOURCE_DIR
SOURCE_DIR: The directory that you want to create a backup from that
Example: ./simple_backup.sh ../examples/logs

USAGE
}

err() {
  local prompt
  prompt="[$(date +'%FT%T%z')]"
  printf "%s: %s\n" "$prompt" "$*" >& 2
}

create_backup() {
  local backup
  backup="./backup_$(date +'%F_%T').tar.gz"
  if [[ ! -d "$1" || ! -r "$1" || ! -x "$1" ]]; then
    err "$1 directory doesn't exist or it's not readable or searchable."
    exit 1
  fi

  if ! tar -czf "$backup" "$1"; then
    err "Backup of $1 creation failed!"
    exit 1
  fi

  printf "Backup of %s created as %s.\n" "$1" "$backup"
}

main() {
  if [ $# -ne 1 ]; then
    err "Please pass just one argument to the script."
    exit 2
  fi

  create_backup "$1"
}

main "$@"
