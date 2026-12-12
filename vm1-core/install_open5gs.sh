#!/usr/bin/env bash
# VM-1 (CORE): Install Open5GS + MongoDB + WebUI — Ubuntu 22.04
# Sumber: open5gs.org quickstart, disesuaikan. Jalankan dengan sudo.
set -euo pipefail

sudo apt update && sudo apt install -y gnupg curl software-properties-common python3-launchpadlib

# 1) Open5GS PPA
sudo add-apt-repository -y ppa:open5gs/latest

# 2) MongoDB 8.0 repo
curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc | \
  sudo gpg -o /usr/share/keyrings/mongodb-server-8.0.gpg --dearmor
echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/8.0 multiverse" | \
  sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list

sudo apt update
sudo apt install -y open5gs mongodb-org

# 3) Database
sudo systemctl enable --now mongodb

# 4) (Opsional, sangat disarankan) WebUI untuk provisioning subscriber dengan benar
curl -fsSL https://open5gs.org/open5gs/assets/webui/install | sudo -E bash -

echo "=== SELESAI. Verifikasi: ==="
systemctl status mongodb --no-pager | head -3
dpkg -l | grep open5gs | head -20
echo "Lanjut: salin configs/*.yaml ke /etc/open5gs/ (backup dulu aslinya!)"
