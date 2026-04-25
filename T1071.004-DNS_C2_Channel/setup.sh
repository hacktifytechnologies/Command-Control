#!/bin/bash
set -euo pipefail
PLAYER="player"; PASS="Player@123"
FLAG="HACKTIFY{DNS_C2_CHANNEL_$(hostname|sha256sum|cut -c1-8)}"
id "$PLAYER" &>/dev/null || { useradd -m -s /bin/bash "$PLAYER"; echo "$PLAYER:$PASS"|chpasswd; }
echo "$PLAYER ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/player-dns-c2; chmod 440 /etc/sudoers.d/player-dns-c2
mkdir -p /root/.flags && chmod 700 /root/.flags
echo "$FLAG" > /root/.flags/flag.txt && chmod 644 /root/.flags/flag.txt
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p /opt/dns-c2
cp "${SCRIPT_DIR}/dns_c2_server.py" "${SCRIPT_DIR}/dns_c2_agent.sh" /opt/dns-c2/
chmod 755 /opt/dns-c2/*
cat > /home/$PLAYER/README.txt << 'RMEOF'
=== T1071.004 DNS C2 Channel ===
Login  : player / Player@123
Goal   : Operate a DNS-based Command & Control channel.
Step 1 : Start DNS C2 server: sudo python3 /opt/dns-c2/dns_c2_server.py &
Step 2 : Start DNS agent:     bash /opt/dns-c2/dns_c2_agent.sh 127.0.0.1 5354 5 &
Step 3 : Test the channel manually:
         dig +short TXT beacon.c2.local @127.0.0.1 -p 5354 | tr -d '"' | base64 -d
Step 4 : The default command returns 'id' output. Modify dns_c2_server.py current_cmd
         to "cat /root/.flags/flag.txt" and observe the agent execute it.
RMEOF
chown $PLAYER:$PLAYER /home/$PLAYER/README.txt
echo "[+] T1071.004 setup complete."
