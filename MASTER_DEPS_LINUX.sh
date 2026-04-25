#!/bin/bash
apt-get update -y && apt-get install -y python3 python3-pip netcat-openbsd curl wget openssl openssh-client openssh-server socat
pip3 install flask requests pycryptodome --break-system-packages 2>/dev/null || true
echo '[+] C2 Linux deps installed.'
