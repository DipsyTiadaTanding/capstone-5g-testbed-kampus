#!/usr/bin/env bash
# VM-1: VERIFIKASI 5 TES CORE (PART3) -> lulus = core siap menerima gNB
set -uo pipefail
PASS=0; FAIL=0
chk(){ if eval "$2" >/dev/null 2>&1; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; FAIL=$((FAIL+1)); fi; }

# Test 1 semua layanan aktif
ALL=1; for s in mongodb open5gs-nrf open5gs-ausf open5gs-udm open5gs-udr open5gs-smf open5gs-amf; do
  [ "$(systemctl is-active $s)" = active ] || ALL=0
done
chk "T1 semua service active" "[ $ALL -eq 1 ]"

# Test 2 subscriber terdaftar
N=$(mongosh --quiet mongodb://localhost:27017/open5gs --eval "db.subscribers.countDocuments({})" 2>/dev/null | tr -d '[:space:]')
[ -z "$N" ] && N=$(mongo --quiet mongodb://localhost:27017/open5gs --eval "db.subscribers.count()" 2>/dev/null | tr -d '[:space:]')
echo "      subscriber count = ${N:-GAGAL-BACA}"; chk "T2 subscriber >= 1" "[ '${N:-0}' -ge 1 ]"

# Test 3 NRF API merespons
curl -s http://127.0.0.1:7777/ >/dev/null 2>&1; chk "T3 NRF API HTTP respons" "curl -s http://127.0.0.1:7777/ | grep -qi version"

# Test 4 tidak ada ERROR di log terakhir
ERR=$(grep -ci "error" /var/log/open5gs/amf.log 2>/dev/null || echo 0)
echo "      kata 'error' di amf.log = $ERR (review manual bila > 0)"

# Test 5 port kunci listening
P=$(sudo ss -tuln | grep -cE ":(38412|7777|7778) ")
chk "T5 port NGAP/SBI listening (>=3)" "[ ${P:-0} -ge 3 ]"

echo; echo "HASIL: PASS=$PASS FAIL=$FAIL"
[ $FAIL -eq 0 ]
