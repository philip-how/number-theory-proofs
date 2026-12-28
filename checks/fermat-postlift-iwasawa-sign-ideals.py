#!/usr/bin/env python3
# Independent exact finite coset-polynomial check of the postlift coefficient formula.
# SymPy is used only to choose a primitive root for a small rational prime.
from math import comb
from sympy import primitive_root

def order2(p):
    d,z=1,2%p
    while z!=1:z=2*z%p;d+=1
    return d

def bits(x,M,N):
    r=x%M;out=[]
    for _ in range(N):
        out.append(1 if 2*r<M else -1)
        r=2*r%M
    return out

def order_T(coeff,p):
    # Polynomial in Y, reduced modulo Y^p-1. Order in T=Y-1, modp.
    assert len(coeff)==p
    for j in range(p):
        if sum(coeff[r]*comb(r,j) for r in range(j,p))%p:
            return j
    return p

def check_lift(p):
    d=order2(p)
    if d%2:return
    N=d//2;M=p*p;n=N*p
    assert pow(2,N,p)==p-1 and pow(2,N,M)!=M-1 # h=1 samples
    # Independent full tame coefficient sums in base Y=1+p (mod p^2).
    g=int(primitive_root(p));delta=pow(g,p,M);gam=1+p
    assert pow(delta,p-1,M)==1 and pow(gam,p,M)==1
    coeff={k:[0]*p for k in range(1,p-1,2)}
    for j in range(p):
        x=pow(gam,j,M)
        for i in range(p-1):
            s=1 if 2*x<M else -1
            for k in coeff:coeff[k][j]=(coeff[k][j]+s*pow(g,i*k,p))%p
            x=x*delta%M
    nu={k:order_T(c,p) for k,c in coeff.items()}
    # Independent orbit-polynomial method.
    seen=set();reps=[]
    for x in range(1,M):
        if x%p==0 or x in seen:continue
        reps.append(x);r=x
        while r not in seen:
            seen.add(r);r=2*r%M
    assert len(reps)==(p-1)//d
    actual={l:p for l in range(1,d,2)}
    for x in reps:
        s=bits(x,M,n)
        # Check exact lower projection of p blocks.
        proj=[sum((-1)**ell*s[ell*N+j] for ell in range(p)) for j in range(N)]
        assert proj==bits(x%p,p,N)
        for l in actual:
            z=pow(2,-l,p)
            c=[0]*p;w=1
            for r in range(n):
                c[r%p]=(c[r%p]+w*s[n-1-r])%p
                w=w*z%p
            actual[l]=min(actual[l],order_T(c,p))
    expected={l:min(nu[k] for k in nu if k%d==l) for l in actual}
    assert actual==expected,(p,actual,expected)
    assert actual[d-1]==0
    bad={l:v for l,v in actual.items() if v}
    print(f"p={p}, d={d}, lifted N={n}, nonzero block defects={bad}",flush=True)

for p in [5,11,17,19,37,59,67,109]:
    check_lift(p)
# Genuine h=2 p1093 at first LIFTING level k=3 (nonlifting levels k=1,2).
p=1093;N=182;m=p*p;M=m*p
assert pow(2,N,m)==m-1 and pow(2,N,M)!=M-1
assert (pow(2,N*p,M)-1)%M==M-2  # 2^(Np)=-1 mod p^3
for x in [1,5,7,123456,m+1]:
    assert x%p
    accum=[0]*N;r=x%M
    for ell in range(p):
        for j in range(N):
            accum[j]+=(-1)**ell*(1 if 2*r<M else -1)
            r=2*r%M
    assert accum==bits(x%m,m,N)
    Kdigit=(pow(2,N*p,M*p)+1)//M
    assert Kdigit*(M-2*x)%p!=0
print("p1093 first lifted level k3: 5 complete length-198926 words checked; exact projection and special p-unit",flush=True)
print("PASS: independent tame measure and orbit-polynomial rank check")
