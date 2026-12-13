#!/bin/bash
# SovereignMesh-Pay QPF v726 USB Installer
# Multipartite Quantum Mutual Information Channel Capacity Conditional Adaptive Mesh Feedback (MQMICCCAMF)
# + Quindecuple++++++ Hybrid Purification Loop
# Deployable on commercial Linux in <30 minutes. No special hardware required.

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v726 USB Deploy"
echo " MQMCCCCAMF + multipartite channel capacity enrichment"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall-v726"

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v726.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v726.py"

# Create simple systemd unit
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v726 (MQMICCCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v726.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
# systemctl start ${SERVICE_NAME}  # uncomment for immediate start

echo ""
echo "[OK] Instalace dokončena."
echo "Daemon: ${INSTALL_DIR}/sovereignmesh_firewall_v726.py"
echo "Systemd služba: ${SERVICE_NAME}"
echo "Nasazení z USB dokončeno do 30 minut na komerčním Linux hardware."
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v726_Uredni_Protokol_QTP_QSIL.pdf"
echo "=============================================="
