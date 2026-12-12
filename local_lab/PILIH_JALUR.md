# LAB LOKAL — LATIHAN SEBELUM TERJUN KE SERVER UNUD
> Tujuan: tanganmu sudah "hangus" dengan Open5GS+UERANSIM end-to-end di laptop,
> sehingga di server nanti kamu tinggal mengulang gerakan yang sama dengan IP nyata.

## PILIH JALUR SESUAI KONDISI LAPTOP

| Kondisi laptop | Jalur | Kenapa |
|---|---|---|
| Windows 11 / RAM ≥ 16 GB | **Jalur 1: VirtualBox** (Ubuntu 22.04 VM) | paling mirip server asli; SCTP & TUN pasti jalan |
| Linux native (dual-boot/Ubuntu) | Jalur 2: Docker Compose | tercepat |
| Windows + hanya WSL2 | Jalur 1 tetap (VirtualBox) | kernel WSL2 bawaan sering TANPA modul SCTP → nr-gnb gagal; jangan buang waktu |

## Yang dilatih sampai HAFAL urutannya
1. Install core → start sesuai dependensi → cek service.
2. Provisioning subscriber (K/OPc!) → WebUI/dbctl/mongosh.
3. Start nr-gnb → nr-ue → UE dapat IP 10.45.0.x.
4. `ping -I uesimtun0 8.8.8.8` sukses (butuh NAT keluar).
5. Troubleshoot minimal 3 kegagalan sengaja (matikan NRF, salah PLMN, salah subnet) → ini emas untuk logbook!

File:
- `virtualbox_all_in_one.md` — langkah lengkap jalur 1 (satu VM semua komponen)
- `docker/` — jalur 2 (compose + config, gambar komunitas gradiant/*)
