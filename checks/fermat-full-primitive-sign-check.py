#!/usr/bin/env python3
# Exact FULLY INTEGRAL primitive normalized row ideal, including rank primes and 2.
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form
from math import gcd,prod
X=sp.Symbol('X');Z=sp.ZZ

def ord2(M):
    d,z=1,2%M
    while z!=1:z=2*z%M;d+=1
    return d

def vp(a,p):
    v=0
    while a%p==0:a//=p;v+=1
    return v

def relative_h(p,k,u):
    M=p**k;gsize=(p-1)*p**(k-1);f=gsize//u;m=f//2
    assert gsize%u==0 and u%2
    g=int(sp.primitive_root(M)); K=[pow(g,f*j,M) for j in range(u)]
    V=[sum(2*(pow(g,j,M)*x%M)-M for x in K) for j in range(m)]
    num=abs(int(sp.Poly(X**m+1,X,domain=Z).resultant(sp.Poly.from_list(V[::-1],X,domain=Z))))
    a=0;v=u
    while v%p==0:v//=p;a+=1
    ram=k-a if v==1 else 0
    den=2**(m-1)*M**m//p**ram
    assert num%den==0
    return num//den

def check(p,k):
    M=p**k; d=ord2(M);n=d//2
    if d%2:return
    t=(M-M//p)//d
    R=sp.Poly(sp.cyclotomic_poly(d,X),X,domain=Z);degree=R.degree()
    A=2**n+1;B=int(R.eval(2));b=vp(B,p)
    target=B//p**min(k,b)
    polys=[];seen=set()
    for x in range(1,M):
        if x%p==0 or x in seen:continue
        y=x
        while y not in seen:seen.add(y);y=2*y%M
        digits=sp.Poly.from_list([0 if 2*(x*pow(2,j,M)%M)<M else 1 for j in range(n)],X,domain=Z)
        P=-sp.Poly(1,X)-sp.Poly(X-1,X)*digits
        polys.append(P)
    assert len(polys)==t
    D=gcd(*(abs(int(R.resultant(P))) for P in polys))
    cols=[]
    for P in polys:
        v=P.rem(R)
        for j in range(degree):
            c=v.all_coeffs();cols.append([0]*(degree-len(c))+c)
            v=(v*sp.Poly(X,X)).rem(R)
    H=hermite_normal_form(sp.Matrix(cols).T,D=D)
    idx=abs(prod(int(H[j,j]) for j in range(degree)))
    assert idx%target==0
    E=idx//target
    hfull=relative_h(p,k,1)
    assert hfull%E**t==0
    m=d
    while m%2==0:m//=2
    hlow=relative_h(p,k,m)
    assert t*vp(E,2)<=vp(hfull,2)-vp(hlow,2)
    print(f"p={p},k={k},d={d},t={t}, B={B}, p-depth={b}, index={idx}, E={E}",flush=True)

for p,k in [(3,1),(3,2),(3,3),(5,1),(5,2),(11,1),(11,2),(13,1),(17,1),(19,1),(37,1),(43,1),(67,1),(109,1),(157,1),(163,1),(281,1)]:
    check(p,k)
print("PASS: full primitive integral ideal index, all-prime correction, and dyadic class ratio")
