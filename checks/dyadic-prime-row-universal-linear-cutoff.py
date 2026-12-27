#!/usr/bin/env python3
"""Exact rational improvement of finite conditional CRT banks."""
from fractions import Fraction as F
from math import isqrt

def factor(n):
    for q in range(2,n+1):
        if q>n: break
        if n%q==0:
            v=0
            while n%q==0:
                n//=q;v+=1
            yield q,v

def check(joint):
    D=M=F(0)
    D=F(1)
    t={}
    U=F(0)
    selected=[]
    for p in range(3,101,2):
        if any(p%q==0 for q in range(3,isqrt(p)+1,2)):continue
        d,x=1,2%p
        while x!=1:
            x=2*x%p;d+=1
        assert pow(2,d,p*p)!=1
        fac=list(factor(d))
        phi=d
        B=F(1,p-1)
        u=F(0)
        for q,v in fac:
            phi=phi//q*(q-1)
            if q==2:
                e=v-int(joint)
                if e>=2:
                    u=F(1,2**(e-1))
                    if U<1:
                        B*=min(F(1),u/(1-U))
                continue
            den=(q-1-t.get(q,0))*q**(v-1)
            if den>1:
                B/=den
        w=F(1+int(joint and d%4==0),(p-1)*phi)
        if w<D*B:continue
        selected.append(p)
        D*=1-B;M+=w;U+=u
        for q,v in fac:
            if q>2:t[q]=t.get(q,0)+1
        t[p]=t.get(p,0)+1
    if joint:
        assert selected==[3,5,7,11,13,17,23,29,31,43,47,53,59,67,79,83,89]
        assert D==F(129454512228144410538836279,504054094890966804678574080)
        assert M==F(491452723,511935840)
        raw=F(1004413,10**6)+F(14,1000)
        W=F(13,864)
        assert D-(raw-M)-W>F(1833,10000)
    else:
        assert selected==[3,5,7,11,17,23,29,31,43,47,53,59,67,79,83,89]
        assert D==F(22198031090147138715782863,67893000536334304303644672)
        assert M==F(5546761667,7167101760)
        raw=F(826427,10**6)+F(7,1000)
        W=F(7,864)
        assert D-(raw-M)-W>F(2593,10000)
    print("PASS",("joint" if joint else "single"),"bank",selected,"D",D,"M",M)

if __name__=="__main__":
    check(False);check(True)
