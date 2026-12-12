#!/usr/bin/env bash
# VM-2: iperf3 SERVER untuk tes V2 — jalankan di background, hasil JSON tersimpan
# Pemakaian: ./run_iperf_server.sh [bind_ip]  (default 0.0.0.0 = semua interface)
BIND="${1:-0.0.0.0}"
command -v iperf3 >/dev/null || sudo apt install -y iperf3
mkdir -p ~/iperf_logs
echo "iperf3 server bind=$BIND port 5201 — Ctrl+C untuk stop. Log: ~/iperf_logs/"
iperf3 -s -B "$BIND" --json | tee "~/iperf_logs/$(date +%s)_server.json" >/dev/null
