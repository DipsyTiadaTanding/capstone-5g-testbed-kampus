# JALUR 1 — REHEARSAL VIRTUALBOX "ALL-IN-ONE" (1 VM, semua komponen)
> Replika mini dari topologi server: core + UPF + nr-gnb + nr-ue dalam SATU Ubuntu 22.04.
> Setelah ini lancar, versi 3-VM di server = gerakan sama dengan IP berbeda.

## 0. Persiapan
- VirtualBox terbaru + Extension Pack; buat VM: Ubuntu 22.04 LTS desktop/server, 4 CPU, 8 GB RAM, 40 GB disk.
- Network: NAT (untuk internet keluar) — cukup. IP VM biasanya 10.0.2.15.
- Snapshot dulu sebelum install apa pun ("clean").

## 1. Install Open5GS + MongoDB + WebUI (pakai skrip lab-kit!)
```bash
# salin folder pengerjaan/lab_kit ke VM (shared folder / scp / git clone repo kamu)
sudo bash vm1/install_open5gs.sh
```
Verifikasi: `systemctl status mongodb`, `ls /etc/open5gs/`.

## 2. Konfigurasi minimal all-in-one (semua di localhost)
Pada mode all-in-one TIDAK perlu mengubah IP sama sekali:
- amf.yaml → biarkan `ngap.server.address` default/diubah ke `127.0.0.1` tidak masalah untuk UERANSIM lokal? 
  **TIDAK** — UERANSIM nr-gnb connect ke `127.0.0.1:38412`. Ubah hanya:
```bash
sudo nano /etc/open5gs/amf.yaml   # ngap.server.address: 127.0.0.1
```
- smf.yaml & upf.yaml: subnet default `10.45.0.1/16` sudah cocok; pastikan konsisten.
Restart semua:
```bash
for s in nrf ausf udm udr smf amf upf; do sudo systemctl restart open5gs-$s; done
systemctl list-units 'open5gs*' --no-pager
```
> Urutan start resmi: mongodb → nrf → ausf,udm → udr → smf → amf → upf.

## 3. ogstun + NAT (di laptop-lab ini interface internet = enp0s3/NAT)
```bash
sudo ip tuntap add name ogstun mode tun
sudo ip addr add 10.45.0.1/16 dev ogstun
sudo ip link set ogstun up
sudo sysctl -w net.ipv4.ip_forward=1
WAN_IF=$(ip route get 8.8.8.8 | awk '{print $5; exit}')
sudo iptables -t nat -A POSTROUTING -s 10.45.0.0/16 ! -o ogstun -o "$WAN_IF" -j MASQUERADE
sudo iptables -I INPUT -i ogstun -j ACCEPT
```

## 4. Build UERANSIM + provisioning subscriber
```bash
sudo apt install -y libsctp-dev lksctp-tools g++ cmake git
git clone https://github.com/aligungr/UERANSim && cd UERANSim && mkdir build && cd build && cmake .. && make -j$(nproc)

# subscriber: K & OPC bebas tapi HARUS SAMA di dua tempat (MongoDB & ue.yaml)
K=465B5CE8B199B49FAA5F0A2EE238A6BC
OPC=E8ED289DEBA952E4283B54E88E6183CA
# via dbctl (resmi):
sudo open5gs-dbctl add 510110000000011 $K $OPC
```
(atau WebUI http://localhost:9999 — admin/1423)

## 5. Config nr-gnb & nr-ue (lihat template lengkap di lab_kit/ue/)
open5gs-gnb.yaml: mcc '510', mnc '11', tac '7', ngapIp/gtpIp `127.0.0.1`,
amfConfigs address `127.0.0.1` port 38412.
open5gs-ue.yaml: supi imsi-510110000000011, key/op sesuai di atas, opType 'OPC',
gnbSearchList 127.0.0.1, sessions apn internet sst 1.

## 6. Jalankan end-to-end
```bash
cd ~/UERANSim/build
./nr-gnb -c ../config/open5gs-gnb.yml          # tunggu "UE RRC status change"
sudo ./nr-ue -c ../config/open5gs-ue.yml       # lihat "+IPv4 10.45.0.x"
ip addr show uesimtun0                          # IP UE!
ping -I uesimtun0 8.8.8.8                       # 🎉 END-TO-END SUKSES
```
Screenshot SEMUA output → folder `report/bukti/lab_lokal/` (bahan B-300 + logbook).

## 7. Latihan troubleshooting sengaja (wajib! isi tabel di B-300)
| Eksperimen | Gejala yang muncul | Pelajaran |
|---|---|---|
| stop open5gs-nrf lalu restart smf | NF gagal register | urutan dependensi |
| ubah tac ue jadi 8 | registration reject | TAC harus sinkron |
| salah OPC di ue.yaml | auth failure 5G-AKA | K/OPc konsisten |
| hapus rule MASQUERADE | ping internet gagal walau IP dapat | fungsi NAT N6 |

## 8. Naik kelas: replikasi 3-VM VirtualBox (opsional tapi disarankan)
Clone VM → internal network 3 bridge: coba replikasi IP plan dokumen dosen persis.
Setelah 3-VM lokal sukses → kamu SUDAH siap penuh untuk server UNUD.
