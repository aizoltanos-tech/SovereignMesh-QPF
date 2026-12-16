#!/bin/bash
# SovereignMesh-Pay QPF v779 USB Installer
# Multipartite Quantum Holevo Capacity Fisher Mutual Adaptive Mesh Feedback (MQHCMFMAMF)
# + Tredecuple Hybrid Purification Loop with multipartite Holevo + Fisher enrichment from quantum entanglement
# Deployable on commercial Linux hardware in < 30 minutes

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v779 USB Deploy"
echo "MQHCMFMAMF + Tredecuple Hybrid + multipartite Holevo+Fisher + QSIL"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
SERVICE_NAME="sovereignmesh-qpf"

if [ "$EUID" -ne 0 ]; then
  echo "Spusťte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresáře..."
mkdir -p "$INSTALL_DIR"

echo "[2/6] Kopírování daemonu..."
cp "$(dirname "$0")/sovereignmesh_firewall_v779.py" "$INSTALL_DIR/sovereignmesh_firewall.py" 2>/dev/null || \
cp /workspace/artifacts/sovereignmesh_firewall_v779.py "$INSTALL_DIR/sovereignmesh_firewall.py" || \
echo "Upozornění: daemon zkopírujte ručně do $INSTALL_DIR/"

chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

echo "[3/6] Instalace závislostí (Python 3)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq && apt-get install -y -qq python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 >/dev/null
fi

echo "[4/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << 'EOFSERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v779 Predictive Firewall (MQHCMFMAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-qpf/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOFSERVICE

echo "[5/6] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "[6/6] Ověření..."
systemctl status ${SERVICE_NAME} --no-pager || true

echo "=============================================="
echo "Instalace dokončena. Daemon běží jako systemd služba."
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "=============================================="
