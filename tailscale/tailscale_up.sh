#!/usr/bin/env bash
# TAILSCALE SUBNET ROUTER — jalankan di SATU VM (mis. VM-1) SETELAH IZIN DOSEN/ADMIN
# Sebelum menjalankan: pastikan IP subnet aktual benar! (ip -br a)
set -euo pipefail

SUBNETS="${SUBNETS:-192.168.133.0/24,192.168.134.0/24,192.168.135.0/24,192.168.140.0/24}"

echo "== [1/5] Install Tailscale =="
curl -fsSL https://tailscale.com/install.sh | sh

echo "== [2/5] IP forwarding =="
echo 'net.ipv4.ip_forward = 1' | sudo tee /etc/sysctl.d/99-tailscale.conf >/dev/null
sudo sysctl -p /etc/sysctl.d/99-tailscale.conf

echo "== [3/5] Advertise routes: $SUBNETS =="
sudo tailscale set --advertise-routes="$SUBNETS"

echo "== [4/5] Login =="
echo ">>> BUKA URL BERIKUT DI BROWSER LAPTOP KAMU UNTUK LOGIN:"
sudo tailscale login || true

echo "== [5/5] Status =="
tailscale status || true
tailscale ip -4 || true
cat <<'NOTE'

LANGKAH LANJUTAN (di admin console https://login.tailscale.com):
  1. Machines -> vm ini (badge Subnets) -> Edit route settings -> APPROVE keempat subnet -> Save
  2. Machines -> ... -> Disable key expiry
  3. Di laptop: install Tailscale, login akun sama, lalu tes: ssh admin@192.168.133.2
CATATAN: gunakan --accept-dns=false bila tidak ingin DNS server berubah:
  sudo tailscale set --accept-dns=false
NOTE
