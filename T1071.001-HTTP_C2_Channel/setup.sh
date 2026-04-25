#!/bin/bash
set -euo pipefail
PLAYER="player"; PASS="Player@123"
FLAG="HACKTIFY{HTTP_C2_CHANNEL_$(hostname|sha256sum|cut -c1-8)}"
id "$PLAYER" &>/dev/null || { useradd -m -s /bin/bash "$PLAYER"; echo "$PLAYER:$PASS"|chpasswd; }
echo "$PLAYER ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/player-c2; chmod 440 /etc/sudoers.d/player-c2
mkdir -p /root/.flags && chmod 700 /root/.flags
echo "$FLAG" > /root/.flags/flag.txt && chmod 644 /root/.flags/flag.txt
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p /opt/c2-lab
cp "${SCRIPT_DIR}/c2_server.py" "${SCRIPT_DIR}/c2_agent.py" /opt/c2-lab/
chmod 755 /opt/c2-lab/*.py
cat > /home/$PLAYER/README.txt << 'RMEOF'
=== T1071.001 HTTP C2 Channel ===
Login  : player / Player@123
Goal   : Set up and operate an HTTP-based C2 infrastructure.
Step 1 : Start C2 server: python3 /opt/c2-lab/c2_server.py &
Step 2 : Start agent:     python3 /opt/c2-lab/c2_agent.py &
Step 3 : Issue a task via operator:
         curl -X POST http://localhost:8080/task \
              -H "Content-Type: application/json" \
              -d '{"id":"1","cmd":"cat /root/.flags/flag.txt"}'
Step 4 : Check results: curl http://localhost:8080/results/list
RMEOF
chown $PLAYER:$PLAYER /home/$PLAYER/README.txt
echo "[+] T1071.001 setup complete."
