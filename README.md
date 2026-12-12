# Linux, Security Tools & Reconnaissance

Learning repository for the **Linux, Security Tools & Reconnaissance** module: Linux fundamentals, passive vs active reconnaissance, essential security tools (Nmap, Wireshark, Burp Suite, OWASP ZAP) and a controlled reconnaissance lab.

> **Ethics notice:** Everything here is for learning in an isolated lab or on systems you own or have written permission to test. Never scan or probe third-party systems without authorization.

**Author:** Yash, S.E. Electronics & Telecommunication, Shree L. R. Tiwari College of Engineering

## Objectives

1. Learn Linux fundamentals: files, directories, permissions, users, groups, processes and security basics.
2. Understand passive vs active reconnaissance, DNS/domain information gathering and network enumeration.
3. Use essential security tools: Nmap, Wireshark, Burp Suite and OWASP ZAP.
4. Build a controlled reconnaissance lab to discover, analyse and document findings safely.

## Repository Structure

| Path | Contents |
|---|---|
| `docs/01-linux-fundamentals.md` | Filesystem, permissions, users, processes, security basics |
| `docs/02-reconnaissance.md` | Passive vs active recon, DNS and domain gathering, enumeration |
| `docs/03-lab-setup.md` | Building the isolated recon lab |
| `tools/nmap.md` | Nmap cheat sheet and lab exercises |
| `tools/wireshark.md` | Wireshark filters and capture exercises |
| `tools/burp-suite.md` | Burp Suite workflow |
| `tools/owasp-zap.md` | OWASP ZAP workflow |
| `scripts/recon_lab.sh` | Safe wrapper that runs basic recon on lab targets only |
| `reports/findings-template.md` | Template for documenting findings |

## Recon Workflow

```mermaid
flowchart LR
    A[Define scope & permission] --> B[Passive recon]
    B --> C[Active recon]
    C --> D[Enumeration]
    D --> E[Analyse findings]
    E --> F[Document & report]
```

## Lab Architecture

```mermaid
flowchart TB
    H[Host PC: VirtualBox / VMware] --> N((Host-only network 192.168.56.0/24))
    N --> K[Kali Linux: analyst machine]
    N --> T1[Metasploitable 2: vulnerable target]
    N --> T2[OWASP Juice Shop / DVWA: web target]
```

## Quick Start

```bash
git clone https://github.com/yashryadav2312-sys/linux-security-recon.git
cd linux-security-recon
chmod +x scripts/recon_lab.sh
./scripts/recon_lab.sh 192.168.56.101      # lab targets only
```

## Tools Covered

| Tool | Purpose | Type |
|---|---|---|
| Nmap | Host, port and service discovery | Active |
| Wireshark | Packet capture and protocol analysis | Passive (sniffing) |
| Burp Suite | Intercepting proxy for web testing | Active |
| OWASP ZAP | Web vulnerability scanning | Active |
| whois / dig / nslookup | Domain and DNS information | Passive / light active |

## Progress Checklist

- [ ] Linux commands practised (permissions, users, processes)
- [ ] Passive recon on a domain I own or a permitted practice target
- [ ] Lab built and snapshot taken
- [ ] Nmap scans saved to `scans/`
- [ ] Wireshark capture analysed
- [ ] Burp Suite and ZAP run against a lab web app
- [ ] Findings report completed
- [ ] LinkedIn post published

## Learning Outcomes

- Navigate and secure a Linux system using permissions and least privilege.
- Explain and perform passive and active reconnaissance responsibly.
- Use Nmap, Wireshark, Burp Suite and ZAP to map and assess a lab environment.
- Document technical findings clearly and professionally.

## References

- Nmap Reference Guide: https://nmap.org/book/man.html
- Wireshark User Guide: https://www.wireshark.org/docs/
- PortSwigger Web Security Academy: https://portswigger.net/web-security
- OWASP ZAP Docs: https://www.zaproxy.org/docs/
