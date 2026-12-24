#!/usr/bin/env bash
set -euo pipefail
set -x

work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT
cd "$work_dir"

mkdir LinuxLab Test
cd LinuxLab
pwd
ls
ls -l
ls -a
cd ..
rmdir Test
cd -
touch file1.txt file2.txt
printf 'Welcome to Linux\nOperating Systems\n' > file1.txt
cp file1.txt file2.txt
mv file2.txt newfile.txt
rm -f newfile.txt
cat file1.txt
more file1.txt
head file1.txt
tail file1.txt

date
if command -v cal >/dev/null 2>&1; then cal; else python3 -m calendar | head -n 10; fi
who || true
whoami
echo 'Welcome to Linux'
wc file1.txt
sort file1.txt
grep 'Welcome' file1.txt
find . -name '*.txt'

date > output.txt
whoami >> output.txt
echo 'Linux Practical' > sample.txt
echo 'Operating Systems' >> sample.txt
cat output.txt
cat sample.txt
wc sample.txt
sort sample.txt
cat sample.txt | sort
cat sample.txt | wc

printf '%s\n' 'In the interactive terminal, try: man ls, man pwd, man mkdir, history > history.txt, clear'
