#!/bin/bash
set -euo pipefail
PLAYER="player"; PASS="Player@123"
FLAG="HACKTIFY{DATA_ENCODING_C2_$(hostname|sha256sum|cut -c1-8)}"
id "$PLAYER" &>/dev/null || { useradd -m -s /bin/bash "$PLAYER"; echo "$PLAYER:$PASS"|chpasswd; }
echo "$PLAYER ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/player-enc; chmod 440 /etc/sudoers.d/player-enc
mkdir -p /root/.flags && chmod 700 /root/.flags
echo "$FLAG" > /root/.flags/flag.txt && chmod 644 /root/.flags/flag.txt
# Create a series of encoded C2 messages for the player to decode and execute
mkdir -p /opt/encoded-c2
# Level 1: simple base64
echo "aWQ=" > /opt/encoded-c2/cmd1.b64           # id
echo "d2hvYW1p" > /opt/encoded-c2/cmd2.b64        # whoami
echo "Y2F0IC9yb290Ly5mbGFncy9mbGFnLnR4dA==" > /opt/encoded-c2/cmd3.b64  # cat /root/.flags/flag.txt
# Level 2: double-encoded
python3 -c "import base64; print(base64.b64encode(base64.b64encode(b'hostname').decode().encode()).decode())" > /opt/encoded-c2/cmd4.b64
# Level 3: hex + base64
python3 -c "import base64,codecs; print(base64.b64encode(codecs.encode(b'cat /root/.flags/flag.txt','hex')).decode())" > /opt/encoded-c2/cmd5.b64
chmod 644 /opt/encoded-c2/*
cat > /home/$PLAYER/README.txt << 'RMEOF'
=== T1132.001 Data Encoding – Base64 C2 ===
Login  : player / Player@123
Goal   : Decode and execute encoded C2 commands found in /opt/encoded-c2/
         Each file contains an encoded command. Decode and execute each.
         cmd1-3: single base64  cmd4: double base64  cmd5: hex+base64
Hints  : base64 -d, xxd -r -p, python3 -c "import base64; ..."
         Execute decoded command: bash -c "$(base64 -d cmd1.b64)"
         Flag is in cmd3.b64
RMEOF
chown $PLAYER:$PLAYER /home/$PLAYER/README.txt
echo "[+] T1132.001 setup complete."
