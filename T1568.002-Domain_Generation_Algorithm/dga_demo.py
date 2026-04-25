#!/usr/bin/env python3
"""
T1568.002 – Domain Generation Algorithm (DGA) Demonstration
Generates pseudo-random domains based on a seed (date/counter).
Attackers pre-register a small number; defenders can't block all possibilities.
"""
import hashlib, datetime, sys

def generate_dga_domains(date=None, count=10, tld=".com"):
    """Generate domains for a given date using DGA algorithm."""
    if date is None:
        date = datetime.date.today()
    seed = f"HacktifyC2Seed_{date.year}_{date.month}_{date.day}"
    domains = []
    for i in range(count):
        h = hashlib.md5(f"{seed}_{i}".encode()).hexdigest()
        # Use first 12 chars for domain name
        domain = h[:12] + tld
        domains.append(domain)
    return domains

def main():
    today = datetime.date.today()
    print(f"[*] DGA Domain Generation – Seed: {today}")
    print(f"[*] These domains would be pre-registered by attacker:")
    print()
    domains = generate_dga_domains(today, 20)
    for i, d in enumerate(domains):
        mark = " ← attacker registers THIS one" if i == 0 else ""
        print(f"  {i+1:2d}. {d}{mark}")
    print()
    print(f"[*] Agent logic: try each until one resolves → that's the active C2")
    print(f"[*] Defenders must block ALL 20 domains (or predict tomorrow's list)")
    print()
    print(f"Tomorrow's first domain: {generate_dga_domains(today + datetime.timedelta(days=1), 1)[0]}")

if __name__ == '__main__':
    main()
