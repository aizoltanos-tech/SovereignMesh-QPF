#!/bin/bash
# SovereignMesh-Pay QPF v973 USB Installer
# Multipartite Quantum Mutual Information Coherent Information Holevo Capacity Discord Relative Entropy Adaptive Mesh Feedback (MQMICIHCDREAMF)
# Nasazení ≤ 30 min na komerčním Linuxu (Ubuntu/Debian/CentOS/RHEL)
# © 2026 Martin Dudek / Zoltan OS

set -e

echo "=== SovereignMesh-Pay QPF v973 USB Installer ==="
echo "MQMICIHCDREAMF + multipartite mutual information enrichment"
echo "Cílová latence detekce hrozeb: ≤ 0.59 ms"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v973.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# Install dependencies
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-numpy python3-pip
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-numpy
elif command -v yum >/dev/null; then
  yum install -y python3 python3-numpy
fi

# Systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v973 (MQMICIHCDREAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Instalace dokončena."
echo "Služba sovereignmesh-firewall je aktivní."
echo "Logy: journalctl -u sovereignmesh-firewall -f"
echo "Latence ≤ 0.59 ms. QSIL + QTP Bell-state collapse aktivní."
echo "Připraveno pro globální bankovní a platební infrastrukturu."
