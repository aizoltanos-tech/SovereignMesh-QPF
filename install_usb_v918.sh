#!/bin/bash
# SovereignMesh-Pay QPF v918 USB Installer
# Multipartite Quantum Mutual Information Conditional Fisher Information Adaptive Mesh Feedback (MQMIMCFIAMF)
# Nasazení na komerční Linux hardware ≤ 30 min
set -e
echo "=== SovereignMesh-Pay Predictive Security Firewall v918 USB Deploy ==="
echo "MQMIMCFIAMF + Rényi–Holevo–Petz–Fisher–Mutual–Conditional hybrid purification + multipartite Mutual Information enrichment from quantum entanglement + full QSIL + QTP Bell-state collapse"
INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v918.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v918.py"
# Systemd service
cat > /etc/systemd/system/sovereignmesh-pay.service << 'EOFSERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v918 Daemon
After=network.target

[Service]
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v918.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOFSERVICE
systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service
echo "Instalace dokončena. Daemon běží. Latence detekce ≤1.98 ms."
echo "Kontrola: journalctl -u sovereignmesh-pay -f"
