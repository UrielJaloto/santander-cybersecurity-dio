# Importing the lab VMs

Downloads are saved to `C:\Users\Uriel\Documents\lab-vms\` (outside the repo).

## Kali Linux (attacker)
- File: `kali/kali-linux-2026.3-virtualbox-amd64.7z` (~3.9 GB, expands to ~14 GB).
- Expected SHA256: `84863c4fa46b2f1b29b152348583c6fb20f68f91971617c0d684e0eb163aab6d`
  (from the official `SHA256SUMS` at https://cdimage.kali.org/kali-2026.3/ —
  already verified against the downloaded file)
- Verify then extract:
  ```powershell
  Get-FileHash .\kali-linux-2026.3-virtualbox-amd64.7z -Algorithm SHA256
  # extract with 7-Zip; yields a .vbox + .vdi
  ```
- VirtualBox → Add (not New) → select the extracted `.vbox`.
- Default credentials: `kali` / `kali`.
- Network adapter → **Host-only Adapter**.

## Metasploitable 2 (target)
- File: `metasploitable2/metasploitable-linux-2.0.0.zip` (~865 MB).
- Unzip; it contains a ready `.vmdk`.
- VirtualBox → New → Type Linux / Ubuntu 64-bit → "Use an existing virtual hard
  disk file" → point to the `.vmdk`.
- Network adapter → **Host-only Adapter** (same network as Kali).
- Default credentials: `msfadmin` / `msfadmin`.
- Keep it isolated: no NAT, no bridged.

## Sanity check
From Kali: `ping -c2 <metasploitable-ip>` must succeed and the target must have
no route to the internet.
