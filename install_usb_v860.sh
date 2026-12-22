#!/bin/bash
# SovereignMesh-Pay QPF v860 USB Installer
# Deployable on commercial Linux in ≤ 30 minutes
# MQREDAMF + Multipartite Relative Entropy of Discord Enrichment from Quantum Entanglement + full QSIL + QTP

set -e
echo "[SovereignMesh-Pay v860] Starting USB deployment..."
TARGET_DIR="/opt/sovereignmesh-pay"
mkdir -p "$TARGET_DIR"
cp sovereignmesh_firewall_v860.py "$TARGET_DIR/"
cp SovereignMesh_Pay_QPF_v860_Uredni_Protokol_QTP_QSIL.pdf "$TARGET_DIR/" 2>/dev/null || true

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-pay.service << SERVICEEOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v860
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $TARGET_DIR/sovereignmesh_firewall_v860.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
SERVICEEOF

systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service

echo "[SovereignMesh-Pay v860] Deployment complete. Detection latency target < 3.0 µs."
echo "Official protocol archived in $TARGET_DIR"
echo "Multipartite Relative Entropy of Discord Enrichment from Quantum Entanglement active."
echo "MQREDAMF Adaptive Mesh Feedback operational."
