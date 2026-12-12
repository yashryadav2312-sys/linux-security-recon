#!/usr/bin/env bash
# recon_lab.sh - basic reconnaissance wrapper for LAB targets only.
# Usage: ./scripts/recon_lab.sh <target-ip-or-hostname> [output-dir]
# Refuses to run against public IP addresses unless ALLOW_PUBLIC=yes is set
# (only for hosts you own or are explicitly authorized to test).

set -euo pipefail

TARGET="${1:-}"
OUTDIR="${2:-scans}"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <target> [output-dir]" >&2
  exit 1
fi

for tool in nmap dig; do
  command -v "$tool" >/dev/null 2>&1 || { echo "Missing tool: $tool" >&2; exit 1; }
done

is_private() {
  [[ "$1" =~ ^10\. ]] || [[ "$1" =~ ^192\.168\. ]] || [[ "$1" =~ ^172\.(1[6-9]|2[0-9]|3[01])\. ]] || [[ "$1" =~ ^127\. ]]
}

RESOLVED="$TARGET"
if ! [[ "$TARGET" =~ ^[0-9.]+$ ]]; then
  RESOLVED="$(dig +short "$TARGET" | grep -E '^[0-9.]+$' | head -n1 || true)"
  [[ -z "$RESOLVED" ]] && { echo "Could not resolve $TARGET" >&2; exit 1; }
fi

if ! is_private "$RESOLVED" && [[ "${ALLOW_PUBLIC:-no}" != "yes" ]]; then
  echo "[!] $RESOLVED is not a private/lab address. Aborting." >&2
  echo "    Set ALLOW_PUBLIC=yes only if you own or are authorized to test it." >&2
  exit 1
fi

STAMP="$(date +%Y%m%d_%H%M%S)"
DIR="$OUTDIR/${TARGET//\//_}_$STAMP"
mkdir -p "$DIR"
LOG="$DIR/summary.txt"

{
  echo "Recon summary for $TARGET ($RESOLVED)"
  echo "Started: $(date)"
  echo "Operator: $(whoami)"
  echo
} | tee "$LOG"

echo "[1/4] Host discovery / reachability"
nmap -sn "$RESOLVED" -oN "$DIR/01_host_discovery.txt" | tee -a "$LOG"

echo "[2/4] Top-1000 TCP port scan"
nmap -T4 "$RESOLVED" -oN "$DIR/02_ports.txt" | tee -a "$LOG"

echo "[3/4] Service/version detection"
nmap -sV -T4 "$RESOLVED" -oA "$DIR/03_services" | tee -a "$LOG"

echo "[4/4] DNS information (if hostname)"
if ! [[ "$TARGET" =~ ^[0-9.]+$ ]]; then
  for r in A MX NS TXT; do
    echo "--- $r ---" | tee -a "$DIR/04_dns.txt"
    dig +short "$TARGET" "$r" | tee -a "$DIR/04_dns.txt"
  done
else
  echo "Target is an IP; skipping DNS record queries." | tee -a "$DIR/04_dns.txt"
fi

echo
echo "Finished: $(date)" | tee -a "$LOG"
echo "Results saved in $DIR"
