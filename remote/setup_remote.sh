#!/usr/bin/env bash
# Laptop gNB (Ubuntu/Debian): cek spek dan siapkan SSH jarak jauh lewat Tailscale.
#   bash setup_remote.sh --cek   hanya cek spek, tidak mengubah apa pun
#   bash setup_remote.sh         pasang SSH + Tailscale, matikan tidur otomatis
set -euo pipefail

R="${CEK_ROOT:-}"   # hanya dipakai saat pengujian skrip

cek_spek() {
  local os cpu inti thread flag ram_kb usb3=tidak virt s kurang=()
  os=$(. "$R/etc/os-release" && echo "$PRETTY_NAME")
  cpu=$(LC_ALL=C lscpu | sed -n 's/^Model name:[[:space:]]*//p' | head -n1)
  inti=$(lscpu -p=CORE,SOCKET | grep -v '^#' | sort -u | wc -l)
  thread=$(nproc)
  flag=$(grep -owE 'sse4_1|avx2|avx512f' "$R/proc/cpuinfo" | sort -u | tr '\n' ' ' || true)
  ram_kb=$(awk '/^MemTotal/{print $2}' "$R/proc/meminfo")
  for s in "$R"/sys/bus/usb/devices/usb*/speed; do
    if [ -r "$s" ] && [ "$(cut -d. -f1 "$s")" -ge 5000 ]; then usb3=ya; fi
  done
  virt=$(systemd-detect-virt 2>/dev/null || true)

  echo "=== SPEK LAPTOP ==="
  echo "OS        : $os (kernel $(uname -r))"
  echo "CPU       : $cpu"
  echo "Inti      : $inti inti fisik, $thread thread"
  echo "Instruksi : ${flag:-tidak ada SSE4.1/AVX2}"
  echo "RAM       : $((ram_kb / 1024)) MB"
  echo "Disk /    : $(df -h / | awk 'NR==2{print $4 " kosong dari " $2}')"
  echo "USB 3.0   : $usb3"
  echo "Virtual   : ${virt:-tidak diketahui}"

  # Batas ini usulan tim, bukan syarat resmi (dokumentasi tidak menyebut angka).
  [ "$inti" -ge 4 ] || kurang+=("inti fisik kurang dari 4")
  [ "$thread" -ge 8 ] || kurang+=("thread kurang dari 8")
  case " $flag " in *" avx2 "*) ;; *) kurang+=("tidak mendukung AVX2") ;; esac
  [ "$ram_kb" -ge 7000000 ] || kurang+=("RAM kurang dari 8 GB")
  [ "$usb3" = ya ] || kurang+=("USB 3.0 tidak terdeteksi")
  case "$virt" in ""|none) ;; *) kurang+=("berjalan di mesin virtual ($virt)") ;; esac

  if [ ${#kurang[@]} -eq 0 ]; then
    echo "HASIL     : memenuhi usulan minimum (tetap harus diuji dengan USRP)"
  else
    echo "HASIL     : belum memenuhi:"
    printf '  - %s\n' "${kurang[@]}"
  fi
}

cek_jaringan() {
  echo "=== JARINGAN SETELAH REBOOT ==="
  if ! command -v nmcli >/dev/null; then
    echo "nmcli tidak ada. Pastikan jaringan tersambung otomatis tanpa login."
    return
  fi
  nmcli --escape no -g NAME connection show --active | while IFS= read -r c; do
    izin=$(nmcli -g connection.permissions connection show "$c" 2>/dev/null || true)
    psk=$(nmcli -g 802-11-wireless-security.psk-flags connection show "$c" 2>/dev/null || true)
    case "$psk" in ""|0*) psk="" ;; esac
    if [ -n "$izin$psk" ]; then
      echo "PERINGATAN: '$c' baru tersambung setelah login. Pakai kabel LAN, atau jadikan koneksi ini untuk semua user."
    else
      echo "OK: '$c'"
    fi
  done
}

pasang() {
  command -v apt-get >/dev/null || { echo "Skrip ini hanya untuk Ubuntu/Debian."; exit 1; }
  local user="${SUDO_USER:-$(id -un)}" ip

  echo ">> 1/4 SSH server"
  sudo apt-get update
  sudo apt-get install -y curl openssh-server
  sudo systemctl enable --now ssh

  echo ">> 2/4 Tailscale"
  command -v tailscale >/dev/null || curl -fsSL https://tailscale.com/install.sh | sh
  sudo systemctl enable --now tailscaled

  echo ">> 3/4 Login Tailscale (buka tautan yang muncul di HP atau laptop lain)"
  tailscale ip -4 >/dev/null 2>&1 || sudo tailscale up

  echo ">> 4/4 Matikan tidur otomatis dan abaikan layar ditutup"
  sudo systemctl mask sleep.target suspend.target hibernate.target hybrid-sleep.target
  sudo mkdir -p /etc/systemd/logind.conf.d
  printf '[Login]\nHandleLidSwitch=ignore\nHandleLidSwitchExternalPower=ignore\nHandleLidSwitchDocked=ignore\n' |
    sudo tee /etc/systemd/logind.conf.d/tutup-lid.conf >/dev/null

  ip=$(tailscale ip -4 | head -n1)
  echo
  cek_spek
  echo
  cek_jaringan
  cat <<EOF

=== SELESAI ===
Perintah untuk anggota tim:  ssh $user@$ip

Lanjutkan:
  1. login.tailscale.com > Machines > laptop ini: Disable key expiry, lalu Share ke anggota tim.
  2. Baca peringatan jaringan di atas, lalu: sudo reboot
  3. Jangan login di laptop. Tes SSH dari jaringan lain.
Awas: laptop tetap menyala saat ditutup. Jangan dimasukkan ke tas sebelum dimatikan.
EOF
}

case "${1:-}" in
  --cek) cek_spek; echo; cek_jaringan ;;
  "")    pasang ;;
  *)     echo "Pakai: bash setup_remote.sh [--cek]"; exit 2 ;;
esac
