#!/usr/bin/env bash
set -euo pipefail

out_dir="${1:-wordlists}"
mkdir -p "$out_dir"

cat > "$out_dir/users.txt" <<'EOF'
root
admin
administrator
user
test
guest
msfadmin
service
postgres
mysql
EOF

cat > "$out_dir/passwords.txt" <<'EOF'
123456
password
admin
root
toor
msfadmin
letmein
qwerty
changeme
123456789
Password1
Welcome1
EOF

if command -v crunch >/dev/null 2>&1; then
  echo "[*] Generating a short numeric brute space with crunch"
  crunch 4 4 0123456789 -o "$out_dir/numeric4.txt" >/dev/null
fi

echo "[*] Wordlists written to $out_dir/"
echo "    users:     $(wc -l < "$out_dir/users.txt") entries"
echo "    passwords: $(wc -l < "$out_dir/passwords.txt") entries"
