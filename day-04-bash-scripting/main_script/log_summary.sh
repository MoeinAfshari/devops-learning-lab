#!/usr/bin/env bash
#
# Linux Log Analyzer - Bash

usage() {
  cat << 'USAGE'

Usage: ./log_summary.sh ARGUMENT

You should pass just one argument to the script and it should be a log file.
Example: ./log_summary.sh sample.log.example

USAGE
}

err() {
  local prompt
  prompt="[$(date +'%FT%T%z')]"
  printf "%s: %s\n" "$prompt" "$*" >&2
}

log_report() {
  local lines info warning error
  lines="$(wc -l < "$1")"
  info="$(grep -c "INFO" "$1" || true)"
  warning="$(grep -c "WARNING" "$1" || true)"
  error="$(grep -c "ERROR" "$1" || true)"
  printf "========== %s File Report ========== \nTotal lines: %d \nCount of INFO messages: %d \nCount of WARNING messages: %d \nCount of ERROR messages: %d\n" "$1" "$lines" "$info" "$warning" "$error"
}

check_file() {
  if [ ! -f "$1" ]; then
    err "$1 regular file doesn't exist!"
    exit 1
  fi

  if [ ! -r "$1" ]; then
    err "$1 file isn't readable!"
    exit 1
  fi

  log_report "$1"
}

main() {
  case "$#" in
    0)
      usage
      exit 1
      ;;
    1)
      check_file "$1"
      ;;
    *)
      err "You entered more than one value! Please enter just one log file path."
      exit 2
    esac
}

main "$@"
