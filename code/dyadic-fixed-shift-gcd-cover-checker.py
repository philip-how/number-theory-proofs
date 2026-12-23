#!/usr/bin/env python3
"""Exact finite prime-square-cover barriers for both signs of shifts 3 and 5.
External input: Dorais–Klyve, no unknown base-two Wieferich prime below 6.7e15.
No raw factor bank or floating-point arithmetic.  Python integers only.
"""
from math import gcd, isqrt
import sys

D = 50000
Q0 = 6700000000000000 ** 2
S = 10**12
CASES = ((3, 43657, 3036, 126866266280),
         (5, 37777, 2687, 244470940632))

def order(p):
    d = v = p - 1
    q = 2
    while q*q <= v:
        if v % q == 0:
            while v % q == 0:
                v //= q
            while d % q == 0 and pow(2, d//q, p) == 1:
                d //= q
        q += 1
    if v > 1:
        while d % v == 0 and pow(2, d//v, p) == 1:
            d //= v
    assert pow(2, d, p) == 1
    return d

def fixed_bound(c, K):
    B = K + 3
    prime = bytearray(b'\x01')*(B+1)
    prime[:2] = b'\x00\x00'
    for p in range(2, isqrt(B)+1):
        if prime[p]:
            prime[p*p::p] = b'\x00'*((B-p*p)//p+1)
    fixed = []
    for p in range(3, B+1):
        if not prime[p] or c % p == 0:
            continue
        d = order(p)
        m = d if pow(2,d,p*p) == 1 else p*d
        assert m % p == 0 or p in (1093,3511)
        if pow(c,m,p*p) == 1 or pow(-c,m,p*p) == 1:
            fixed.append((p,m))
    for p in (1093,3511):
        if p > B and c % p:
            d = order(p)
            assert pow(2,d,p*p) == 1
            if pow(c,d,p*p) == 1 or pow(-c,d,p*p) == 1:
                fixed.append((p,d))
    return len(fixed), sum((S+m-1)//m for p,m in fixed)

# Cyclotomic values Φ_d(2), exact by the divisor product recurrence.
# d=1 cannot be the multiplicative order of 2 modulo an odd prime.
values = [1]*(D+1)
for d in range(1,D+1):
    a,r = divmod((1<<d)-1, values[d])
    assert r == 0 and a > 0
    for e in range(2*d,D+1,d):
        values[e] *= a
    values[d] = a

for c,K,expected_count,expected_fixed in CASES:
    fixed_count,fixed = fixed_bound(c,K)
    assert (fixed_count,fixed) == (expected_count,expected_fixed)
    max_gcd = 1
    max_row = (1,1)
    for d in range(2,D+1):
        a=values[d]
        b=pow(c,d,a)
        # For even d both signs give c^d−1. For odd d the second sign gives c^d+1.
        for sign in (1,) if d % 2 == 0 else (1,-1):
            g=gcd(a,b-sign)
            if g>max_gcd:
                max_gcd,max_row=g,(d,sign)
            assert g < Q0, (c,d,sign,g)
    upper = fixed + K*((S+D)//(D+1))
    assert upper < S
    print(c,'D',D,'K',K,'fixed_count',fixed_count,'fixed_upper',fixed,
          'max_gcd',max_gcd,'max_row',max_row,'total_upper',upper,flush=True)
