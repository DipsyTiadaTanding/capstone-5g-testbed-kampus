#!/usr/bin/env bash
# V8 — AVAILABILITY 72 JAM (>=99.9%): ping tiap 60 dtk + health check service
# Koreksi vs dokumen dosen: pakai awk (tidak butuh bc), plus cek service UPF/core.
GATEWAY="${1:-8.8.8.8}"
INTERVAL=60
DURATION=$((72*60))   # iterasi x interval = 72 jam
LOG="/tmp/availability_$(date +%Y%m%d_%H%M%S).log"
echo "Availability Monitoring Started: $(date)" > "$LOG"
up=0; down=0; start=$(date +%s)
for ((i=0; i<DURATION; i++)); do
  ts=$(date "+%F %T")
  if ping -c1 -W2 "$GATEWAY" >/dev/null 2>&1; then st=UP; up=$((up+1)); else st=DOWN; down=$((down+1)); fi
  echo "[$ts] $st (UP:$up DOWN:$down)" >> "$LOG"
  if [ $((i%60)) -eq 0 ]; then
    systemctl is-active --quiet open5gs-upf || echo "[$ts] WARN open5gs-upf down!" >> "$LOG"
  fi
  sleep "$INTERVAL"
done
total=$((up+down))
pct=$(awk -v u=$up -v t=$total 'BEGIN{printf "%.4f", u*100/t}')
echo "FINAL: pings=$total up=$up down=$down uptime=${pct}% downtime=$((down*60))s" >> "$LOG"
awk -v p="$pct" 'BEGIN{print (p<99.9)?"[ALERT] Uptime <99.9%!":"V8 PASS"}'
cat "$LOG" | tail -5
