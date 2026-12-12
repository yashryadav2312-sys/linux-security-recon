# 03. Controlled Reconnaissance Lab

## Goals

An isolated environment where scanning and traffic interception cannot touch real networks.

## Components

| Component | Role | Notes |
|---|---|---|
| VirtualBox or VMware | Hypervisor | Enable virtualization in BIOS |
| Kali Linux VM | Analyst machine with security tools | 2 CPU, 4 GB RAM recommended |
| Metasploitable 2 VM | Intentionally vulnerable Linux target | Never expose to a real network |
| OWASP Juice Shop or DVWA | Intentionally vulnerable web app | Run in Docker or a VM |

## Network Design

```
 +-----------------------------------------------+
 | Host PC                                       |
 |   +-------------+      +-------------------+  |
 |   | Kali Linux  |      | Metasploitable 2  |  |
 |   | 192.168.56.10|<--->| 192.168.56.101    |  |
 |   +-------------+  |   +-------------------+  |
 |                    |   +-------------------+  |
 |   Host-only net ---+-->| Juice Shop / DVWA |  |
 |   192.168.56.0/24      | 192.168.56.102    |  |
 |                        +-------------------+  |
 +-----------------------------------------------+
        (no bridge, no internet for target VMs)
```

## Setup Steps

1. Install VirtualBox/VMware.
2. Create a **Host-only network** (VirtualBox: File > Tools > Network Manager), e.g. `192.168.56.0/24`.
3. Import Kali. Give it a host-only adapter (add NAT only if you need updates, then remove it for testing).
4. Import Metasploitable 2 with **only** the host-only adapter.
5. For web testing, run Juice Shop:
   ```bash
   docker run -d -p 3000:3000 bkimminich/juice-shop
   ```
   or install DVWA on a Linux VM.
6. Take a **snapshot** of every VM in a clean state.
7. Confirm connectivity:
   ```bash
   ip a
   ping -c 3 192.168.56.101
   ```

## Install Tools on Kali

```bash
sudo apt update
sudo apt install -y nmap wireshark zaproxy theharvester whatweb smbclient
# Burp Suite Community is preinstalled on Kali, or download from portswigger.net
```

## Safety Checklist

- [ ] Target VMs use host-only networking only
- [ ] No bridged adapter on vulnerable VMs
- [ ] Snapshots taken before testing
- [ ] Scope limited to `192.168.56.0/24`
- [ ] Outputs saved to `scans/`
- [ ] Vulnerable VMs deleted or powered off after use

## Permitted Public Practice Target

The Nmap project allows light scanning of `scanme.nmap.org`. Respect its fair-use rules: no aggressive or repeated scans.
