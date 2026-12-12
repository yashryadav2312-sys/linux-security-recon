# 02. Reconnaissance

Reconnaissance is the information-gathering phase that maps a target's footprint before any testing. Always confirm **scope and written permission** first.

## Passive vs Active

| Aspect | Passive recon | Active recon |
|---|---|---|
| Interaction with target | None or indirect (public sources) | Direct (packets sent to target) |
| Detectability | Very low | Can be logged or trigger IDS/IPS |
| Examples | WHOIS, DNS records, certificate transparency, search engines, public repos | Ping sweeps, port scans, banner grabbing, web crawling |
| Tools | whois, dig, crt.sh, theHarvester, Shodan | Nmap, Nikto, ZAP spider, Burp |
| Permission needed | Generally public data, still stay ethical | **Always** |

## Passive Recon Techniques

### WHOIS and Domain Info

```bash
whois example.com
```

Look for registrar, creation/expiry dates, name servers and contact details (often privacy-protected).

### DNS Gathering

```bash
dig example.com A
dig example.com MX
dig example.com NS
dig example.com TXT
dig example.com ANY +noall +answer
nslookup -type=mx example.com
host -t ns example.com
```

| Record | Why it matters |
|---|---|
| A / AAAA | IP addresses of hosts |
| MX | Mail infrastructure |
| NS | Authoritative name servers |
| TXT | SPF, DKIM and verification strings that reveal services in use |
| CNAME | Third-party services and aliases |

### Subdomain Discovery (passive)

- Certificate transparency logs: https://crt.sh/?q=%25.example.com
- Search engines: `site:example.com -www`
- Tools: `theHarvester -d example.com -b crtsh`

### Other Open Sources (OSINT)

- Search-engine operators (`site:`, `filetype:`, `inurl:`)
- Public code repositories (leaked keys or config by mistake)
- Job postings (technology stack hints)
- Shodan / Censys (indexed internet-facing services)
- Wayback Machine (older versions of a site)

> **Zone transfers:** `dig axfr example.com @ns1.example.com` tests for a misconfigured name server. Run it only against domains you own or are authorized to test.

## Active Recon Techniques

```bash
ping -c 4 192.168.56.101                 # host reachable?
nmap -sn 192.168.56.0/24                 # host discovery
nmap -sV 192.168.56.101                  # service/version detection
nc -nv 192.168.56.101 22                 # banner grabbing
curl -I http://192.168.56.101            # HTTP headers
whatweb http://192.168.56.101            # web technology fingerprint
```

## Network Enumeration

Enumeration extracts detailed information from discovered services.

| Service | Port | Enumeration ideas (lab targets) |
|---|---|---|
| FTP | 21 | Check anonymous login, banner version |
| SSH | 22 | Banner, supported auth methods |
| SMTP | 25 | Banner, supported commands |
| DNS | 53 | Record queries, zone-transfer test on own domain |
| HTTP/HTTPS | 80/443 | Headers, directories, technologies, robots.txt |
| SMB | 139/445 | `smbclient -L //IP -N`, share listing |
| SNMP | 161/udp | Community strings (lab only) |

```bash
nmap --script=banner,http-title,http-headers 192.168.56.101 -p 21,22,80
smbclient -L //192.168.56.101 -N
```

## Recon Methodology

```mermaid
flowchart TD
    S[Scope & authorization] --> P[Passive: WHOIS, DNS, OSINT]
    P --> H[Host discovery]
    H --> PS[Port & service scan]
    PS --> E[Service enumeration]
    E --> V[Identify weaknesses: version, config]
    V --> R[Report]
```

## What to Record

- Target, date/time, tool and exact command used
- Raw output saved under `scans/`
- Key observations: open ports, versions, technologies
- Possible risks and recommended mitigations
