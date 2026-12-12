#!/usr/bin/env bash
# VM-2: Setup lengkap UPF Open5GS + gtp5g + ogstun + NAT — Ubuntu 22.04
# Koreksi riset (Agustus 2026) mengikuti dokumentasi resmi open5gs.org:
#   * NAT rule resmi: POSTROUTING -s 10.45.0.0/16 ! -o ogstun -j MASQUERADE
#   * INPUT chain harus accept dari ogstun
#   * ogstun dibuat permanen via systemd-networkd
set -euo pipefail

echo "=== [1/6] Install Open5GS (PPA) ==="
sudo apt update && sudo apt install -y gnupg curl software-properties-common
sudo add-apt-repository -y ppa:open5gs/latest
sudo apt update && sudo apt install -y open5gs

echo "=== [2/6] Kernel module gtp5g (butuh headers kernel) ==="
sudo apt install -y gcc g++ cmake autoconf libtool pkg-config libmnl-dev libyaml-dev \
  dkms linux-headers-$(uname -r)
cd /tmp && rm -rf gtp5g
# NB: repo open5gs/gtp5g sudah tidak ada (404) — upstream aktif sekarang free5gc/gtp5g
git clone https://github.com/free5gc/gtp5g.git && cd gtp5g
GTP5G_VERSION=$(git describe --tags --always | sed 's/^v//')
sudo rm -rf "/usr/src/gtp5g-${GTP5G_VERSION}"
sudo cp -r . "/usr/src/gtp5g-${GTP5G_VERSION}"
sudo dkms add -m gtp5g -v "${GTP5G_VERSION}"
sudo dkms build -m gtp5g -v "${GTP5G_VERSION}"
sudo dkms install -m gtp5g -v "${GTP5G_VERSION}"
# via dkms (bukan make install manual) supaya modul auto-rebuild saat kernel upgrade —
# penting utk target V8 (availability 72 jam)

echo "=== [3/6] Interface ogstun PERMANEN (systemd-networkd) ==="
sudo sh -c 'cat << EOF > /etc/systemd/network/99-open5gs.netdev
[NetDev]
Name=ogstun
Kind=tun
MTU=1400
EOF'
sudo sh -c 'cat << EOF > /etc/systemd/network/99-open5gs.network
[Match]
Name=ogstun
[Network]
Address=10.45.0.1/16
EOF'
sudo systemctl enable systemd-networkd
sudo systemctl restart systemd-networkd

echo "=== [4/6] IP forwarding permanen ==="
echo 'net.ipv4.ip_forward=1' | sudo tee /etc/sysctl.d/99-open5gs-forward.conf
sudo sysctl -p /etc/sysctl.d/99-open5gs-forward.conf

echo "=== [5/6] NAT (pola RESMI open5gs) ==="
read -rp "Interface uplink internet VM-2 (mis. eth0): " WAN_IF
sudo iptables -t nat -A POSTROUTING -s 10.45.0.0/16 ! -o ogstun -o "$WAN_IF" -j MASQUERADE
sudo iptables -I FORWARD -i ogstun -j ACCEPT
sudo iptables -I FORWARD -o ogstun -j ACCEPT
sudo iptables -I INPUT -i ogstun -j ACCEPT
sudo DEBIAN_FRONTEND=noninteractive apt install -y iptables-persistent
sudo iptables-save | sudo tee /etc/iptables/rules.v4 >/dev/null

echo "=== [6/6] Config UPF & start ==="
echo "-> Salin configs/upf.yaml ke /etc/open5gs/upf.yaml, sesuaikan IP, lalu:"
echo "   sudo systemctl restart open5gs-upf"
sleep 1
systemctl status open5gs-upf --no-pager | head -5 || true
ip addr show ogstun || true
sudo ss -ulnp | grep -E "8805|2152" || echo "(port belum listen? upf.yaml belum diedit/service gagal -> cek journalctl -u open5gs-upf)"
