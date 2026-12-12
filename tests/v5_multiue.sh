#!/usr/bin/env bash
# V5 - MULTI-UE (>=5 simultan) via UERANSIM jalur B
# Asumsi: 5 subscriber sudah ada di MongoDB (imsi ...011,020,030 + tambah 040,050)
# dan 5 file ue1..ue5.yaml dengan imsi/key/opc unik.
GNB_CFG="${1:-../config/open5gs-gnb.yml}"
sudo ./nr-gnb -c "$GNB_CFG" > /tmp/nrgnb.log 2>&1 &
echo "nr-gNB PID $!"
for i in 1 2 3 4 5; do
  sudo ./nr-ue -c ../config/open5gs-ue${i}.yml > /tmp/ue${i}.log 2>&1 &
  echo "ue$i started"
  sleep 2
done
sleep 15
echo "== Status attach =="
grep -l "Connection established\|IPv4" /tmp/ue*.log
for i in 1 2 3 4 5; do
  IP=$(ip -br addr show uesimtun$i 2>/dev/null | awk "{print \$3}")
  PING=$(ping -I uesimtun$i -c2 -W2 8.8.8.8 >/dev/null 2>&1 && echo OK || echo FAIL)
  echo "ue$i: if=uesimtun$i ip=${IP:-none} ping_internet=$PING"
done
echo "== Simpan output ini sebagai v5_multiue.csv bukti =="
