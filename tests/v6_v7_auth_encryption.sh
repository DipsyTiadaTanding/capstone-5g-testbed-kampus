#!/usr/bin/env bash
# V6 — AUTH SUCCESS RATE (target 100%): hitung sukses/gagal autentikasi di log Open5GS VM-1
LOGDIR=/var/log/open5gs
OK=$(grep -ciE "authentication.*(success)|5G-AKA.*success|Registration accept" $LOGDIR/amf.log 2>/dev/null || echo 0)
FAIL=$(grep -ciE "auth.*(fail|reject)|Authentication failure" $LOGDIR/amf.log $LOGDIR/ausf.log 2>/dev/null || echo 0)
echo "Auth OK=$OK FAIL=$FAIL"
[ "$FAIL" = "0" ] && [ "$OK" -gt 0 ] && echo "V6 PASS" || { echo "V6 CEK MANUAL"; grep -iE "auth|aka" $LOGDIR/amf.log | tail -20; }
# V7 — ENKRIPSI (bukti): capture di VM-1 lalu cek NAS tidak plaintext
# sudo tcpdump -i any -w ~/v7_capture.pcap port 38412 or port 2152 &
# Buka pcap di Wireshark -> filter ngap/nas: payload NAS harus terenkripsi (bukan teks IMSI jelas).
