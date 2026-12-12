#!/usr/bin/env bash
# VM-3: dependency build srsRAN Project + UHD — Ubuntu 22.04
set -euo pipefail
sudo apt update && sudo apt upgrade -y
sudo apt install -y build-essential git wget curl cmake pkg-config \
  libfftw3-dev libmbedtls-dev libboost-all-dev libusb-1.0-0-dev libsctp-dev \
  libgtest-dev libyaml-cpp-dev libspdlog-dev libzstd-dev \
  uhd-host libuhd-dev linux-headers-$(uname -r)

# FPGA images USRP — WAJIB, bisa 10-15 menit, JANGAN cabut USB saat proses!
sudo /usr/lib/uhd/utils/uhd_images_downloader.py

# Sanity check streaming (ganti rate sesuai config; 23.04 Msps utk BW20)
/usr/lib/uhd/examples/benchmark_rate --args type=b200 --rx_rate 23.04e6 --tx_rate 23.04e6 | tee ~/benchmark_rate.log
echo "== HARUS: 0 dropped samples / 0 overruns / 0 underruns =="
echo "== Kalau banyak 'O'/'U' atau overruns: masalah USB controller/CPU -> catat utk troubleshooting =="

# Verifikasi hardware — catat output utk laporan (B-300)
uhd_usrp_probe | tee ~/usrp_probe_$(date +%s).log
echo "== CATAT PENTING: model board & jumlah channel =="
echo "   B200mini/B205mini = 1 TX 1 RX (SISO!) | B210 = 2 TX 2 RX (MIMO 2x2)"
