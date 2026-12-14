#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v742
# Multipartite Quantum Fisher Information Channel Capacity Mutual Adaptive Mesh Feedback (MQFICCMMAMF)
# + multipartite mutual information enrichment from quantum entanglement
# Installs daemon + dependencies on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v742.sh

set -e

VERSION="742"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall-v742"
LOG_FILE="/var/log/sovereignmesh_firewall_v742.log"

echo "=== SovereignMesh-Pay QPF v${VERSION} USB Installer ==="
echo "MQFICCMMAMF + multipartite mutual information enrichment"
echo "Full QSIL informational logic stack"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

# Update and install dependencies
apt-get update -qq
apt-get install -y python3 python3-pip python3-venv net-tools iproute2 >/dev/null

# Create directories
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v742.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v742.py"

# Python venv (optional isolation)
python3 -m venv "$INSTALL_DIR/venv" || true

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << SERVICE
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v${VERSION} (MQFICCMMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v742.py
Restart=on-failure
RestartSec=2
StandardOutput=append:${LOG_FILE}
StandardError=append:${LOG_FILE}

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo ""
echo "=== Installation complete ==="
echo "Daemon: systemctl status ${SERVICE_NAME}"
echo "Logs:   tail -f ${LOG_FILE}"
echo "Stop:   systemctl stop ${SERVICE_NAME}"
echo "Deployed in low-latency mode for banking/payment infrastructure."
echo "QTP/QSIL multipartite mutual information enrichment active."
