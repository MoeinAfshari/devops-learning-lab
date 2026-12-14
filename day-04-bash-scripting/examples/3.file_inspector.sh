#!/usr/bin/env bash
#
# Task1: File inspector

usage() {
  cat << 'USAGE' 

Usage: ./file_inspector.sh files

Add one or some files for check that exists or not.
example:
./file_inspector.sh file1.txt file2.txt directory1
./file_inspector.sh file3.png

USAGE
}

check_file() {
  output=''
  if [ -e "$1" ]; then
    output+="$1 exists.\n"
  else
    output+="$1 doesn't exist!\n\n"
    printf '%b' "$output"
    return 1
  fi

  if [ -f "$1" ]; then
    output+="$1 is a regular file.\n"
  elif [ -d "$1" ]; then
    output+="$1 is a directory.\n"
  else
    output+="$1 isn't regular file or directory!\n"
  fi

  if [ -r "$1" ]; then
    output+="$1 is readable.\n"
  else
    output+="$1 isn't readable.\n"
  fi

  echo -e "$output"
  return 0
}
main() {
  if (( $# == 0 )); then
    usage
    exit 0
  else
    for arg in "$@"; do
      echo "====== $arg ======"
      check_file "$arg"
    done
  fi
}

main "$@"
