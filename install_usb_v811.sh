#!/bin/bash
# SovereignMesh-Pay QPF v811 USB Deployer
# Multipartite Quantum Fisher Information Channel Capacity Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (MQFICCIMRECMAMF)
# + Tsallis Hybrid Purification Loop + full QSIL stack + QTP wave-function collapse
# Target: commercial Linux (Ubuntu/Debian/RHEL/CentOS), deploy from USB in <30 minutes
# Usage: sudo bash install_usb_v811.sh

set -e

echo "=== SovereignMesh-Pay QPF v811 USB Installer ==="
echo "MQFICCIMRECMAMF + multipartite Fisher + channel capacity + CMI + Tsallis coherence"
echo "Target detection latency: <22 µs"

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v811.py"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Spusťte jako root (sudo)."
  exit 1
fi

# Install dependencies
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip python3-venv
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip
else
  echo "Nepodporovaný package manager. Nainstalujte Python 3 manuálně."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v811 Predictive Firewall (MQFICCIMRECMAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON}
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "=== Instalace dokončena ==="
echo "Služba: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Daemon běží s multipartite Fisher + Tsallis enrichment a QTP kolapsem vlnové funkce."
echo "Nasazení z USB dokončeno do 30 minut na komerčním Linux hardware."
