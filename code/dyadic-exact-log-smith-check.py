#!/usr/bin/env python3
"""Exact checks of all-order minor valuations and Smith factors of dyadic log rows.
Integer arithmetic only; all-order minor identity is proved separately.
"""
from itertools import combinations
from math import factorial
import random

def v2(x):
    return (abs(x)&-abs(x)).bit_length()-1 if x else 10**100

def bareiss(A):
    a=[r[:] for r in A];n=len(a);sgn=z=1
    for k in range(n-1):
        if not a[k][k]:
            i=next((i for i in range(k+1,n) if a[i][k]),None)
            if i is None:return 0
            a[k],a[i]=a[i],a[k];sgn=-sgn
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j],r=divmod(a[i][j]*p-a[i][k]*a[k][j],z)
                assert not r
        z=p
    return sgn*a[-1][-1]

def matrix(m,ts,c,L,P):
    Q=1<<P;A=[];cinv=pow(c,-1,Q)
    # Cache coefficients for all rows, with exact inverse of odd denominator.
    coeffs=[]
    for j in range(1,m+1):
        cur=[];cp=1;k=0;t=min(ts)
        while True:
            e=j+k*m
            if t*e+k-(e.bit_length()-1)>=P:break
            a=v2(e)
            coef=cp*pow(e>>a,-1,Q)%Q
            if (k+1)%2:coef=-coef
            if L is not None and L*e<P:coef=coef*(1-(1<<(L*e)))%Q
            cur.append((e,k-a,coef));cp=cp*cinv%Q;k+=1
        coeffs.append(cur)
    for t in ts:
        row=[]
        for cur in coeffs:
            ans=0
            for e,v,coef in cur:
                b=t*e+v
                if b<P:ans=(ans+(coef<<b))%Q
            row.append(ans)
        A.append(row)
    return A

def smith2(A,P):
    Q=1<<P;a=[r[:] for r in A];n=len(a);exps=[]
    for k in range(n):
        e,i,j=min((v2(a[i][j]),i,j) for i in range(k,n) for j in range(k,n))
        assert e<P
        a[k],a[i]=a[i],a[k]
        for row in a:row[k],row[j]=row[j],row[k]
        u=a[k][k]>>e;inv=pow(u,-1,Q)
        a[k]=[x*inv%Q for x in a[k]]
        assert a[k][k]==1<<e
        for i in range(k+1,n):
            assert a[i][k]%(1<<e)==0
            c=a[i][k]>>e
            a[i]=[(x-c*y)%Q for x,y in zip(a[i],a[k])]
            assert a[i][k]==0
        for j in range(k+1,n):
            assert a[k][j]%(1<<e)==0
            c=a[k][j]>>e
            for row in a:row[j]=(row[j]-c*row[k])%Q
            assert a[k][j]==0
        exps.append(e)
    assert exps==sorted(exps)
    return exps

def dp_cost(m,T,H,k):
    # columns increasing, row weights decreasing
    inf=10**100
    dp=[0]+[inf]*k
    for j in range(1,m+1):
        for s in range(k,0,-1):
            w=T+(k-s)*H
            dp[s]=min(dp[s],dp[s-1]+w*j-v2(j))
    return dp[k]

rng=random.Random(1102)
tests=[];minor_count=0
for m in range(2,11):
    for H,T in [(1,1),(3,1),(5,3)]:
        for c,L in [(3,None),(-5,H),(9,17*H),(3,123456789*H)]:
            tests.append((m,H,T,c,L))
for m,H,T,c,L in tests:
    E=T*m*(m+1)//2-v2(factorial(m))+H*m*(m-1)*(m+1)//6
    P=E+8
    ts=[T+i*H for i in range(m)]
    A=matrix(m,ts,c,L,P)
    pred=[0]+[dp_cost(m,T,H,k) for k in range(1,m+1)]
    assert pred[-1]==E
    exps=[b-a for a,b in zip(pred,pred[1:])]
    assert smith2(A,P)==exps,(m,H,T,c,L,exps)
    S=m*T+H*m*(m-1)//2-min(v2(m),T)
    assert exps[-1]==S
    # Test exact minor formulas with nonconsecutive rows too.
    t_ext=ts+[T+(m+2)*H,T+(m+7)*H]
    # Determine sufficient precision for the selected nonconsecutive minors.
    cases=[]
    for _ in range(10):
        k=rng.randrange(1,m+1)
        rr=sorted(rng.sample(range(m+2),k));cc=sorted(rng.sample(range(m),k))
        expected=sum(t_ext[i]*(j+1) for i,j in zip(rr,cc[::-1]))-sum(v2(j+1) for j in cc)
        cases.append((rr,cc,expected))
    P2=max(v for _,_,v in cases)+8
    B=matrix(m,t_ext,c,L,P2)
    for rr,cc,expected in cases:
        assert expected<P2
        observed=v2(bareiss([[B[i][j] for j in cc] for i in rr]))
        assert observed==expected,(m,H,T,c,L,rr,cc,observed,expected)
        minor_count+=1
print('verified',len(tests),'Smith lists,',minor_count,'nonconsecutive exact minors, last largest exponent',S)
