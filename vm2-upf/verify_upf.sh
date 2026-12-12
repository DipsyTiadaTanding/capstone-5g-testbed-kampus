#!/usr/bin/env bash
# VM-2: VERIFIKASI 7 TES UPF/NAT (PART4)
set -uo pipefail
PASS=0; FAIL=0
chk(){ if eval "$2" >/dev/null 2>&1; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; FAIL=$((FAIL+1)); fi; }

chk "T1 ip_forward = 1"            "[ \"\$(cat /proc/sys/net/ipv4/ip_forward)\" = 1 ]"
chk "T2 MASQUERADE utk 10.45/16"   "iptables-save -t nat | grep -q '10.45.0.0/16.*MASQUERADE'"
chk "T3 FORWARD accept ogstun"     "iptables-save | grep -q 'ogstun'"
chk "T4 open5gs-upf active"        "systemctl is-active open5gs-upf"
chk "T5 PFCP+GTPU listening"       "ss -uln | grep -q ':8805' && ss -uln | grep -q ':2152'"
IP=$(ip -4 -o addr show ogstun 2>/dev/null | grep -oE "10\\.45\\.0\\.1" | head -1)
chk "T6 ogstun punya 10.45.0.1"    "[ \"$IP\" = 10.45.0.1 ]"
lsmod | grep -q gtp5g; chk "T7 modul gtp5g loaded" "lsmod | grep -q gtp5g"

MTU=$(cat /sys/class/net/ogstun/mtu 2>/dev/null || echo 1500)
if [ "$MTU" -gt 1400 ]; then echo "WARN  ogstun MTU=$MTU (>1400 bisa bikin transfer besar macet via GTP-U -> set 1400)"; else echo "PASS  ogstun MTU=$MTU"; fi
echo; echo "HASIL: PASS=$PASS FAIL=$FAIL"
echo "Lanjutan manual: dari UE -> ping -I uesimtun0 8.8.8.8  (bukti akhir jalur data)"
[ $FAIL -eq 0 ]
