#!/bin/bash

checkfile() {
  local file="$1"

if [ ! -f "$file" ]; then
  echo "$file: does not exist"
  return 1
fi


local errors
errors=$(grep -c "ERROR" "$file")
local warnings
warnings=$(grep -c "WARNING" "$file")

if [ "$errors" -gt 5 ]; then
  echo "$file: $errors errors, $warnings: warnings -> CRITICAL"
  return 1
else
  echo "$file: $errors errors, $warnings: warnings"
fi
}

for f in "$@"; do
  checkfile "$f"
done
