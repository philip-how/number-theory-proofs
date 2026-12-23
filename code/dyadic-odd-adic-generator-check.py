#!/usr/bin/env python3
"""Exact finite modular checks for the tame and principal-unit ratio claims."""
from math import gcd, isqrt, lcm

def order(a,p):
    assert gcd(a,p)==1
    d=v=p-1;q=2
    while q*q<=v:
        if v%q==0:
            while v%q==0:v//=q
            while d%q==0 and pow(a,d//q,p)==1:d//=q
        q+=1
    if v>1:
        while d%v==0 and pow(a,d//v,p)==1:d//=v
    assert pow(a,d,p)==1
    return d

def val(x,p):
    assert x!=0
    k=0
    while x%p==0:x//=p;k+=1
    return k

def test(q,c,L,r):
    if c%q==0 or L%q==0:return (0,0)
    d=order(2,q);e=d//gcd(d,L)
    if e-1<=isqrt(q):return(0,0)
    # exact finite tame ratio subgroup order
    vals=[];x=pow(2,r,q);step=pow(2,L,q);safe=None;contact=None
    for j in range(e):
        n=r+j*L;v=(c+x)%q
        if v!=0:
            if safe is None:safe=n
            vals.append(v)
        else:contact=n
        x=x*step%q
    assert len(vals)>=e-1 and safe is not None
    base=pow(vals[0],-1,q);g=1
    for x in vals:
        g=lcm(g,order(x*base%q,q))
        if g==q-1:break
    assert g==q-1,(q,c,L,r,e,g)
    # Native depth h, exact for all tested primes.
    h=1
    while pow(2,d,q**(h+1))==1:h+=1
    k=h+2;M=q**k
    n=safe
    a=(pow(2,n,M)+c)%M;b=(pow(2,n+L*e,M)+c)%M
    w=b*pow(a,-1,M)%M
    assert val(w-1,q)==h
    assert pow(w,q**(k-h),M)==1 and pow(w,q**(k-h-1),M)!=1
    gain=0
    if h>=2 and contact is not None:
        # The theorem only asserts this gain at an exact-valuation-one hit.
        n=contact;M1=q*M
        a=(pow(2,n,M1)+c)%M1;b=(pow(2,n+L*e,M1)+c)%M1
        if a%q**2:
            assert a%q==b%q==0 and b%q**2
            w=(b//q)*pow(a//q,-1,M)%M
            assert val(w-1,q)==h-1
            assert pow(w,q**(k-h+1),M)==1 and pow(w,q**(k-h),M)!=1
            gain=1
    return(1,gain)

N=300;primes=[p for p in range(3,N+1) if all(p%j for j in range(2,isqrt(p)+1))]
primes += [1093,3511]
tests=0;gains=0
for q in primes:
    for c in [1,-1,3,-3,5,-5,7,-7,11,19]:
        for L in [1,2,3,4,5,6,17]:
            for r in [1,2,9]:
                a,b=test(q,c,L,r);tests+=a;gains+=b
print('verified',tests,'tame+principal generator cases, including',gains,'native-depth contact gains')
