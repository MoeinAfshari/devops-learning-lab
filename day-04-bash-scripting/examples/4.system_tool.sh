#!/bin/bash
#
# Task2: Command Executor

usage() {
  cat << 'EOF'

Usage: ./system_tool.sh ARGUMENT

Please enter just one valid argument.
Valid arguments: info | date | disk | memory | help
Example: ./system_tool.sh disk

EOF
}

current_info() {
  echo "====== User information & Current directory ======"
  current_directory=$(pwd)
  getent passwd "$USER" |
  awk -F':' -v ucd="$current_directory" '{
    printf "Username-Userid: %s - %d \nUsergroup-Groupid: %s - %d \nDirectory: %s \nShell: %s \nCurrent_directory: %s", $1, $3, $5, $4, $6, $7, ucd
  }'
}

current_date() {
  echo "=========== Current Date & Time ============"
  date +'Date: %F - Time: %T'
}

disk_status() {
  echo "========== Disk Status ==========="
  df -h
}

memory_status() {
  echo "=========== Memory Status ==========="
  free -h
}

main() {
  if (( $# != 1 )); then
    usage >&2
    exit 2
  fi

  case "$1" in
    info)
      current_info
      ;;
    date)
      current_date
      ;;
    disk)
      disk_status
      ;;
    memory)
      memory_status
      ;;
    help)
      usage
      ;;
    *)
      usage >&2
      exit 1
    esac
}

main "$@"
