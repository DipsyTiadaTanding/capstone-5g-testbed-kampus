#!/usr/bin/env bash
# VM-3: VERIFIKASI gNB — pemakaian: ./verify_ran.sh [/tmp/gnb_run_....log]
LOG="${1:-/tmp/gnb.log}"
PASS=0; FAIL=0
chk(){ if eval "$2" >/dev/null 2>&1; then echo "PASS  $1"; PASS=$((PASS+1)); else echo "FAIL  $1"; FAIL=$((FAIL+1)); fi; }
pgrep -f "gnb -c|srsgnb" >/dev/null; chk "T1 proses gNB hidup" "pgrep -f 'gnb -c|srsgnb'"
[ -f "$LOG" ]; chk "T2 file log ada ($LOG)" "[ -f '$LOG' ]"
grep -qiE "connected.*(amf)|NG Setup successful|AMF" "$LOG"; chk "T3 terhubung AMF (NGAP)" "grep -qiE 'connected.*amf|ng setup|amf' '$LOG'"
O=$(grep -c "Radio went out of sync\\|underflow\\|overflow" "$LOG" 2>/dev/null || echo 0)
echo "      underrun/overflow entries = $O (0 ideal; sedikit ok)"
UE=$(grep -ciE "ue .*rrc|rrc.*connected|service request|registration" "$LOG" 2>/dev/null || echo 0)
echo "      indikasi aktivitas UE di log = $UE baris (butuh UE attach utk nilai riil)"
echo; echo "HASIL: PASS=$PASS FAIL=$FAIL"
[ $FAIL -eq 0 ]
