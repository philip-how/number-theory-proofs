#!/usr/bin/env python3
"""Exact integer verifier for the finite shifted-factorial spectral cutoff."""
from math import isqrt

SCALE = 10**16
TERMS = 20

def lower_log_ratio(a, b):
    # For z=a/b in [0,1/3], log((1+z)/(1-z)) is this series.
    # Each quotient rounds down by <1 unit; the tail is <1 unit.
    assert 0 <= 3*a <= b
    aa,bb = a*a,b*b
    ap,bp = a,b
    total = 0
    for j in range(TERMS):
        total += (2*SCALE*ap)//((2*j+1)*bp)
        ap,bp = ap*aa,bp*bb
    return total

L2 = lower_log_ratio(1,3)
assert 3*SCALE < 3**(2*TERMS+1)

def log_bounds(n):
    k=n.bit_length()-1
    r=1<<k
    lo=k*L2+lower_log_ratio(n-r,n+r)
    hi=lo+(k+1)*(TERMS+1)
    return lo,hi

# Exact eighth/square-root brackets around the published coefficient.
Q=10**12
def root_interval(x,y,d):
    lo,hi=0,2*Q+1
    while hi-lo>1:
        mid=(lo+hi)//2
        if y*mid**d <= x*Q**d: lo=mid
        else: hi=mid
    return lo,hi
am,ap=root_interval(3,4,8)
bm,bp=root_interval(1,12,8)
sm,sp=root_interval(13,4,2)
BLO,BHI,D=4713460,4713461,10**7
assert 4*D*((am+bm)*sm-2*Q*Q) >= 9*BLO*Q*Q
assert 4*D*((ap+bp)*sp-2*Q*Q) <= 9*BHI*Q*Q

N=22000
prime=bytearray(b'\1')*(N+1)
prime[:2]=b'\0\0'
for p in range(2,isqrt(N)+1):
    if prime[p]:
        prime[p*p:N+1:p]=b'\0'*((N-p*p)//p+1)
th_lo=[0]*(N+1)
th_hi=[0]*(N+1)
factorial_lo=0
minimum=None
for n in range(2,N+1):
    lo,hi=log_bounds(n)
    factorial_lo+=lo
    th_lo[n]=th_lo[n-1]+prime[n]*lo
    th_hi[n]=th_hi[n-1]+prime[n]*hi
    lower=((3*BLO-D)*factorial_lo
           -3*(D+BHI)*th_hi[n]+3*(D-BHI)*th_lo[n//2]
           -8*(3*D*SCALE))
    if n>=16302:
        assert lower>0,n
        if minimum is None or lower<minimum[0]: minimum=(lower,n)
print("Certified both signs, n=16302 through n=22000 inclusive.")
print("Number of checked rows:",N-16302+1)
print("Smallest certified lower bound exceeds",minimum[0]//(3*D*SCALE),
      "at row",minimum[1])
