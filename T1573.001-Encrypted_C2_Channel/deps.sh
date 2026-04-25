#!/bin/bash
apt-get update -y && apt-get install -y python3 openssl netcat-openbsd
pip3 install pycryptodome --break-system-packages 2>/dev/null || true
