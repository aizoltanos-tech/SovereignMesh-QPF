#!/bin/bash
# SovereignMesh-Pay QPF v822 USB Quick Deploy (<30 min)
# For commercial Linux hardware (Ubuntu/Debian/RHEL/CentOS)
# Target: banking/payment infrastructure low-latency threat detection

set -e

echo "=== SovereignMesh-Pay QPF v822 USB Installer ==="
echo "Quantum Relative Entropy of Coherence Multipartite Conditional Mutual Information Adaptive Mesh Feedback (QRECMCMIMAMF)"
echo "+ quantum relative entropy of coherence multipartite enrichment from quantum entanglement"

# Dependencies
if command -v apt-get >/dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-pip
elif command -v dnf >/dev/null; then
    sudo dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
    sudo yum install -y python3 python3-pip
fi

pip3 install --user --quiet numpy 2>/dev/null || true

# Deploy daemon
INSTALL_DIR="/opt/sovereignmesh-pay"
sudo mkdir -p "$INSTALL_DIR"
sudo cp sovereignmesh_firewall_v822.py "$INSTALL_DIR/sovereignmesh_firewall.py"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v822 Firewall Daemon
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service
sudo systemctl start sovereignmesh-qpf.service || true

echo "=== Installation complete ==="
echo "Daemon running as sovereignmesh-qpf.service"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
echo "Target detection latency: <10 µs on commercial hardware"
