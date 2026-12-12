#!/usr/bin/env bash
# VM-3: Build srsRAN Project from source (30-45 menit)
set -euo pipefail
cd ~
[ -d srsRAN_Project ] || git clone https://github.com/srsran/srsRAN_Project.git
cd srsRAN_Project
git pull --ff-only || true
mkdir -p build && cd build
cmake ../ -DCMAKE_BUILD_TYPE=Release -DENABLE_UHD=ON -DENABLE_TESTS=OFF
make -j$(nproc) 2>&1 | tee ~/srsran_build_$(date +%s).log | tail -5
sudo make install
sudo ldconfig

# Binary resmi versi baru = "gnb" (bukan srsran_gnb seperti di dokumen dosen)
GNB_BIN=$(command -v gnb || command -v srsgnb || true)
echo "Binary gNB ditemukan: ${GNB_BIN:-TIDAK ADA — cek error build}"
"${GNB_BIN:-gnb}" --help 2>&1 | head -5 || true

# Contoh config resmi ikut ter-install / ada di repo — JADIKAN ACUAN:
ls ../configs/gnb_rf_b200_tdd_n78_20mhz.yml && echo "== Bandingkan config kita dgn file ini jika ada field error =="
