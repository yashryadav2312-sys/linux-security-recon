# OWASP ZAP Guide

Use only against lab web apps or apps you are authorized to test.

## Setup

```bash
sudo apt install -y zaproxy
zaproxy &
```

Choose "Persist session" if you want to save the session for your report.

## Quick Scan

1. Open **Automated Scan**.
2. Enter the target URL (e.g. `http://192.168.56.102:3000`).
3. Click **Attack**. ZAP spiders the site, then runs an active scan.
4. Review the **Alerts** tab.

## Manual Explore

1. Configure your browser proxy to ZAP (default `127.0.0.1:8080`, change if Burp is also running, e.g. ZAP on 8081).
2. Browse the app manually so ZAP records requests.
3. Right-click a node in the Sites tree > **Attack > Spider** or **Active Scan**.

## Scan Types

| Type | Behaviour | Risk |
|---|---|---|
| Passive scan | Analyses traffic only, no extra requests | Safe |
| Spider | Crawls links to map the app | Low |
| AJAX spider | Crawls JavaScript-heavy apps | Low |
| Active scan | Sends attack payloads | Can modify data, lab only |

## Reading Alerts

| Risk level | Meaning |
|---|---|
| High | Likely serious flaw (e.g. SQL injection) |
| Medium | Notable weakness (e.g. missing anti-CSRF token) |
| Low | Minor issue (e.g. cookie flags) |
| Informational | Observations |

Each alert gives: URL, parameter, evidence, description and solution. Check for false positives before reporting.

## Command-line Baseline Scan (Docker)

```bash
docker run --rm -v $(pwd)/scans:/zap/wrk:rw -t ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t http://192.168.56.102:3000 -r zap_report.html
```

## Burp vs ZAP

| Feature | Burp Suite Community | OWASP ZAP |
|---|---|---|
| Licence | Free edition limited | Fully free, open source |
| Automated scanner | Not in Community | Included |
| Manual testing | Excellent (Repeater) | Good |
| Automation/CI | Paid tiers | Strong (baseline, API scans) |

## Lab Exercises

1. Run an automated scan on Juice Shop and export an HTML report.
2. Pick one Medium or High alert, explain it and recommend a fix.
3. Compare ZAP's findings with Burp's manual observations.
