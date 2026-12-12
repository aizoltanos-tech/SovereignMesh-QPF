#!/bin/bash
# SovereignMesh-Pay QPF v720 USB Installer
# Rapid deployment (<30 min) on commercial Linux (Ubuntu/Debian/CentOS/RHEL)
# Quantum Relative Entropy of Coherence Multipartite Conditional Mutual Information Adaptive Mesh Feedback

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v720 USB Deploy"
echo " QRECMCMIAMF + Decuple++++++ Hybrid Purification"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v720.py"
SERVICE="sovereignmesh-qpf.service"

# Detect package manager
if command -v apt-get >/dev/null; then
    PKG="apt-get"
    $PKG update -qq
    $PKG install -y python3 python3-numpy python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    dnf install -y python3 python3-numpy >/dev/null
elif command -v yum >/dev/null; then
    yum install -y python3 python3-numpy >/dev/null
else
    echo "Nepodporovaný systém. Instalujte Python 3 + numpy ručně."
    exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
cat > /etc/systemd/system/$SERVICE << EOF
[Unit]
Description=SovereignMesh-Pay QPF v720 Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable $SERVICE
systemctl start $SERVICE

echo "=============================================="
echo " Nasazení dokončeno."
echo " Služba: $SERVICE"
echo " Stav: systemctl status $SERVICE"
echo " Logy: journalctl -u $SERVICE -f"
echo "=============================================="
