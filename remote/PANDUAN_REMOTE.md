# Laptop gNB: spek dan akses jarak jauh (29 November 2026)

## 1. Spek komputer gNB (srsRAN/OCUDU + USRP B200mini, 20 MHz)

Dokumentasi resmi **tidak menyebut spek minimum** CPU atau RAM. Kolom "usulan" adalah patokan tim.

| Bagian | Usulan minimum | Lebih aman | Dasar |
|---|---|---|---|
| Sistem operasi | Ubuntu 22.04 atau lebih baru, dipasang langsung | Ubuntu 24.04 LTS | Resmi (halaman instalasi) |
| USB | 1 port USB 3.0 | Port USB 3.0 langsung di laptop, tanpa hub | B200mini butuh USB 3.0 untuk laju ini |
| CPU | x86-64, 4 inti / 8 thread, AVX2 | 6 sampai 8 inti, seri H | Usulan. Contoh tutorial resmi: Dell XPS-13, i7-10510U (4 inti / 8 thread), USRP B210 |
| RAM | 8 GB | 16 GB | Usulan |
| Penyimpanan | SSD, kosong 30 GB | SSD, kosong 50 GB | Usulan |
| Jaringan | Port LAN (boleh adaptor) | Gigabit bawaan | N2/N3 memakai kabel (naskah 3.6.1) |

Lolos tabel ini belum menjamin. Penentunya uji dengan USRP: `uhd_usrp_probe` menyebut USB 3, dan gNB berjalan tanpa pesan underflow/overflow/late.

Catatan: repositori srsRAN Project **diarsipkan 1 Juni 2026** dan dilanjutkan sebagai **OCUDU**
([pengumuman](https://github.com/srsran/srsRAN_Project/discussions/1470),
[instalasi OCUDU](https://docs.ocudu.org/user_manual/installation/),
[tutorial HP + B210](https://docs.ocudu.org/tutorials/cots_ue/)).
Tentukan versi yang dipakai sebelum memasang. OCUDU juga meminta kernel realtime.

## 2. Langkah rekan

Siapkan: charger tercolok, kabel LAN, monitor luar (HDMI) untuk jaga-jaga.

1. Kirim `setup_remote.sh` ke laptop. Dari komputer lain di jaringan yang sama:

```powershell
scp setup_remote.sh namauser@IP-LOKAL:~/
```

2. Masuk lewat SSH lokal:

```powershell
ssh namauser@IP-LOKAL
```

3. Di dalam laptop (Linux):

```text
sed -i 's/\r$//' setup_remote.sh
bash setup_remote.sh --cek
bash setup_remote.sh
```

4. Saat muncul tautan login Tailscale, buka di HP atau laptop lain.
5. Di <https://login.tailscale.com> > Machines > laptop itu: **Disable key expiry**, lalu **Share** ke akun anggota tim.
6. `sudo reboot`. Jangan login di laptop.
7. Kirim ke pengguna: hasil `--cek` dan baris `ssh user@100.x.y.z`.

## 3. Langkah pengguna (Windows)

1. Pasang Tailscale dari <https://tailscale.com/download>, login dengan akun sendiri.
2. Buka tautan share dari rekan dan terima.
3. Sambungkan laptop ke hotspot HP (agar beda jaringan), lalu:

```powershell
ssh namauser@100.x.y.z
```

Akun yang dipakai adalah user Linux di laptop rekan. Lebih baik rekan membuat user sendiri untuk tiap anggota
(`sudo adduser user`) daripada berbagi password.

## 4. Kunci SSH (opsional, tidak perlu ketik password)

Lewati perintah pertama bila sudah punya kunci.

```powershell
ssh-keygen -t ed25519
```

```powershell
Get-Content "$env:USERPROFILE\.ssh\id_ed25519.pub" | ssh namauser@100.x.y.z "mkdir -p ~/.ssh && chmod 700 ~/.ssh && tr -d '\r' >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
```

## 5. Kalau gagal

| Gejala | Periksa |
|---|---|
| `Connection timed out` | Laptop menyala dan punya internet? Di Windows: Tailscale aktif dan share sudah diterima? |
| `Permission denied` | Nama user dan password Linux-nya benar? |
| Tidak bisa diakses setelah reboot | Colok monitor, pastikan jaringan tersambung tanpa login (pakai kabel LAN) |
| `$'\r': command not found` | Jalankan perintah `sed` pada langkah 3 |

## 6. Membatalkan

```text
sudo tailscale logout
sudo systemctl unmask sleep.target suspend.target hibernate.target hybrid-sleep.target
sudo rm /etc/systemd/logind.conf.d/tutup-lid.conf
sudo reboot
```

## 7. Batasan

- Hanya untuk laptop milik tim. VM di data center Sudirman jangan dipasangi tanpa izin pengelola.
- Tailscale hanya untuk mengelola. N2/N3 tetap memakai alamat kampus, dan Tailscale dimatikan saat pengukuran
  (`sudo tailscale down`, dilakukan dari lokasi karena SSH jarak jauh ikut putus; hidupkan lagi dengan `sudo tailscale up`).
- Jangan menyalakan pemancaran USRP dari jauh tanpa orang di lokasi dan tanpa izin frekuensi.
