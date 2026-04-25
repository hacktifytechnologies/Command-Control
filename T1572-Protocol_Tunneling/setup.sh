#!/bin/bash
set -euo pipefail
PLAYER="player"; PASS="Player@123"
FLAG="HACKTIFY{PROTOCOL_TUNNELING_$(hostname|sha256sum|cut -c1-8)}"
id "$PLAYER" &>/dev/null || { useradd -m -s /bin/bash "$PLAYER"; echo "$PLAYER:$PASS"|chpasswd; }
echo "$PLAYER ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/player-tun; chmod 440 /etc/sudoers.d/player-tun
TUNNEL="tunnel_user"; TPASS="Tunnel@2024"
id "$TUNNEL" &>/dev/null || { useradd -m -s /bin/bash "$TUNNEL"; echo "$TUNNEL:$TPASS"|chpasswd; }
mkdir -p /root/.flags && chmod 700 /root/.flags
echo "$FLAG" > /root/.flags/flag.txt && chmod 644 /root/.flags/flag.txt
# Start an "internal service" only accessible via tunnel
python3 -m http.server 9292 --directory /root/.flags &>/dev/null &
echo $! > /tmp/internal_service.pid
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
grep -q "^PasswordAuthentication" /etc/ssh/sshd_config || echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config
systemctl restart ssh 2>/dev/null || service ssh restart 2>/dev/null || true
cat > /home/$PLAYER/README.txt << 'RMEOF'
=== T1572 Protocol Tunneling (SSH) ===
Login  : player / Player@123
Scenario: An "internal service" runs on port 9292 (only localhost-accessible).
          Tunnel access is via "tunnel_user" (pw: Tunnel@2024) SSH account.
Goal   : Use SSH tunneling to access the internal service and retrieve the flag.
Step 1 : Local port forward: ssh -L 19292:localhost:9292 -N -f tunnel_user@localhost
Step 2 : Access via tunnel: curl http://localhost:19292/flag.txt
Step 3 : Dynamic SOCKS: ssh -D 1080 -N -f tunnel_user@localhost
         proxychains curl http://localhost:9292/flag.txt
Step 4 : SSH over non-standard port / through proxy (concept)
RMEOF
chown $PLAYER:$PLAYER /home/$PLAYER/README.txt
echo "[+] T1572 setup complete."
