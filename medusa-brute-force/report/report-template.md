# Brute Force Lab — Pentest Report

> Educational lab report. Isolated, self-owned, host-only environment.

## 1. Scope
- **Engagement type:** authorized lab study (brute force / password spraying).
- **Attacker host:** Kali Linux (IP: `____`).
- **Target host(s):** Metasploitable 2 (IP: `____`), SMB host (IP: `____`).
- **Network:** VirtualBox host-only, no internet access.
- **Date:** `____`.

## 2. Methodology
Reconnaissance → wordlist generation → per-service brute force → SMB
enumeration + password spraying → validation → remediation.
Tools: nmap, Medusa, Hydra, enum4linux, smbclient.

## 3. Reconnaissance
| Port | Service | Version | Notes |
|------|---------|---------|-------|
|      |         |         |       |

## 4. Findings per service
### 4.1 SSH
- Command: `____`
- Result (credentials found / not found): `____`
- Evidence: `report/evidence/____`

### 4.2 FTP / Telnet
- Command: `____`
- Result: `____`

### 4.3 Web login form
- Command: `____`
- Result: `____`

### 4.4 SMB chain (enumeration + spraying)
- Users enumerated: `____`
- Sprayed password: `____`
- Valid accounts: `____`
- smbclient access confirmed: `____`

## 5. Risk summary
| Finding | Service | Severity | Likelihood |
|---------|---------|----------|------------|
|         |         |          |            |

## 6. Remediation
- Enforce strong, unique passwords; block common/leaked passwords.
- Rate limiting and account lockout; deploy fail2ban.
- Multi-factor authentication on exposed services.
- Disable unused services; restrict exposure (VPN / network segmentation).
- Monitor and alert on repeated failed authentications.

## 7. Medusa limitations observed
- Weak against dynamic web forms (use Patator / Burp instead).
- `____`

## 8. Conclusion
`____`
