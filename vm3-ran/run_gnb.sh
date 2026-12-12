#!/usr/bin/env bash
# VM-3: JALANKAN gNB dgn logging rapi. Opsional: CPUSET="4,5,6,7" ./run_gnb.sh
set -uo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
CFG="${1:-$DIR/configs/gnb_sa_band78_20mhz.yaml}"
BIN="$(command -v gnb || command -v srsgnb || true)"
[ -z "$BIN" ] && { echo "binary gnb tidak ditemukan - build dulu (build_srsran.sh)"; exit 1; }
LOG="/tmp/gnb_run_$(date +%Y%m%d_%H%M%S).log"
CMD="$BIN -c $CFG"
[ -n "${CPUSET:-}" ] && CMD="taskset -c $CPUSET $CMD"
echo "== Menjalankan: sudo $CMD  (log: $LOG) =="
echo "Stop: Ctrl+C.  Verifikasi setelah jalan: $DIR/verify_ran.sh $LOG"
sudo $CMD 2>&1 | tee "$LOG"
