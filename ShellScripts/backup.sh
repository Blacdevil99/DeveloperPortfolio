#!/usr/bin/env bash
# Prepared for Harshit Vats | Roll no. 2601730338
set -euo pipefail

if [[ $# -ne 1 ]]; then
    printf 'Usage: ./backup.sh <folder>\n' >&2
    exit 2
fi

if [[ ! -d $1 ]]; then
    printf 'Error: folder does not exist: %s\n' "$1" >&2
    exit 1
fi

source_dir=$(cd -- "$1" && pwd -P)
if [[ $source_dir == / ]]; then
    printf 'Error: choose a folder below the filesystem root.\n' >&2
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p -- "$backup_dir"
backup_dir=$(cd -- "$backup_dir" && pwd -P)
case "$backup_dir/" in
    "$source_dir/"*)
        printf 'Error: the backup destination is inside the source folder.\n' >&2
        exit 1
        ;;
esac

stamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="backup_$stamp.tar.gz"
temp_archive=$(mktemp "$backup_dir/.backup.XXXXXXXX")
trap 'rm -f -- "$temp_archive"' EXIT

if ! tar -czf "$temp_archive" -C "$(dirname -- "$source_dir")" -- "$(basename -- "$source_dir")"; then
    printf '%s FAILED %s\n' "$stamp" "$archive" >> "$backup_dir/backup.log"
    printf 'Error: archive creation failed.\n' >&2
    exit 1
fi

if ! ln -T -- "$temp_archive" "$backup_dir/$archive"; then
    printf '%s FAILED %s\n' "$stamp" "$archive" >> "$backup_dir/backup.log"
    printf 'Error: could not save the archive. If a same-second backup exists, retry in a second.\n' >&2
    exit 1
fi

size=$(du -h -- "$backup_dir/$archive" | cut -f 1)
printf '%s SUCCESS %s (%s)\n' "$stamp" "$archive" "$size" >> "$backup_dir/backup.log"
printf 'Backup created successfully: %s (%s)\n' "$archive" "$size"
printf 'Saved in %s\n' "$backup_dir"
