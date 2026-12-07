#!/bin/bash
# SovereignMesh-Pay QPF v681 USB Installer
# Quantum Relative Entropy of Coherence Multipartite Conditional Discord Adaptive Mesh Feedback (QRECMCDAMF)
# + multipartite relative entropy of coherence enrichment
# Installs low-latency predictive firewall daemon on commercial Linux (Ubuntu/Debian/CentOS)

set -e

VERSION="v681"
DAEMON_NAME="sovereignmesh_firewall_${VERSION}.py"
SERVICE_NAME="sovereignmesh-qpf"
INSTALL_DIR="/opt/sovereignmesh"
LOG_DIR="/var/log"

echo "[SovereignMesh-Pay] Starting USB deployment of QPF ${VERSION}..."
echo "[QRECMCDAMF + multipartite relative entropy of coherence enrichment]"

# Detect package manager
if command -v apt-get >/dev/null; then
    PKG="apt-get"
    $PKG update -qq
    $PKG install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    PKG="dnf"
    $PKG install -y python3 python3-pip >/dev/null
else
    echo "Unsupported package manager. Install python3 manually."
    exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON_NAME" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON_NAME"

# Create systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF ${VERSION} Firewall (QRECMCDAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON_NAME}
Restart=always
RestartSec=2
User=root
StandardOutput=append:${LOG_DIR}/sovereignmesh_qpf_${VERSION}.log
StandardError=append:${LOG_DIR}/sovereignmesh_qpf_${VERSION}.log

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[SUCCESS] QPF ${VERSION} deployed and running."
echo "Check status: systemctl status ${SERVICE_NAME}"
echo "Logs: tail -f ${LOG_DIR}/sovereignmesh_qpf_${VERSION}.log"
echo "Official protocol: SovereignMesh_Pay_QPF_v681_Uredni_Protokol_QTP_QSIL.pdf"
