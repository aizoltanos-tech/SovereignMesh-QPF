#!/bin/bash
# SovereignMesh-Pay QPF v773 USB Installer
# Multipartite Quantum Holevo Capacity Tsallis Relative Entropy Adaptive Mesh Feedback (MQHCMTREHAMF)
# + Rényi–Tsallis–Fisher–Conditional Mutual Information–Holevo–Coherent–Mutual Septuple Hybrid Purification Loop
# with multipartite mutual information enrichment from quantum entanglement + full informational logic stack (QSIL)
# Deployable on commercial Linux hardware in <30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v773 USB Deployment ==="
echo "MQHCMTREHAMF + Septuple Hybrid Purification + multipartite mutual information + QSIL informational logic"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v773.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v773.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << 'EOFSERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v773 Predictive Firewall (MQHCMTREHAMF + QSIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v773.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOFSERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Instalace dokončena. Služba sovereignmesh-qpf aktivní."
echo "Kontrola stavu: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Nasazení z USB dokončeno do 30 minut na komerčním Linux hardware."
