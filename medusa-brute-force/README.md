# Brute Force Lab — Medusa on Kali vs. Metasploitable 2

Educational cybersecurity study (DIO "Cibersegurança do Zero à Prática").
Everything here runs inside an **isolated, host-only lab** against VMs that are
intentionally vulnerable and owned by the lab operator. Nothing targets
third-party systems. See `CLAUDE.md` and `PLAN.md` for scope and context.

## Goal
Reproduce a password brute-force / password-spraying campaign across several
services, then document the defenses that stop each attack.

## Lab topology
- **Attacker:** Kali Linux VM.
- **Target:** Metasploitable 2 VM (plus a misconfigured SMB host for the chain).
- **Network:** VirtualBox **host-only**, no internet for the target.

Setup instructions: [`lab/README.md`](lab/README.md).

## Layout
```
medusa-brute-force/
  lab/           VM and host-only network setup notes
  scripts/       recon + wordlist generation + attack wrappers
  wordlists/     sample user/password lists generated in the lab
  report/        pentest report template + evidence
```

Step-by-step run guide with expected outputs: [`WALKTHROUGH.md`](WALKTHROUGH.md).
VM download/import: [`lab/import-vms.md`](lab/import-vms.md).

## Workflow
1. Build the lab (`lab/README.md`) and confirm Kali reaches the target.
2. Discover host and services: `scripts/discover.sh <target-ip>`.
3. Generate wordlists: `scripts/gen_wordlists.sh`.
4. Run attacks per service: `scripts/attack.sh <service> <target-ip>`.
5. Run the SMB enumeration + spraying chain: `scripts/smb_chain.sh <target-ip>`.
6. Fill the report in `report/`.

## Tools
Medusa, Hydra, Ncrack, John, WPScan, Patator, nmap, enum4linux, smbclient
(all preinstalled on Kali).

## Reference
Lesson transcripts: `../docs/transcricoes/01 - Medusa Brute Force.md`

## Legal / ethical note
Brute-force and credential attacks against systems you do not own or are not
explicitly authorized to test are illegal. This lab is self-owned and isolated.
Use the knowledge defensively.
