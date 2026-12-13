#!/bin/bash
# SovereignMesh-Pay QPF v727 USB Installer
# Quantum Channel Capacity Multipartite Mutual Information Conditional Adaptive Mesh Feedback (QCCMMICAMF)
# + Sexdecuple++++++ Hybrid Purification Loop
# Deployable on commercial Linux in <30 minutes. No special hardware required.

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v727 USB Deploy"
echo " QCCMMICAMF + multipartite channel capacity + mutual information enrichment"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall-v727"

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v727.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v727.py"

cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v727 (QCCMMICAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v727.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}

echo ""
echo "[OK] Instalace dokončena."
echo "Daemon: ${INSTALL_DIR}/sovereignmesh_firewall_v727.py"
echo "Systemd služba: ${SERVICE_NAME}"
echo "Nasazení z USB dokončeno do 30 minut na komerčním Linux hardware."
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v727_Uredni_Protokol_QTP_QSIL.pdf"
echo "=============================================="
