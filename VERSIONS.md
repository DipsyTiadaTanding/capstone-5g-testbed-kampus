# VERSIONS - KUNCI VERSI SOFTWARE (isi saat instalasi hari pertama!)
Wajib diisi agar environment reproducible (syarat luaran software pedoman).

| Komponen | Versi/Commit | Tanggal | Catatan |
|---|---|---|---|
| Ubuntu Server | [ISI: lsb_release -ds] | | |
| Kernel | [ISI: uname -r] | | penting utk gtp5g |
| Open5GS | [ISI: dpkg -l | grep open5gs] | | |
| MongoDB | [ISI: mongod --version] | | |
| UHD | [ISI] | | |
| FPGA image USRP | [ISI] | | |
| srsRAN Project | [ISI: git rev-parse HEAD di repo build] | | hash commit! |
| USRP model final | B210 2x2 / B200mini SISO | | penentu target V2 |
| UERANSIM | [ISI] | | jalur B |
| Tailscale | [ISI: tailscale version] | | remote access |
