#!/usr/bin/env bash
# VM-1: START CORE sesuai urutan dependensi resmi Open5GS
# Pakai SETELAH instalasi & konfigurasi YAML selesai (install_open5gs.sh + configs/)
set -uo pipefail
NF=(mongodb nrf ausf udm udr smf amf)
echo "== Start urutan dependensi =="
for s in "${NF[@]}"; do
  svc="open5gs-$s"; [ "$s" = "mongodb" ] && svc="mongodb"
  echo "-> $svc"
  sudo systemctl restart "$svc"
  case "$s" in mongodb|nrf) sleep 3;; *) sleep 2;; esac
done
sleep 2
echo; echo "== STATUS RINGKAS =="
FAIL=0
for s in "${NF[@]}"; do
  svc="open5gs-$s"; [ "$s" = "mongodb" ] && svc="mongodb"
  st=$(systemctl is-active "$svc")
  printf "%-18s %s\\n" "$svc" "$st"
  [ "$st" = "active" ] || FAIL=1
done
echo "== PORT LISTENING =="
sudo ss -tulnp | grep -E ":(38412|7777|7778|7779|7780|7781|27017)\\b" || echo "(cek yaml!)"
exit $FAIL
