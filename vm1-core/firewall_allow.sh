#!/usr/bin/env bash
# VM-1 (OPSIONAL): buka port bila UFW aktif - hanya jika benar-benar perlu!
set -euo pipefail
sudo ufw allow 38412/sctp comment "NGAP gNB-AMF"
sudo ufw allow 2152/udp  comment "GTP-U"
sudo ufw allow 8805/udp  comment "PFCP"
sudo ufw allow from 192.168.135.0/24 to any port 27017 proto tcp comment "MongoDB dari subnet lab"
sudo ufw status numbered
