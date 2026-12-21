#!/usr/bin/env python3
"""Verify outputs of factorial-all-good-prime-sieve.cpp at P=C=100000."""
from pathlib import Path
rows=[tuple(map(int,x.split())) for x in Path("prime_counts.txt").read_text().splitlines()]
prime=[True]*100001
prime[0]=prime[1]=False
for p in range(2,317):
    if prime[p]:
        for n in range(p*p,100001,p):
            prime[n]=False
assert [p for p,_,_ in rows]==[p for p in range(2,100001) if prime[p]]
assert len(rows)==9592
a=b=d=1
for p,v,w in rows:
    assert 1<=w<=v<=p*p
    a*=p*p-v
    b*=p*p-w
    d*=p*p
assert a*10**9<4763182*d
assert b*10**9<13243543*d
out=Path("survivors.txt").read_text().splitlines()
A=[int(x.split()[1]) for x in out if x.startswith('a ')]
B=[int(x.split()[1]) for x in out if x.startswith('b ')]
assert len(A)==115 and min(A)==209
assert len(B)==308 and min(B)==209
print("Exact CRT upper densities below 0.004763182 and 0.013243543.")
print("Finite screen survivors: 115 (n>=1), 308 (n>=2); both minima 209.")
