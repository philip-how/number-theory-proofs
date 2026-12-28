#!/usr/bin/env python3
# Exact resultant certificates for the genuine singleton p=1093, and
# relative class numbers of proper CM subfields from odd coset sums.
import sympy as sp
from math import gcd, prod, isqrt
X=sp.Symbol('X')
Z=sp.ZZ

def strip(a,S):
    a=abs(int(a))
    while (g:=gcd(a,S))>1:a//=g
    return a

def sign_polynomial(M,N,x):
    s=[1 if 2*(x*pow(2,j,M)%M)<M else -1 for j in range(N)]
    return sp.Poly.from_list(s,X,domain=Z)

def orbit_reps(p):
    seen=set(); reps=[]
    for x in range(1,p):
        if x in seen:continue
        reps.append(x);y=x
        while y not in seen:
            seen.add(y);y=2*y%p
    return reps

def cm_class(p,u):
    # u odd, subgroup order u. Q=1, w=2 except full w=2p.
    assert (p-1)%u==0 and u%2
    f=(p-1)//u;m=f//2
    g=int(sp.primitive_root(p));K=[pow(g,f*j,p) for j in range(u)]
    V=[]
    for a in range(m):
        z=pow(g,a,p)
        V.append(sum(2*(z*k%p)-p for k in K))
    P=sp.Poly(X**m+1,X,domain=Z)
    F=sp.Poly.from_list(V[::-1],X,domain=Z)
    num=abs(int(P.resultant(F)))
    den=2**(m-1)*p**(m-(u==1))
    assert num%den==0
    h=num//den
    print(f"CM p={p} u={u} degree={f} h^-={h}",flush=True)
    return h

p=1093;N=182;d=2*N;A=2**N+1;S=2*d
assert all(p%j for j in range(2,isqrt(p)+1))
assert pow(2,N,p**2)==p**2-1 and pow(2,N,p**3)!=p**3-1
assert pow(2,d,p)==1 and all(pow(2,d//q,p)!=1 for q in [2,7,13])
reps=orbit_reps(p);assert reps==[1,5,7]
polys=[sign_polynomial(p,N,x) for x in reps]
x2=(p*p-1)//2
P2=sign_polynomial(p*p,N,x2)
assert int(P2.eval(2))==A//(p*p)
for Q in [sp.Poly(X**N+1,X,domain=Z),sp.Poly(sp.cyclotomic_poly(d,X),X,domain=Z)]:
    AS=strip(Q.eval(2),S)
    D=gcd(*(abs(int(Q.resultant(P))) for P in polys))
    assert strip(D,S)==AS//p
    D2=gcd(D,abs(int(Q.resultant(P2))))
    assert strip(D2,S)==AS//(p*p)
    print(f"degree={Q.degree()}, index k1={strip(D,S)}, index k2={strip(D2,S)}, E1=E2=1",flush=True)
for pp,u in [(7,3),(17,1),(43,3),(109,3),(157,3),(331,11),(1093,3)]:
    cm_class(pp,u)
print("PASS: exact resultant certificates for nonlifting singleton tower and proper CM class products",flush=True)
