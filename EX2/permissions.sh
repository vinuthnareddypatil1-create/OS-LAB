#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
work_dir="$(mktemp -d)"
trap 'chmod -R u+rwX "$work_dir" 2>/dev/null || true; rm -rf "$work_dir"' EXIT
cd "$work_dir"

mkdir lab
cd lab
printf 'Welcome to Operating Systems Lab\n' > lab.txt
ls -l lab.txt
chmod 444 lab.txt
ls -l lab.txt
if [[ ! -w lab.txt ]]; then echo 'Read-only file'; fi
chmod u+w lab.txt
printf 'Hello Everyone\n' >> lab.txt
cat lab.txt
chmod 644 lab.txt
ls -l lab.txt

printf '#!/usr/bin/env bash\necho "Enjoy the Day"\n' > greet.sh
chmod 755 greet.sh
./greet.sh
if chown "$(id -un):$(id -gn)" lab.txt 2>/dev/null; then
    ls -l lab.txt
else
    echo 'Ownership is already held by the current user; chown requires elevated rights here.'
fi

old_umask="$(umask)"
umask
umask -S
umask 027
touch private.txt
mkdir restricted
ls -ld private.txt restricted
umask "$old_umask"

ps -p "$$" -o pid,ppid,comm
ps -e -o pid,comm | head
ps -ef | awk 'NR <= 6 {print $1, $2, $3, $8}'

cd "$work_dir"
bash "$script_dir/filemanage.sh"
