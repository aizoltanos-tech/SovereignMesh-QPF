#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v619
# Quantum Mutual Information Multipartite Coherent Adaptive Mesh Feedback (QMIMCAMF)
# + Rényi–Holevo–Petz–Fisher–Coherent–Mutual Sextuple Hybrid Purification Loop (RHPFCMHPL)
# Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL) – deploy in < 30 min from USB

set -e

VERSION="v619"
DAEMON_NAME="sovereignmesh_firewall_v619.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"
LOG_DIR="/var/log"

echo "=========================================="
echo " SovereignMesh-Pay Firewall Deploy $VERSION"
echo " QMIMCAMF + RHPFCMHPL"
echo "=========================================="

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON_NAME" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON_NAME"

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall $VERSION
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON_NAME
Restart=always
RestartSec=2
User=root
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable $SERVICE_NAME
systemctl start $SERVICE_NAME

echo "Nasazení dokončeno. Služba $SERVICE_NAME je aktivní."
echo "Kontrola stavu: systemctl status $SERVICE_NAME"
echo "Logy: journalctl -u $SERVICE_NAME -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v619_Uredni_Protokol_QTP_QSIL.pdf"
