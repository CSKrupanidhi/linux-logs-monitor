#!/bin/bash

check_file() {
  local file="$1"

  if [ ! -f "$file" ]; then
    echo "$file: does not exist"
    return 1
  fi

  local errors warnings
  errors=$(grep -c "ERROR" "$file")
  warnings=$(grep -c "WARNING" "$file")

  if [ "$errors" -gt 5 ]; then
    echo "$file: $errors errors, $warnings warnings -> CRITICAL"
    return 1
  else
    echo "$file: $errors errors, $warnings warnings"
  fi
}

status=0

for f in "$@"; do
  check_file "$f" || status=1
done

exit $status
