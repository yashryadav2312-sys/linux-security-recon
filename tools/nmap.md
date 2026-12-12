# Nmap Cheat Sheet

Run only against lab targets or hosts you are authorized to scan.

## Core Scans

| Goal | Command |
|---|---|
| Host discovery (no ports) | `nmap -sn 192.168.56.0/24` |
| Default scan (top 1000 TCP) | `nmap 192.168.56.101` |
| All ports | `nmap -p- 192.168.56.101` |
| Specific ports | `nmap -p 22,80,443 192.168.56.101` |
| Service/version detection | `nmap -sV 192.168.56.101` |
| OS detection (needs root) | `sudo nmap -O 192.168.56.101` |
| Default scripts + version + OS | `sudo nmap -A 192.168.56.101` |
| UDP scan (slow) | `sudo nmap -sU --top-ports 50 192.168.56.101` |
| SYN (stealth) scan | `sudo nmap -sS 192.168.56.101` |
| TCP connect scan | `nmap -sT 192.168.56.101` |
| Skip host discovery | `nmap -Pn 192.168.56.101` |

## Output Options

```bash
nmap -sV -oN scans/target.txt 192.168.56.101      # normal
nmap -sV -oX scans/target.xml 192.168.56.101      # XML
nmap -sV -oA scans/target 192.168.56.101          # all formats
```

## Timing

| Flag | Meaning |
|---|---|
| `-T0` to `-T2` | Slow, quieter |
| `-T3` | Default |
| `-T4` | Faster, fine for labs |
| `-T5` | Very aggressive, can be unreliable |

## Nmap Scripting Engine (NSE)

```bash
nmap --script=default 192.168.56.101
nmap --script=http-enum -p 80 192.168.56.101
nmap --script=ftp-anon -p 21 192.168.56.101
nmap --script=vuln 192.168.56.101           # noisy, lab only
nmap --script-help http-title
```

## Port States

| State | Meaning |
|---|---|
| open | Service accepting connections |
| closed | Reachable, nothing listening |
| filtered | Firewall or filter blocking probes |
| open\|filtered | Cannot tell (common with UDP) |

## Lab Exercises

1. Discover live hosts in your lab subnet and record their IPs.
2. Scan the Metasploitable VM with `-sV` and list every open port with service and version.
3. Compare a SYN scan (`-sS`) and a connect scan (`-sT`) in Wireshark. What differs?
4. Save results in all formats and open the XML in a browser.
5. For three services, note why each would be risky if exposed to the internet.
