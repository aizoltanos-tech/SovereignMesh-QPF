#!/bin/bash
# SovereignMesh-Pay QPF v866 USB Installer
# Cíl: nasazení do 30 minut na komerčním Linux hardware
# Spusťte jako root: sudo bash install_usb_v866.sh

set -e

echo "=============================================="
echo " SovereignMesh-Pay Predictive Firewall v866"
echo " MQCMIMFIHCREDRAMF + Discord Enrichment"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"

if [[ $EUID -ne 0 ]]; then
   echo "Chyba: Spusťte jako root (sudo)."
   exit 1
fi

echo "[1/6] Vytváření adresáře..."
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v866.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

echo "[2/6] Instalace závislostí (Python 3)..."
if command -v apt-get >/dev/null; then
    apt-get update -qq
    apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    dnf install -y python3 python3-pip >/dev/null
else
    echo "Varování: Ruční instalace Python 3 doporučena."
fi

echo "[3/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v866 Firewall Daemon
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall.py
Restart=on-failure
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
SERVICE

echo "[4/6] Povolení a spuštění služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "[5/6] Ověření..."
sleep 2
systemctl status ${SERVICE_NAME} --no-pager || true

echo "[6/6] Dokončeno."
echo "Firewall v866 nasazen v $INSTALL_DIR"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Cílová latence detekce: < 2.4 µs (konceptuální na komerčním hardware)."
echo "=============================================="
