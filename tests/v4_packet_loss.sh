#!/usr/bin/env bash
# V4 - PACKET LOSS (<0.1%): 10.000 ping dari UE
UE_IF="${1:-uesimtun0}"
TARGET="${2:-8.8.8.8}"
ping -I "$UE_IF" -c 10000 -i 0.05 "$TARGET" > ~/v4_ping.txt
tail -2 ~/v4_ping.txt
python3 "$(dirname "$0")/parse_p99.py" ~/v4_ping.txt | head -2
