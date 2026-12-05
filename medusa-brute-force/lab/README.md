# Lab setup — Kali attacker + Metasploitable 2 target (host-only)

Isolated lab. The target VM must have **no internet access**.

## 1. VirtualBox host-only network
1. File → Tools → Network Manager → Host-only Networks → Create.
2. Note the network (e.g. `vboxnet0`, host `192.168.56.1/24`, DHCP enabled).

## 2. Attacker VM — Kali Linux
- Import or install the Kali appliance (~14 GB).
- Network adapter: **Host-only Adapter** (attach to the network above).
- All brute-force tools ship preinstalled.

## 3. Target VM — Metasploitable 2
- Import the Metasploitable 2 appliance (intentionally vulnerable).
- Network adapter: **Host-only Adapter**, same network.
- Default login (lab only): `msfadmin` / `msfadmin`.
- **Never** give this VM a bridged/NAT adapter — it is meant to stay isolated.

## 4. Optional — misconfigured SMB host
For the SMB enumeration + password-spraying chain, either use Metasploitable 2's
Samba service or spin up a second small Linux VM with weak/reused credentials on
the same host-only network.

## 5. Verify connectivity
On Kali:
```
ip addr                 # note Kali's host-only IP
ping -c2 <target-ip>    # must reach the target, not the internet
```

## 6. Record the target IP
Pass it to every script as an argument (nothing is hardcoded). Find it with:
```
sudo nmap -sn 192.168.56.0/24
```
