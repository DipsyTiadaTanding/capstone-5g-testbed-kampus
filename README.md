# Testbed 5G Privat Kampus — Open5GS · srsRAN · USRP (Universitas Udayana)

Implementasi jaringan 5G Standalone end-to-end pada tiga mesin virtual:
**Core Network (Open5GS)** → **User Plane (UPF + NAT)** → **Radio Access (srsRAN + USRP band n78)**,
divalidasi dengan 8 metrik pengujian (V1–V8) termasuk uji keandalan 72 jam.

> Capstone Project — Program Studi Teknik Elektro, Fakultas Teknik, Universitas Udayana.

## Arsitektur

```
UE (HP/SIM fisik atau UERANSIM)
        │ RF n78 @3.54 GHz, BW 20 MHz
┌───────▼─────────┐   N2 NGAP    ┌──────────────────┐
│ VM-3 gNB        ├─────────────►│ VM-1 Core (Open5GS)│
│ srsRAN + USRP   │              │ NRF/AMF/SMF/AUSF/ │
│ 192.168.135.2    │      ┌──────►│ UDM/UDR/MongoDB   │
└───────┬─────────┘      │ N4    │ 192.168.133.2      │
        │ N3 GTP-U       │ PFCP  └──────────────────┘
        ▼                │
┌─────────────────┐      │
│ VM-2 UPF        ├──────┘
│ gtp5g+ogstun+NAT│──► INTERNET
│ 192.168.134.2    │
└─────────────────┘
```

## Struktur repositori
```
vm1-core/    instalasi & konfigurasi 5G core (Open5GS, MongoDB, subscriber)
vm2-upf/     UPF: gtp5g, ogstun permanen, NAT/IP-forward
vm3-ran/     UHD/USRP, build srsRAN, konfigurasi gNB n78
ue/          dua jalur UE: UERANSIM (software) & SIM fisik (pySim)
tests/       skrip validasi V1–V8
tools/       kalkulator kapasitas teoretis, validator konsistensi config, generator grafik
data/        data mentah hasil pengujian (CSV/JSON/log)
report/      bukti implementasi (screenshot/log) & draf dokumen
docs/        dokumentasi tambahan
```

## Deployment cepat (ringkasan)
```bash
# 0) audit infrastruktur (jalankan di tiap VM, simpan output!)
sudo bash audit_vm.sh

# 1) VM-1 — core network
sudo bash vm1-core/install_open5gs.sh
# salin vm1-core/configs/*.yaml -> /etc/open5gs/ (sesuaikan IP aktual!)
# start urutan: mongodb → nrf → ausf,udm → udr → smf → amf
# provisioning subscriber:
sudo open5gs-dbctl add 510110000000011 <K_32HEX> <OPC_32HEX>

# 2) VM-2 — user plane
sudo bash vm2-upf/setup_nat_ipforward.sh
# salin vm2-upf/configs/upf.yaml -> /etc/open5gs/upf.yaml ; restart open5gs-upf

# 3) VM-3 — radio access
sudo bash vm3-ran/install_deps.sh     # UHD + FPGA image + benchmark_rate
sudo bash vm3-ran/build_srsran.sh
sudo gnb -c vm3-ran/configs/gnb_sa_band78_20mhz.yaml

# 4) UE attach -> ping internet dari UE
ping -I <iface_ue> 8.8.8.8
```
Panduan lengkap & troubleshooting: lihat `docs/` dan README tiap folder.

## Validasi V1–V8
| Kode | Metrik | Target |
|---|---|---|
| V1 | Waktu koneksi UE | < 5 s |
| V2 | Throughput DL/UL | sesuai spesifikasi hardware (lihat docs/B-200) |
| V3 | Latensi P99 | < 10 ms |
| V4 | Packet loss | < 0,1% |
| V5 | Multi-UE | ≥ 5 simultan |
| V6 | Auth success rate | 100% |
| V7 | Enkripsi NAS/UP | seluruh trafik |
| V8 | Availability 72 jam | ≥ 99,9% |

Skrip: `tests/v1…v8` · Analisis kapasitas teoretis: `python3 tools/shannon_capacity.py --help`
Cek konsistensi konfigurasi: `python3 tools/check_configs.py .`

## Keamanan & lisensi
- Kredensial SIM (K/OPc) TIDAK disimpan di repo publik (lihat `.gitignore`).
- Open5GS & srsRAN berlisensi AGPL; konfigurasi kami: [ISI pilih MIT/Apache-2.0].

## Lisensi
[ISI: MIT License / Apache 2.0]

## Tambahan

| Folder | Isi |
|---|---|
| `docs/PROPOSAL.md` | Usulan Bab I-III (versi terbaru) |
| `simulasi/` | Simulasi alur 5G, buka di browser |
| `remote/` | Panduan dan skrip akses SSH jarak jauh |
| `tailscale/` | Subnet router Tailscale di VM |
| `local_lab/` | Uji coba di laptop (Docker atau VirtualBox) |
| `tools/cek_login_vm.ps1` | Cek kesiapan 3 VM (read-only) |

Alamat IP di repositori ini adalah contoh; sesuaikan dengan jaringan sendiri.
