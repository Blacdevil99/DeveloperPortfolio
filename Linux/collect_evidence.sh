#!/usr/bin/env bash
# Prepared for Harshit Vats's CSE103 portfolio.
set -euo pipefail

if [[ $(uname -s) != Linux ]]; then
    printf 'Run this evidence collector on Ubuntu, WSL, or another Linux workstation.\n' >&2
    exit 1
fi

export LC_ALL=C
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)

printf '\n$ lscpu\n'
lscpu
printf '\nUnique (core, socket) pairs: '
lscpu -p=Core,Socket | awk '!/^#/ && !seen[$0]++ { count++ } END { print count + 0 }'
printf '\n$ free -h\n'
free -h
printf '\n$ lsblk -o NAME,SIZE,TYPE,ROTA,MODEL,MOUNTPOINTS\n'
lsblk -o NAME,SIZE,TYPE,ROTA,MODEL,MOUNTPOINTS
printf '\n$ grep ^PRETTY_NAME= /etc/os-release\n'
grep '^PRETTY_NAME=' /etc/os-release
printf '\n$ uname -a\n'
uname -a

processes=$(ps aux)
temporary_output=$(mktemp "$script_dir/.commands_output.XXXXXXXX")
trap 'rm -f -- "$temporary_output"' EXIT

{
    printf '$ ls -la ~\n'
    ls -la ~
    printf '\n$ ps aux | head -10\n'
    head -n 10 <<< "$processes"
    printf '\n$ df -h\n'
    df -h
    printf '\n$ free -h\n'
    free -h
} > "$temporary_output"

mv -- "$temporary_output" "$script_dir/commands_output.txt"
printf '\nSaved %s\n' "$script_dir/commands_output.txt"
