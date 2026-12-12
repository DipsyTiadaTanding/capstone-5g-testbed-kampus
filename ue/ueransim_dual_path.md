# DUA JALUR UE — RISET-VERIFIED (Agustus 2026)
## Fakta koreksi
Dokumen dosen menyatakan "UERANSIM dapat attach ke gNB nyata". **TIDAK lewat udara.**
UERANSIM bekerja via IP: `nr-gnb`-nya sendiri yang connect ke AMF (NGAP over IP).
Dua jalur uji yang KEDUANYA sah untuk capstone:

## Jalur A — RF nyata (bukti utama radio; wajib utk klaim "Open RAN")
UE fisik (HP yang mendukung **SA** band n78, mis. Motorola/Redmi/Samsung seri tertentu)
+ SysmoISIM-SJA5 terprogram -> udara 3,54 GHz -> srsRAN gNB (VM-3) -> Open5GS.
- Wajib: K/OPc di MongoDB = K/OPc kartu SIM. Baca kartu dengan pySim:
  ```
  git clone https://github.com/osmocom/pysim && cd pysim
  pip3 install --user -r requirements.txt
  ./pySim-read.py -p0          # baca ICCID/IMSI/K/OPc (catat!)
  # tulis IMSI baru sesuai rencana (opsional):
  ./pySim-write.py -p0 -x 510 -y 11 -i 510110000000011 --opc=<OPC> -k <K> ...
  ```
- HP: Settings > Network > aktifkan mode **5G SA**, APN `internet`, PIN SIM off.

## Jalur B — full software (regression test + V5 multi-UE tanpa hardware)
Di mesin lain di jaringan yang sama (bisa laptop):
```
git clone https://github.com/aligungr/UERANSim && cd UERANSIM
sudo apt install -y libsctp-dev lksctp-tools g++ cmake
mkdir build && cd build && cmake .. && make -j$(nproc)
```
### config/open5gs-gnb.yaml (edit):
```yaml
mcc: '510'                # <--PROYEK
mnc: '11'                 # <--PROYEK

nci: '0x000000010'
idLength: 32
tac: '7'                  # <--PROYEK sama dgn amf.yaml/gnb yaml

linkIp: 0.0.0.0
ngapIp: <IP_MESIN_INI>    # IP yang terlihat oleh VM-1
gtpIp: <IP_MESIN_INI>

amfConfigs:
  - address: 192.168.133.2 # <--PROYEK IP AMF VM-1
    port: 38412

slices:
  - sst: 0x1
```
### config/open5gs-ue.yaml (edit — SKEMA RESMI, key pakai tanda hubung!):
```yaml
supi: 'imsi-510110000000011'
mcc: '510'
mnc: '11'
protectionScheme: 0       # Null-scheme (UERANSIM biasa)
key: '<K_yang_sama_dengan_MongoDB>'
op:   '<OPC_yang_sama_dengan_MongoDB>'   # field bernama 'op'
opType: 'OPC'             # WAJIB set OPC jika yang diisi OPC
amf: '8000'

gnbSearchList:
  - <IP_MESIN_NR_GNB>

sessions:
  - type: 'IPv4'
    apn: 'internet'
    slice:
      sst: 1

configured-nssai:         # <- hyphen, bukan underscore!
  - sst: 1
default-nssai:
  - sst: 1
```
### Jalankan:
```
./nr-gnb -c ../config/open5gs-gnb.yml &
sudo ./nr-ue -c ../config/open5gs-ue.yml
# cek: ip addr show uesimtun0  (dapat IP 10.45.0.x)
ping -I uesimtun0 8.8.8.8
```
V5 multi-UE: copy ue.yaml per UE (imsi/key/opc unik per subscriber di MongoDB),
jalankan beberapa `nr-ue` bersamaan (tiap instance namespace/netns terpisah bila perlu).
