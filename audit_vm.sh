#!/usr/bin/env bash
# AUDIT VM — jalankan di TIAP VM hari pertama akses server. Output = bukti B-200/B-300.
set -uo pipefail
OUT="audit_$(hostname)_$(date +%Y%m%d_%H%M%S).txt"
{
echo "######## AUDIT $(hostname) @$(date) ########"
echo "--- OS / kernel ---"; cat /etc/os-release | head -2; uname -r
echo "--- CPU/RAM/Disk ---"; lscpu | grep -E "^CPU\(s\)|Model name|MHz"; free -h; df -h /; lsblk
echo "--- Virtualisasi ---"; systemd-detect-virt; lscpu | grep -i virtualization || true
echo "--- Jaringan ---"; ip -br a; echo; ip route; echo; cat /etc/resolv.conf
echo "--- Route ke internet ---"; ip route get 8.8.8.8 2>/dev/null || echo "no-route"
echo "--- Ping antar node ---"
for h in 192.168.133.2 192.168.134.2 192.168.135.2; do
  [ "$h" != "$(hostname -I | awk '{print $1}')" ] && { ping -c2 -W1 $h >/dev/null 2>&1 && echo "$h OK" || echo "$h GAGAL"; }
done
echo "--- Ping internet ---"; ping -c3 -W2 8.8.8.8 && echo INTERNET_OK || echo INTERNET_GAGAL
echo "--- DNS ---"; getent hosts google.com || echo "DNS gagal"
echo "--- Port terpakai (potensi konflik 38412/2152/8805/27017) ---"
sudo ss -tulnp | grep -E ":(38412|2152|8805|27017)\b" || echo "semua port target bebas"
echo "--- Firewall ---"; sudo ufw status verbose 2>/dev/null || echo "ufw tidak aktif/tidak ada"
echo "--- Service running ---"; systemctl list-units --type=service --state=running --no-pager | head -30
echo "--- Kernel headers tersedia? (utk gtp5g) ---"
dpkg -l | grep -q "linux-headers-$(uname -r)" && echo "headers OK" || echo "PERLU install linux-headers-$(uname -r)"
echo "--- USB devices (VM-3: cari Ettus/FX3) ---"; lsusb | grep -iE "ettus|fx3|2500" || echo "tidak ada USRP terlihat"
'echo "--- EGRESS utk Tailscale (day-1 decision) ---"
curl -s -o /dev/null -w "controlplane.tailscale.com HTTP %{http_code}\\n" --max-time 6 https://controlplane.tailscale.com || echo "TIDAK ADA egress HTTPS -> skenario C (bastion/on-site)"
echo "--- NTP/clock sync ---"; timedatectl | head -6'
} | tee "$OUT"
echo "== Selesai. Simpan file: $OUT =="
