#!/usr/bin/env python3
"""Exact integer raw masses and greedy CRT banks for X log X cutoffs."""
from math import isqrt
from fractions import Fraction as F

N=10**6; DEN=10**12
spf=list(range(N+1))
for p in range(2,isqrt(N)+1):
    if spf[p]==p:
        for j in range(p*p,N+1,p):
            if spf[j]==j:spf[j]=p

def factor(n):
    while n>1:
        q=spf[n];v=0
        while n%q==0:
            n//=q;v+=1
        yield q,v

S=[0,0];small=[];W=[];count=0
for p in range(3,N+1,2):
    if spf[p]!=p:continue
    d=p-1
    for q,v in factor(p-1):
        while d%q==0 and pow(2,d//q,p)==1:d//=q
    assert pow(2,d,p)==1
    assert all(pow(2,d//q,p)!=1 for q,v in factor(d))
    if pow(2,d,p*p)==1:
        W.append((p,d));continue
    den=p*d
    S[int(d%2==0)]+=(DEN+den-1)//den
    count+=1
    if p<=100:small.append((p,d))
assert count==78495 and W==[(1093,364),(3511,1755)]
assert S==[65316384362,252017421974]
assert sum(S)<F(317334,10**6)*DEN
assert sum(S)+S[1]<F(569352,10**6)*DEN

def check(joint):
    D=F(1);M=F(0);prior={};selected=[]
    for p,d in small:
        e=d//2 if (joint and d%2==0) else d
        B=F(1,p)
        for q,v in factor(e):
            den=(q-prior.get(q,0))*q**(v-1)
            if den>1:B/=den
        w=F(1,p*e)
        if w<D*B:continue
        selected.append(p)
        D*=1-B;M+=w
        for q,v in factor(e):
            prior[q]=prior.get(q,0)+1
        prior[p]=prior.get(p,0)+1
    if joint:
        assert selected==[3,5,7,11,23,31,43,47,59,83,89]
        assert D==F(48653141841720,91358063926789)
        assert M==F(16173052474890173,31362241813148442)
        # Tail <0.001 is proved separately in the analytic note.
        raw=F(569352,10**6)+F(1,1000)
        assert D+M-raw-F(2,364)-F(1,1755)>F(4718,10000)
    else:
        assert selected==[3,23,31,47,89]
        assert D==F(134995539,164036345)
        assert M==F(176192129,984218070)
        # Tail <0.0005 is proved separately in the analytic note.
        raw=F(317334,10**6)+F(5,10000)
        assert D+M-raw-F(1,364)-F(1,1755)>F(6808,10000)
    print("PASS",("joint" if joint else "single"),"bank",selected,"D",D,"M",M)

print("PASS ordinary",count,"ceilings",S,"Wieferich",W)
check(False);check(True)
