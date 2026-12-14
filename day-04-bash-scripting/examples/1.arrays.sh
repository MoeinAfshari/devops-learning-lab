#!/usr/bin/env bash
#
# This is an array tutorial
# An array is assigned using parentheses, and can be appended to
# with +=( … ).
# Declare a normal array
declare -a flags
flags=(foo "Moein" 23 --bar='baz' this='is')
flags+=(--greeting="Hello ${1}")
# Print all flags items
echo "${flags[@]}"
# Print the first item of flags
echo "$flags"
number=1
# Print flags items by number with for loop
for flag in "${flags[@]}"; do
  echo "$number. $flag"
  (( number++ ))
done
