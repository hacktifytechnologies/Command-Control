#!/bin/bash
apt-get update -y && apt-get install -y python3 python3-pip netcat-openbsd curl
pip3 install flask requests --break-system-packages 2>/dev/null || true
