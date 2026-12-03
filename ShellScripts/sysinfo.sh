#!/usr/bin/env bash
# Prepared for Harshit Vats | Roll no. 2601730338
set -euo pipefail
export LC_ALL=C

printf 'System Information Report | Harshit Vats | 2601730338 | %s\n\n' "$(date '+%F %T %Z')"

cpu_model=$(lscpu | awk -F ': *' '$1 == "Model name" && !found++ { print $2 }')
core_count=$(lscpu -p=Core,Socket | awk '!/^#/ && !seen[$0]++ { count++ } END { print count + 0 }')
printf 'CPU model: %s\n' "${cpu_model:-Unavailable}"
printf 'CPU cores visible to Linux: %s\n' "$core_count"
free -h | awk '$1 == "Mem:" { printf "Memory: %s total, %s used\n", $2, $3 }'

printf '\nTop 3 processes by CPU usage\n%5s %7s %s\n' '%CPU' 'PID' 'COMMAND'
sorted_processes=$(ps -e -o pcpu=,pid=,comm= | sort -k1,1nr)
head -n 3 <<< "$sorted_processes"

printf '\nReport generated successfully.\n'
