#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "usage: $0 <target-ip-or-cidr> [out-dir]" >&2
  exit 1
fi

target="$1"
out_dir="${2:-recon}"
mkdir -p "$out_dir"

echo "[*] Host discovery on $target"
sudo nmap -sn "$target" -oN "$out_dir/hosts.txt"

echo "[*] Service and version scan on $target"
sudo nmap -sV -sC -p- --open "$target" -oN "$out_dir/services.txt"

echo "[*] Saved to $out_dir/"
