#!/bin/bash
# 
# Check return values
# Example 1
# If some items didn't move, give me a message and create a 1 exit status
file_list=( *.txt )
dest_dir="${1:-tmp}"

# Way 1
if ! mv "${file_list[@]}" "${dest_dir}/"; then
  echo "Unable to move ${file_list[*]} to ${dest_dir}" >&2
  exit 1
fi

# Or
# Way 2
mv "${file_list[@]}" "${dest_dir}/"
if ! "$?"; then
  echo "Unable to move ${file_list[*]} to ${dest_dir}" >&2
  exit 1
fi

# Example 2
# Copy some data to a directory
dir=${1:-.}
tar -cf - ./* | ( cd "${dir}" && tar -xf - )
return_codes=( "${PIPESTATUS[@]}" )
if (( return_codes[0] != 0 || return_codes[1] != 0 )); then
  echo "Unable to tar files to ${dir}" >&2
  exit 1
fi
