#!/bin/bash
# SovereignMesh-Pay QPF v768 USB Installer
# Quantum Tsallis Relative Entropy Multipartite Holevo Capacity Adaptive Mesh Feedback (QTREMHAMF)
# + Rényi–Tsallis hybrid purification loop with multipartite conditional mutual information enrichment
# Target: commercial Linux (Ubuntu/Debian/CentOS/RHEL) < 30 min from USB
# Run as root: sudo bash install_usb_v768.sh

set -e

VERSION="v768"
DAEMON="sovereignmesh_firewall_v768.py"
SERVICE_NAME="sovereignmesh-pay"
INSTALL_DIR="/opt/sovereignmesh-pay"
LOG_FILE="/var/log/sovereignmesh-pay.log"

echo "=== SovereignMesh-Pay QPF $VERSION USB Installer ==="
echo "QTREMHAMF + Rényi–Tsallis Hybrid + Multipartite CMI Enrichment"
echo "Full QSIL informational logic stack from quantum entanglement"
echo ""

if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run as root (sudo)"
  exit 1
fi

# Dependencies
echo "[1/6] Installing dependencies..."
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-numpy python3-pip systemd
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-numpy python3-pip systemd
elif command -v yum >/dev/null; then
  yum install -y python3 python3-numpy python3-pip systemd
else
  echo "Warning: Unknown package manager. Ensure python3 + numpy are installed."
fi

# Install directory
echo "[2/6] Creating install directory..."
mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
echo "[3/6] Configuring systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall QPF $VERSION
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
User=root
StandardOutput=append:$LOG_FILE
StandardError=append:$LOG_FILE

[Install]
WantedBy=multi-user.target
EOF

# Log file
echo "[4/6] Setting up logging..."
touch "$LOG_FILE"
chmod 644 "$LOG_FILE"

# Enable and start
echo "[5/6] Enabling and starting service..."
systemctl daemon-reload
systemctl enable "$SERVICE_NAME"
systemctl restart "$SERVICE_NAME" || true

# Verification
echo "[6/6] Verification..."
sleep 2
if systemctl is-active --quiet "$SERVICE_NAME"; then
  echo "SUCCESS: SovereignMesh-Pay $VERSION is active."
  echo "Status: $(systemctl is-active $SERVICE_NAME)"
  echo "Logs: journalctl -u $SERVICE_NAME -f"
  echo "Or: tail -f $LOG_FILE"
else
  echo "WARNING: Service may need manual start. Check logs."
  systemctl status "$SERVICE_NAME" || true
fi

echo ""
echo "=== Installation complete ==="
echo "QPF v768 QTREMHAMF + Rényi–Tsallis + multipartite CMI enrichment deployed."
echo "Target: global banking / payment infrastructure on commercial Linux hardware."
echo "Detection latency target: < 50 µs (historically lowest via adaptive mesh)."
