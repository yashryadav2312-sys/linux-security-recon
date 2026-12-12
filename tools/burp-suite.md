# Burp Suite Community Guide

Use only against lab web apps (Juice Shop, DVWA) or apps you are authorized to test.

## Setup

1. Launch Burp Suite (Temporary project, default settings).
2. **Proxy > Proxy settings:** listener on `127.0.0.1:8080`.
3. Open Burp's embedded browser (**Proxy > Intercept > Open browser**), which is preconfigured, or set your browser's proxy to `127.0.0.1:8080` and install Burp's CA certificate.
4. Browse to the lab target (e.g. `http://192.168.56.102:3000`).

## Main Tools

| Tool | Use |
|---|---|
| Proxy | Intercept, view and modify requests and responses |
| HTTP history | Log of all proxied traffic |
| Repeater | Resend and tweak a single request manually |
| Intruder | Automated payload testing (rate-limited in Community) |
| Decoder | Encode/decode Base64, URL, HTML, hex |
| Comparer | Diff two responses |
| Target > Site map | Structure of the application as discovered |

## Basic Workflow

```mermaid
flowchart LR
    B[Browser] --> P[Burp Proxy 127.0.0.1:8080]
    P --> T[Lab web app]
    T --> P
    P --> B
    P --> R[Repeater / Intruder]
```

1. Turn **Intercept on**, submit a login form and inspect the raw request.
2. Forward it, then send it to **Repeater** and change a parameter.
3. Compare the responses to see how the app handles unexpected input.
4. Review **Site map** for hidden paths and parameters.

## What to Look For

- Parameters that reflect input in the response
- Cookies without `HttpOnly`, `Secure` or `SameSite`
- Missing security headers (CSP, X-Frame-Options, HSTS)
- Verbose error messages and technology disclosure
- Predictable IDs in URLs (possible access-control issues)

## Lab Exercises

1. Capture a login request and identify the method, parameters and cookies.
2. Use Repeater to change a parameter and note the server's response.
3. List missing security headers in HTTP history responses.
4. Document one finding with request, response and screenshot.

Practice further with the free PortSwigger Web Security Academy labs.
