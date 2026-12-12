#!/usr/bin/env bash
# V1 — WAKTU KONEKSI (<5 dtk): ukur T0 start UE -> muncul pesan sukses di log gNB
GNB_LOG="${1:-/tmp/gnb.log}"
SUCCESS="${2:-Connected|established|attached}"
echo "Matikan UE dulu. Tekan ENTER saat siap..."; read
: > /tmp/v1_results.csv
for i in $(seq 1 10); do
  tail -f "$GNB_LOG" | grep -iE --line-buffered "$SUCCESS" > /tmp/hit.txt &
  HPID=$!
  T0=$(date +%s.%N)
  # >>> JALANKAN START UE DI SINI (manual atau uncomment):
  # sudo ./nr-ue -c open5gs-ue.yml &
  while [ ! -s /tmp/hit.txt ]; do sleep 0.05; done
  kill $HPID 2>/dev/null; rm -f /tmp/hit.txt
  T1=$(date +%s.%N)
  echo "iter_$i,$(echo "$T1-$T0"|bc)" >> /tmp/v1_results.csv
  echo "iter $i selesai. Matikan & nyalakan lagi UE untuk iterasi berikutnya."
done
awk -F, '{s+=$2; if($2<5)ok++} END{printf "Rata-rata: %.2f s | PASS: %d/%d\n", s/NR, ok, NR}' /tmp/v1_results.csv
# Kriteria: >=8 dari 10 iterasi <5 detik
