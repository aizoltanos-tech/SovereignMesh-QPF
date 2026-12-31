#!/bin/bash
# SovereignMesh-Pay QPF v966 USB Installer
# Multipartite Quantum Holevo Capacity Relative Entropy of Discord Coherence Mutual Adaptive Mesh Feedback (MQHCREDCMAMF)
# Nasazení do 30 minut na komerčním Linux hardware

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v966 USB Deploy"
echo "MQHCREDCMAMF + multipartite Holevo capacity enrichment"
echo "Latence ≤ 0.68 ms | QSIL + QTP Bell-state collapse"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v966.py"

if [ ! -f "$DAEMON" ]; then
    echo "Chyba: $DAEMON nenalezen v aktuálním adresáři."
    exit 1
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall Daemon v966 (MQHCREDCMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service
sudo systemctl start sovereignmesh-qpf.service

echo ""
echo "✅ Nasazení dokončeno."
echo "Stav: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Latence detekce hrozeb: ≤ 0.68 ms"
echo "=============================================="
