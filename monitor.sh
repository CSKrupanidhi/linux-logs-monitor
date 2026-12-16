#!/bin/bash

DIR="$1"
MONITOR_LOG="/home/sanju/linux-env/monitor.log"

if [ -z "$DIR" ] || [ ! -d "$DIR" ]; then
 echo "usage: $0 <log-directory>"
 exit 1
fi

check_file() {
 local file
 local errors
 local warnings
 file="$1"
 errors=$(grep -c "ERROR" "$file")
 warnings=$(grep -c "WARNING" "$file") 

 if [ "$errors" -gt 5 ]; then
   echo "$file: $errors errors, $warnings warnings -> CRITICAL"
   echo "$(date '+%F %T') CRITICAL $file" >> "$MONITOR_LOG"
   return 1
 else 
  echo "$file: $errors errors, $warnings warnings"
 fi
}

status=0

for f in "$DIR"/*.log; do 
 [ -f "$f" ] || continue
 check_file "$f" || status=1
done

exit $status
