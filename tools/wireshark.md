# Wireshark Guide

## Capture Basics

1. Open Wireshark and select the lab interface (e.g. `eth0`, or the host-only adapter).
2. Click **Start capturing**, perform the activity, then stop.
3. Save as `.pcapng` (it is git-ignored by default).

Command-line capture:

```bash
sudo tcpdump -i eth0 -w scans/capture.pcap -c 200
```

## Display Filters

| Goal | Filter |
|---|---|
| One host | `ip.addr == 192.168.56.101` |
| Source / destination | `ip.src == 192.168.56.10`, `ip.dst == ...` |
| By protocol | `dns`, `http`, `tcp`, `udp`, `icmp`, `arp` |
| By port | `tcp.port == 80` |
| SYN packets only | `tcp.flags.syn == 1 && tcp.flags.ack == 0` |
| HTTP requests | `http.request` |
| HTTP POST | `http.request.method == "POST"` |
| DNS queries | `dns.flags.response == 0` |
| TCP retransmissions | `tcp.analysis.retransmission` |
| Exclude noise | `!(arp \|\| icmp \|\| dns)` |

Capture filters (set before capturing, BPF syntax): `host 192.168.56.101`, `port 80`, `tcp and not port 22`.

## Useful Features

- **Follow TCP Stream:** right-click a packet > Follow > TCP Stream.
- **Statistics > Conversations / Protocol Hierarchy:** who talks to whom and with what.
- **Export Objects > HTTP:** files transferred over HTTP.
- **Colouring rules:** quickly spot resets and errors.

## What to Observe

| Activity | Look for |
|---|---|
| `ping` | ICMP echo request/reply |
| `nslookup example.com` | DNS query and response, record types |
| Browse HTTP page | TCP handshake, GET request, readable content |
| Browse HTTPS page | TLS handshake, encrypted application data |
| `nmap -sS` | Many SYN packets, RST replies from closed ports |
| FTP login (lab) | Credentials visible in plaintext |

## Lab Exercises

1. Capture a TCP three-way handshake and annotate SYN, SYN-ACK, ACK.
2. Capture a DNS lookup and identify the query name, type and returned IP.
3. Log in to a lab HTTP form and show the credentials in clear text, then explain why HTTPS prevents this.
4. Run an Nmap SYN scan and identify the scan pattern in the capture.
5. Save screenshots to `screenshots/` for your lab record.
