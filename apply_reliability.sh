#!/usr/bin/env bash
# Pasang auto-restart utk semua NF Open5GS (wajib agar V8 tak jatuh krn satu crash)
set -euo pipefail
DROP='[Service]
Restart=always
RestartSec=3'
for s in nrf ausf udm udr smf amf upf; do
  d="/etc/systemd/system/open5gs-$s.service.d"
  sudo mkdir -p "$d"
  echo "$DROP" | sudo tee "$d/restart.conf" >/dev/null
done
sudo systemctl daemon-reload
for s in nrf ausf udm udr smf amf upf; do sudo systemctl try-restart "open5gs-$s" 2>/dev/null || true; done
echo "Auto-restart dipasang utk 7 NF."
