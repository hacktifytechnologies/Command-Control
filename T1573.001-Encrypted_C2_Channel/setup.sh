#!/bin/bash
set -euo pipefail
PLAYER="player"; PASS="Player@123"
FLAG="HACKTIFY{ENCRYPTED_C2_AES256_$(hostname|sha256sum|cut -c1-8)}"
id "$PLAYER" &>/dev/null || { useradd -m -s /bin/bash "$PLAYER"; echo "$PLAYER:$PASS"|chpasswd; }
echo "$PLAYER ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/player-enc2; chmod 440 /etc/sudoers.d/player-enc2
mkdir -p /root/.flags && chmod 700 /root/.flags
echo "$FLAG" > /root/.flags/flag.txt && chmod 644 /root/.flags/flag.txt
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p /opt/enc-c2
cp "${SCRIPT_DIR}/encrypted_c2.py" /opt/enc-c2/
pip3 install pycryptodome --break-system-packages &>/dev/null || true
cat > /home/$PLAYER/README.txt << 'RMEOF'
=== T1573.001 Symmetric Encrypted C2 Channel ===
Login  : player / Player@123
Goal   : Operate an AES-256-CBC encrypted C2 channel.
Step 1 : Terminal 1 (C2 server): python3 /opt/enc-c2/encrypted_c2.py server
Step 2 : Terminal 2 (agent):     python3 /opt/enc-c2/encrypted_c2.py agent localhost
Step 3 : At C2> prompt, type: cat /root/.flags/flag.txt
Step 4 : Observe: traffic is AES-256 encrypted — wireshark shows only ciphertext
         Use wireshark/tcpdump to capture: tcpdump -i lo port 7777 -w /tmp/c2.pcap
RMEOF
chown $PLAYER:$PLAYER /home/$PLAYER/README.txt
echo "[+] T1573.001 setup complete."
