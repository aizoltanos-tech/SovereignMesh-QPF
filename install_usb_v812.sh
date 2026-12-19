#!/bin/bash
# SovereignMesh-Pay QPF v812 USB Deploy Script
# Multipartite Quantum Tsallis Relative Entropy of Coherence Fisher Information Channel Capacity Conditional Mutual Information Adaptive Mesh Feedback (MQTRECFICCIMAMF)
# + full QSIL stack + QTP wave-function collapse
# Target: commercial Linux hardware, deploy <30 min from USB

set -e

echo "=== SovereignMesh-Pay QPF v812 USB Installer ==="
echo "MQTRECFICCIMAMF + multipartite Tsallis relative entropy of coherence + multipartite Fisher + multipartite CMI enrichment"
echo "Target detection latency: <20 µs"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Spusťte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v812.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v812.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v812
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v812.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Instalace dokončena. Daemon běží jako systemd service 'sovereignmesh-qpf'."
echo "Kontrola stavu: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v812_Uredni_Protokol_QTP_QSIL.pdf"
