#!/bin/bash
set -euo pipefail
PLAYER="player"; PASS="Player@123"
FLAG="HACKTIFY{EXTERNAL_PROXY_C2_$(hostname|sha256sum|cut -c1-8)}"
id "$PLAYER" &>/dev/null || { useradd -m -s /bin/bash "$PLAYER"; echo "$PLAYER:$PASS"|chpasswd; }
echo "$PLAYER ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/player-proxy; chmod 440 /etc/sudoers.d/player-proxy
mkdir -p /root/.flags && chmod 700 /root/.flags
echo "$FLAG" > /root/.flags/flag.txt && chmod 644 /root/.flags/flag.txt
# Start a backend C2 "target" on port 9393 (simulate real C2)
python3 -m http.server 9393 --directory /root/.flags &>/dev/null &
echo $! > /tmp/c2_backend.pid
# Simple Python CONNECT proxy
cat > /opt/simple_proxy.py << 'PRXEOF'
#!/usr/bin/env python3
"""Simple HTTP CONNECT proxy — T1090.002 External Proxy demo"""
import socket, threading, select

def handle_client(client):
    try:
        data = client.recv(4096).decode(errors='ignore')
        if data.startswith('CONNECT'):
            host_port = data.split(' ')[1]
            host, port = host_port.rsplit(':', 1)
            srv = socket.socket()
            srv.connect((host, int(port)))
            client.send(b'HTTP/1.1 200 Connection established\r\n\r\n')
            while True:
                r, _, _ = select.select([client, srv], [], [], 5)
                if client in r:
                    d = client.recv(4096)
                    if not d: break
                    srv.send(d)
                if srv in r:
                    d = srv.recv(4096)
                    if not d: break
                    client.send(d)
        elif data.startswith('GET') or data.startswith('POST'):
            # Forward to backend
            srv = socket.socket()
            srv.connect(('localhost', 9393))
            srv.send(data.encode())
            response = srv.recv(65536)
            client.send(response)
            srv.close()
    except: pass
    finally: client.close()

s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('0.0.0.0', 8118)); s.listen(10)
print("[*] Proxy on port 8118. Route traffic: curl -x http://localhost:8118 http://localhost:9393/flag.txt")
while True:
    c, _ = s.accept()
    threading.Thread(target=handle_client, args=(c,), daemon=True).start()
PRXEOF
chmod 755 /opt/simple_proxy.py
cat > /home/$PLAYER/README.txt << 'RMEOF'
=== T1090.002 External Proxy for C2 ===
Login  : player / Player@123
Goal   : Route C2 traffic through a proxy to obscure the true C2 destination.
Step 1 : Start proxy: python3 /opt/simple_proxy.py &
Step 2 : Start C2 backend: (already running on port 9393)
Step 3 : Route traffic through proxy:
         curl -x http://localhost:8118 http://localhost:9393/flag.txt
         curl --proxy http://localhost:8118 http://localhost:9393/flag.txt
Step 4 : Understand: firewall sees traffic to proxy (localhost:8118), not to true C2 (9393)
RMEOF
chown $PLAYER:$PLAYER /home/$PLAYER/README.txt
echo "[+] T1090.002 setup complete."
