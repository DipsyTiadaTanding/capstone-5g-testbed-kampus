#!/usr/bin/env bash
# KUMPULKAN BUKTI B-300/B-400 dari VM manapun: ./collect_evidence.sh <label>
set -uo pipefail
LABEL="${1:-manual}"
OUT="$HOME/evidence_${LABEL}_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUT"
{ hostnamectl; echo; ip -br a; echo; ip route; } > "$OUT/netinfo.txt" 2>&1
systemctl list-units "open5gs*" --no-pager > "$OUT/services.txt" 2>&1
systemctl is-active mongodb >> "$OUT/services.txt" 2>&1 || true
sudo ss -tulnp > "$OUT/ports.txt" 2>&1
sudo iptables-save > "$OUT/iptables.v4" 2>&1
cp -v /var/log/open5gs/*.log "$OUT/" 2>/dev/null || true
tail -300 /tmp/gnb*.log > "$OUT/gnb_tail.txt" 2>/dev/null || true
tailscale status > "$OUT/tailscale.txt" 2>&1 || true
mongosh --quiet mongodb://localhost:27017/open5gs --eval "db.subscribers.find({},{imsi:1}).forEach(printjson)" > "$OUT/subscribers.json" 2>/dev/null || true
tar czf "$OUT.tar.gz" -C "$(dirname "$OUT")" "$(basename "$OUT")"
echo "BUKTI TERKUMPUL: $OUT.tar.gz  (unduh via scp utk lampiran laporan)"
