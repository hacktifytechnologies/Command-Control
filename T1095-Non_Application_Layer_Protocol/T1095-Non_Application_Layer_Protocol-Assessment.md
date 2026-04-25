# T1095 – Non-Application Layer Protocol | Assessment

## MCQ 1
Raw TCP C2 (T1095) evades detection better than HTTP C2 because:
A) TCP is faster than HTTP  B) There are no application-layer protocol markers (HTTP headers, DNS queries) for signature-based IDS to match  ✅
C) TCP bypasses firewalls  D) Raw TCP is always encrypted

## MCQ 2
A custom protocol using magic bytes (`\xDE\xAD\xBE\xEF`) helps because:
A) Magic bytes encrypt traffic  B) PCAP analysis requires knowing the magic bytes to parse the protocol; arbitrary traffic looks like random data  ✅
C) Magic bytes bypass NAT  D) Firewalls cannot inspect packets with magic bytes

## MCQ 3
Network detection of custom raw TCP C2 relies on:
A) Protocol signature matching  B) Behavioral analysis: unknown protocol on a port, regular connection patterns, payload entropy analysis  ✅
C) SSL inspection  D) DNS monitoring

## Fill 1
`struct.pack('>I', value)` packs an unsigned integer as:
**Answer:** Big-endian (network byte order) 4-byte unsigned integer

## Fill 2
`tcpdump -X` flag displays:
**Answer:** Packet payload in both hex and ASCII
