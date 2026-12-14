#!/usr/bin/env bash
#
# Task3: Exit Codes & Error Handling

# Usage message function
usage() {
  cat << 'USAGE'

Usage: ./error_handling.sh

When the file is running, select a number from 1 to 4 to select an option.
1) Enter a file directory like: this.txt
2) Enter a linux command like: ls -ltrh
3) Get this help page
4) Exit from selection application

USAGE
}

# Error message function
err() {
  local prompt
  prompt="[$(date +'%FT%T%z')]"
  printf "%s: %b" "$prompt" "$*" >&2
}

# Analyze input file
check_file() {
  output=''
  echo "======== Check a file ========"
  read -r -p "Enter a file path: " file_name

  if [ -z "$file_name" ]; then
    err "Your file name is empty!\n"
    return 1
  fi

  if [ -e "$file_name" ]; then
    output+="$file_name exists.\n"
  else
    err "$file_name doesn't exist!\n"
    return 1
  fi

  if [ -r "$file_name" ]; then
    output+="$file_name is readable.\n"
  else
    output+="$file_name isn't readable.\n"
  fi

  echo -e "$output"
}

# Execute input command
run_command() {
  echo "======== Execute a command ========"
  read -r -p "Your command: " command_name

  if ! command "$command_name" 2>/dev/null; then
    err "$command_name command doesn't found!\n" >&2
    return 2
  fi
}

main() {
  echo "Select an option (Enter a number):"
  select i in "Check a file" "System command" "Help" "Exit"
  do
    case $i in
      "Check a file")
	check_file
	;;
      "System command")
        run_command
	;;
      "Help")
        usage
	;;
      "Exit")
	echo "Exit from selection."
	exit 0
	;;
      *)
        err "Enter a number between 1-4. Enter 3 to more information!\n"
    esac
  done
}

main "$@"

