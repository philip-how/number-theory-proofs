#!/usr/bin/env python3
"""Exact integer/rational census for the universal prime-row ordinary mass."""
from math import isqrt
from fractions import Fraction as F

N=10**6
DEN=10**12
spf=list(range(N+1))
phi=list(range(N+1))
for p in range(2,isqrt(N)+1):
    if spf[p]==p:
        for j in range(p*p,N+1,p):
            if spf[j]==j:
                spf[j]=p
for p in range(2,N+1):
    if spf[p]==p:
        for j in range(p,N+1,p):
            phi[j]-=phi[j]//p

def factor(n):
    while n>1:
        q=spf[n]
        v=0
        while n%q==0:
            n//=q
            v+=1
        yield q,v

S=[0,0,0]
W=[]
ordinary=0
D=F(1)
M=F(0)
prior={}
small=[]
for p in range(3,N+1,2):
    if spf[p]!=p:continue
    d=p-1
    for q,v in factor(p-1):
        while d%q==0 and pow(2,d//q,p)==1:
            d//=q
    assert pow(2,d,p)==1
    assert all(pow(2,d//q,p)!=1 for q,v in factor(d))
    if pow(2,d,p*p)==1:
        W.append((p,d,phi[d]))
        continue
    wden=(p-1)*phi[d]
    j=0 if d%2 else (1 if d%4 else 2)
    S[j]+=(DEN+wden-1)//wden  # exact ceiling
    ordinary+=1
    if p>59:continue
    B=F(1,p-1)
    for q,v in factor(d):
        if q==2:continue
        remaining=q-1-prior.get(q,0)
        den=q**(v-1)*remaining
        if remaining>0 and den>1:
            B/=den
    D*=1-B
    M+=F(1+(d%4==0),wden)
    for q,v in factor(d):
        if q>2:
            prior[q]=prior.get(q,0)+1
    prior[p]=prior.get(p,0)+1
    small.append((p,d,B))

assert ordinary==78495
assert S==[105962754429,542477222526,177986371009]
assert W==[(1093,364,144),(3511,1755,864)]
assert D==F(791054107123879685,3537052712224948224)
assert M==F(11186987,11445720)
assert sum(S)+S[2]<F(1004413,10**6)*DEN
# This final comparison uses the separately proved analytic tail <0.014.
cut=F(1004413,10**6)+F(14,1000)
assert D-(cut-M)-F(13,864)>F(1675,10000)
print("PASS ordinary",ordinary,"ceiling masses",S,"Wieferich",W)
print("Small-prime conditional factors",small)
print("Exact finite-safe mass",D,"subtracted raw mass",M)
print("PASS analytic-bound comparison >0.1675 before last cutoff error")
