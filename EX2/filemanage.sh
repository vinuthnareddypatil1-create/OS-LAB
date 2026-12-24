#!/usr/bin/env bash
set -euo pipefail
mkdir -p Backup
printf '%s\n' 'Backup folder created.'
for i in 1 2 3; do
    printf 'Record %s\n' "$i" > "file$i.txt"
    printf 'Created file%s.txt\n' "$i"
done
cp file[123].txt Backup/
printf '%s\n' 'Files copied to Backup:'
ls Backup
find . -iname Backup -type d
