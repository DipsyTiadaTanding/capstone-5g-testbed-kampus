# TAILSCALE DI SERVER UNUD — AKSES VM DARI LUAR KAMPUS TANPA RIBET
## JAWABAN SINGKAT
**YA, BISA.** Ubuntu Server = platform resmi yang didukung penuh Tailscale.
Dan skenario terbaikmu bahkan **tidak perlu install di 3 VM sekaligus** — cukup 1 VM sebagai *subnet router*.

## KONSEP (kenapa ini solusi tepat untuk kasusmu)
Dosen bilang VM hanya bisa diakses lokal (jaringan kampus). Artinya dari kos/kamu tak bisa SSH langsung.
Tailscale membangun jaringan privat mesh berbasis WireGuard:
- Tiap device dapat IP virtual `100.x.y.z`
- Koneksi menembus NAT firewall kampus via teknik hole-punching; kalau UDP diblokir, otomatis fallback ke relay DERP lewat **TCP 443** (hampir selalu lolos karena sama dengan trafik HTTPS)
- Hasil: laptop-mu di rumah seolah ada di jaringan kampus → SSH/SCP ke semua VM normal.

## PRASYARAT (cek hari pertama — sudah ditambahkan ke audit_vm.sh)
1. **Internet egress dari minimal SATU VM** (`ping 8.8.8.8` / `curl https://login.tailscale.com` sukses).
   Kalau VM benar-benar tanpa internet keluar → Tailscale tidak bisa dipasang di VM; opsinya lihat §B.
2. **Izin dosen/admin server** (WAJIB — ini menambah daemon + interface jaringan di server mereka).
3. Akun Tailscale gratis (login Google/GitHub/Microsoft). Paket Personal gratis selamanya:
   sampai 6 pengguna, device user tak terbatas, dan **device di belakang subnet router TIDAK dihitung limit**.

## SKENARIO A (REKOMENDASI): SUBNET ROUTER PADA 1 VM
Instal sekali di VM-1 saja; VM-2 & VM-3 tetap polos (tidak dihitung sebagai device tailnet).

```bash
# [di VM-1] 1) Install (resmi)
curl -fsSL https://tailscale.com/install.sh | sh

# 2) Aktifkan ip forwarding (syarat subnet router)
echo 'net.ipv4.ip_forward = 1' | sudo tee /etc/sysctl.d/99-tailscale.conf
sudo sysctl -p /etc/sysctl.d/99-tailscale.conf

# 3) Ikat rute jaringan lab (sesuaikan bila IP aktual beda!)
sudo tailscale set --advertise-routes=192.168.133.0/24,192.168.134.0/24,192.168.135.0/24,192.168.140.0/24

# 4) Login (buka URL yang muncul di browser laptop-mu)
sudo tailscale login
# --accept-dns=false bila tak mau DNS kampus-mu dioverride:
# sudo tailscale up --accept-dns=false --advertise-routes=...

# 5) Nonaktifkan kedaluwarsa key agar koneksi tidak mati diam-diam:
#    Admin console -> Machines -> vm-1 -> ... -> Disable key expiry
```
Lalu dari laptop (admin console):
- Machines > vm-1 (badge **Subnets**) > Edit route settings > centang 4 subnet > Save
Buka file `tailscale_up.sh` (sudah disediakan) untuk versi otomatis langkah 1-4.

Di laptop Windows kamu:
```powershell
winget install tailscale.tailscale   # atau unduh installer
tailscale login                      # akun yang sama
# Windows otomatis accept-routes. Tes:
ssh admin@192.168.133.2               # harus tembus!
```
(Linux client butuh `sudo tailscale up --accept-routes`.)

## SKENARIO B: INSTALL PER-VM (alternatif)
Kalau dosen mengizinkan daemon di tiap VM dan kamu ingin akses langsung tanpa routing:
```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up --accept-dns=false     # ulangi di tiap VM
tailscale ip -4                          # catat IP 100.x.y.z tiap VM
```
Kelebihan: sederhana. Kekurangan: 3 daemon + 3 device tailnet + sentuhan di tiap VM.

## SKENARIO C (FALLBACK): TIDAK ADA INTERNET EGRESS / IZIN DITOLAK
| Opsi | Cara | Catatan |
|---|---|---|
| SSH bastion kampus | Mintalah akses SSH ke satu host gateway milik prodi, lalu `ssh -J user@gateway user@192.168.13x.2` | Nol instalasi; paling ramah admin |
| Port-forward admin | Minta admin hypervisor membuka port SSH VM ke jaringan tertentu | Tergantunh kebijakan |
| WireGuard manual | Butuh endpoint publik/port forward — umumnya mustahil di NAT kampus | Tidak direkomendasikan |
| Kerja on-site | Datang ke lab saat tahap intensif (minggu 5-12) | Kombinasikan dengan opsi lain |

## KEAMANAN & ETIKA (untuk meyakinkan dosen/admin)
- Trafik terenkripsi WireGuard end-to-end; hanya device tailnet-mu yang bisa masuk.
- Tidak membuka PORT MASUK apa pun di server (arah koneksi keluar).
- Tidak menyentuh bridge/jaringan proyek (interface `tailscale0` terpisah; rule iptables miliknya sendiri).
- `--accept-dns=false` agar konfigurasi DNS server tidak berubah.
- Uninstall bersih kapan pun:
```bash
sudo tailscale down
sudo apt purge tailscale
sudo rm /etc/sysctl.d/99-tailscale.conf && sudo sysctl --system
sudo rm -rf /var/lib/tailscale
```

## TEMPLATE PESAN MOHON IZIN KE DOSEN/ADMIN
"Halo Pak/Bu, kami ingin meminta izin memasang Tailscale (VPN mesh open-source, lisensi BSD) di salah
 satu VM capstone kami agar tim dapat mengonfigurasi dan menguji secara rutin tanpa selalu datang ke lab.
 Instalasi hanya di 1 VM, tidak membuka port masuk, tidak mengubah DNS/firewall server, traffic
 terenkripsi WireGuard, dan dapat di-uninstall bersih kapan pun. Kami siap mendemonstrasikan
 instalasinya. Terima kasih."

## TROUBLESHOOTING CEPAT
| Gejala | Solusi |
|---|---|
| `tailscale login` tidak muncul URL | cek egress: `curl -I https://controlplane.tailscale.com`; proxy? export https_proxy |
| Connected tapi ping 100.x gagal | cek route sudah APPROVED di console; Linux client: `--accept-routes` |
| Lambat (via DERP) | wajar bila UDP diblokir kampus; cukup untuk SSH/config, jangan jalankan iperf lewat VPN (uji performa dilakukan di dalam jaringan lab) |
| Koneksi mati setelah beberapa bulan | key expired -> Disable key expiry |
