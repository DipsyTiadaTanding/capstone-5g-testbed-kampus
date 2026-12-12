#!/usr/bin/env bash
# V2 — THROUGHPUT (>100 Mbps target; lihat catatan risiko hardware di analisis)
## Sisi SERVER (VM-2):
#   iperf3 -s -B <IP_VM2> --json > server_v2.json &
## Sisi CLIENT (mesin UE, trafik keluar lewat interface UE):
#   iperf3 -c <IP_SERVER> -t 60 -B <IP_UE> -P 4 -R --json > client_v2.json
#   (-R = download ke arah UE; tanpa -R = upload. Jalankan keduanya.)
## Ringkasan hasil:
python3 - <<'EOF'
import json,sys
try:
    d=json.load(open("client_v2.json"))
    mbps=d["end"]["sum_received"]["bits_per_second"]/1e6
    print(f"Throughput DL rata-rata: {mbps:.1f} Mbps -> {'PASS' if mbps>=100 else 'FAIL'} (target >100)")
except Exception as e:
    print("Jalankan iperf3 dulu dengan --json lalu simpan sebagai client_v2.json:",e)
EOF
