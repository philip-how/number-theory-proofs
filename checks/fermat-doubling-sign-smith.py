#!/usr/bin/env python3
from collections import Counter
from math import isqrt

def ord2(p):
    z,d=2%p,1
    while z!=1:
        z=z*2%p;d+=1
    return d

def depth(z,p):
    if z==0: return 3 # truncated valuation at p^3
    v=0
    while z%p==0:
        z//=p;v+=1
    return v

def bernoulli(p):
    # B_m mod p for 0 <= m <= p-3, recurrence only p-unit denominators.
    B=[1]
    inv=[0]+[pow(j,-1,p) for j in range(1,p)]
    for m in range(1,p-2):
        c,s=1,0
        for j in range(m):
            s=(s+c*B[j])%p
            c=c*(m+1-j)*inv[j+1]%p
        B.append(-s*inv[m+1]%p)
    return B

def direct_smith(p,d):
    # Unit elimination over Z/p^2; residual depth-one pivots reduced mod p.
    # Full check for samples whose nonunit pivots have exact depth one.
    n=d//2;R=p*p
    xs=[pow(2,j,p) for j in range(n)]
    A=[[1 if 2*(x*y%p)<p else R-1 for y in xs] for x in range(1,p)]
    b=0
    for j in range(n):
        piv=next((i for i in range(b,len(A)) if A[i][j]%p),None)
        if piv is None: continue
        A[b],A[piv]=A[piv],A[b]
        a=A[b];u=pow(a[j],-1,R)
        for k in range(n):a[k]=a[k]*u%R
        for i in range(b+1,len(A)):
            v=A[i][j]
            if v:
                row=A[i]
                for k in range(n):
                    row[k]=(row[k]-v*a[k])%R
        b+=1
    # All residual matrix entries divisible p. Reduction after dividing p counts exact depth-one pivots.
    Q=[[v//p for v in row] for row in A[b:]]
    assert all(v%p==0 for row in A[b:] for v in row)
    c=0
    for j in range(n):
        piv=next((i for i in range(c,len(Q)) if Q[i][j]%p),None)
        if piv is None:continue
        Q[c],Q[piv]=Q[piv],Q[c]
        a=Q[c];u=pow(a[j],-1,p)
        for k in range(n):a[k]=a[k]*u%p
        for i in range(c+1,len(Q)):
            v=Q[i][j]
            if v:
                row=Q[i]
                for k in range(n):row[k]=(row[k]-v*a[k])%p
        c+=1
    return b,c

def check(p):
    assert p>2 and all(p%q for q in range(2,isqrt(p)+1))
    d=ord2(p)
    if d%2:return
    n=d//2;t=(p-1)//d;R=p**3
    h=depth((pow(2,d,R)-1)%R,p)
    T=[0]*(p-1);F=[0]*(p-1)
    for x in range(1,p):
        w=pow(x,p*p,R)
        u=1;s=1 if 2*x<p else -1
        for k in range(p-1):
            T[k]=(T[k]+x*u)%R
            F[k]=(F[k]+s*u)%R
            u=u*w%R
    w2=pow(2,p*p,R)
    B=bernoulli(p)
    irregular=[]
    for k in range(1,p-1,2):
        assert (p*F[k]+2*(2-pow(w2,-k,R))*T[k])%R==0
        if k==p-2:
            assert T[k]%p==p-1
        else:
            assert T[k]%p==0
            assert T[k]//p%p == B[k+1]*pow(k+1,-1,p)%p
            if B[k+1]==0:irregular.append(k+1)
    vals=[]
    extras=[]
    for l in range(1,d,2):
        v=min(depth(F[k],p) for k in range(l,p-1,d))
        vals.append(v)
        if l==d-1:
            assert v==h-1
        else:
            bad=all(B[k+1]==0 for k in range(l,p-1,d))
            assert (v>0)==bad
            if bad:extras.append(l)
    assert sum(v>0 for v in vals)<=int(h>=2)+len(irregular)//t
    b,c=direct_smith(p,d)
    assert (b,c)==(vals.count(0),vals.count(1)),(p,b,c,Counter(vals))
    print(f"p={p} d={d} t={t} h={h} irregular={irregular} extra={extras} Smith={dict(sorted(Counter(vals).items()))}")
    return vals

for p in [3,5,11,13,17,19,37,59,67,109,157,1093]:
    check(p)
print("PASS: direct integer elimination, exact Fourier/depth identities, Bernoulli progression classification")
