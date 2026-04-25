# T1572 – Protocol Tunneling | Assessment

## MCQ 1
SSH tunneling for C2 is effective because:
A) SSH is undetectable  B) SSH traffic appears legitimate and port 22 is commonly allowed; the actual C2 payload is hidden inside the encrypted SSH session  ✅
C) SSH tunnels bypass authentication  D) SSH cannot be logged

## MCQ 2
`iodine` tunnels IP traffic over which protocol?
A) HTTP  B) ICMP  C) DNS  ✅  D) SMTP

## MCQ 3
`ssh -D 1080` creates a dynamic proxy using which protocol?
A) HTTP proxy (CONNECT)  B) SOCKS5  ✅  C) VPN tunnel  D) SSH agent forwarding

## Fill 1
SSH flag to forward a local port to a remote host:port through the SSH connection:
**Answer:** `-L [local_port]:[remote_host]:[remote_port]`

## Fill 2
SSH flag to run in background without executing a remote command (pure port forwarding):
**Answer:** `-N -f`
