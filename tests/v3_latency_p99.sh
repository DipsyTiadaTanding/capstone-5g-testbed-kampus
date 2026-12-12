#!/usr/bin/env bash
# V3 — LATENSI P99 (<10 ms): ping 1000 paket dari UE ke gateway UPF
UE_IF="${1:-uesimtun0}"
GW="${2:-8.8.8.8}"   # atau 10.45.0.1
ping -I "$UE_IF" -c 1000 -i 0.1 "$GW" > ~/v3_ping.txt
python3 "$(dirname "$0")/parse_p99.py" ~/v3_ping.txt
