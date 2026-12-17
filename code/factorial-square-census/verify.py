"""Verify certificate witnesses independently with Python integer arithmetic."""
import argparse
from math import isqrt
from pathlib import Path

def primes(n):
    marks=bytearray(b'\x01')*(n+1)
    marks[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if marks[p]:
            marks[p*p:n+1:p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if marks[p]]

def factorial_mod(n,m):
    f=1
    for j in range(2,n+1):
        f=f*j%m
    return f

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('result');ap.add_argument('upper',type=int)
    ap.add_argument('--cmax',type=int,default=20)
    ap.add_argument('--brute',type=int,default=5000)
    a=ap.parse_args()
    rows=[tuple(map(int,l.split())) for l in Path(a.result).read_text().splitlines() if l]
    P=primes(a.upper)
    Pset=set(P)
    assert len(rows)==len(set(rows))
    for p,n,c in rows:
        assert p in Pset and 2<=n<p and 1<=c<=a.cmax
        assert (factorial_mod(n,p*p)+c)%(p*p)==0
    tiny=[]
    for p in P:
        if p>a.brute: break
        z=1
        for n in range(2,p):
            z=z*n%(p*p)
            for c in range(p*p-z,a.cmax+1,p*p): tiny.append((p,n,c))
    assert sorted(tiny)==sorted(r for r in rows if r[0]<=a.brute)
    print(f'Validated {len(rows)} witnesses; independently exhaustive for primes <= {min(a.upper,a.brute)}.')
    print(f'Sieve count {len(P)}; exact declared step count {sum(p-2 for p in P)}.')
    for p,n,c in rows:
        if p>250000 and all(c%(d*d) for d in range(2,isqrt(c)+1)):
            m=p**3
            print(f'p={p}, n={n}, c={c}: n! mod p^2 = {p*p-c}; (n!+c) mod p^3 = {(factorial_mod(n,m)+c)%m}.')
