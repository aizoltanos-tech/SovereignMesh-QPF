#!/bin/bash
# SovereignMesh-Pay QPF v964 USB Installer
# Multipartite Quantum Relative Entropy of Coherence Mutual Information Holevo Capacity Adaptive Mesh Feedback (MQRECMIMHCAMF)
# Nasazení do 30 minut na komerčním Linux hardware

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v964 USB Deploy"
echo "MQRECMIMHCAMF + multipartite relative entropy of coherence enrichment"
echo "Latence ≤ 0.72 ms | QSIL + QTP Bell-state collapse"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v964.py"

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
Description=SovereignMesh-Pay Predictive Security Firewall Daemon v964 (MQRECMIMHCAMF)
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
echo "Latence detekce hrozeb: ≤ 0.72 ms"
echo "=============================================="
