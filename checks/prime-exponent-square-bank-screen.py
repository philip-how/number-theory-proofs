#!/usr/bin/env python3
"""Exact finite reduced-phase square-bank certificate.

All computations are integer. NumPy is used only for vectorized array indexing,
integer arithmetic and comparisons. Modes: single, triple, joint, all.
"""
import argparse
from math import gcd,isqrt
import numpy as np

def bank(pmax):
    out=[]
    for p in range(3,pmax+1,2):
        if any(p%d==0 for d in range(3,isqrt(p)+1,2)):
            continue
        d,x=1,2%p
        while x!=1:
            x=2*x%p
            d+=1
        m=p*p
        if pow(2,d,m)==1:
            continue  # not ordinary
        L=p*d
        table=np.full(m,-1,dtype=np.int32)
        x=1
        for r in range(L):
            if gcd(r,L)==1:
                assert table[x]==-1
                table[x]=r
            x=2*x%m
        assert x==1
        out.append((p,d,m,L,table))
    return out

def single_check(H=10**9, pmax=317, block=50_000_000):
    # Signed odd y in (-H,H) excluding ±1, goal 2^r=y (mod p^2).
    B=bank(pmax)
    residue_lists=[np.flatnonzero(t>=0).tolist() for p,d,m,L,t in B]
    covered=0; hist={p:[0,0] for p,d,m,L,t in B if p>47}
    for lo in range(-H+1,H,2*block):
        n=min(block,(H-lo+1)//2)
        arr=bytearray(b'\1')*n
        for e in (-1,1):
            if lo<=e<lo+2*n:
                arr[(e-lo)//2]=0
        covered+=sum(arr)
        for (p,d,m,L,t),rs in zip(B,residue_lists):
            if p>47:break
            inv=(m+1)//2
            for a in rs:
                k=((a-lo)*inv)%m
                if k<n:
                    arr[k::m]=b'\0'*(1+(n-1-k)//m)
        y=lo+2*np.flatnonzero(np.frombuffer(arr,dtype=np.uint8))
        for p,d,m,L,t in B:
            if p<=47:continue
            y=y[t[y%m]<0]
            hist[p][0]+=int(np.count_nonzero(y<0))
            hist[p][1]+=int(np.count_nonzero(y>0))
            if not len(y):break
        assert len(y)==0, y[:100]
    assert covered==H-2, covered
    assert hist[277][0]==0 and hist[317]==[0,0]
    print("PASS single:",covered,"signed targets,",pmax,
          "last negative/positive counts:",
          [(p,hist[p]) for p in (271,277,313,317)],flush=True)

def greedy_check(H,pmax,K,joint,block=500_000):
    B=bank(pmax)
    period=np.array([b[3] for b in B],dtype=np.int32)
    primes=np.array([b[0] for b in B],dtype=np.int64)
    low=3 if joint else -H+1
    checked=0;max_used=0
    for lo in range(low,H,2*block):
        n=min(block,(H-lo+1)//2)
        y=lo+2*np.arange(n,dtype=np.int64)
        if not joint:
            y=y[(y!=1)&(y!=-1)]
        checked+=len(y)
        idx=np.full((K-1,len(y)),-1,dtype=np.int16)
        phase=np.zeros(idx.shape,dtype=np.int32)
        count=np.zeros(len(y),dtype=np.int8)
        for j,(p,d,m,L,table) in enumerate(B):
            target=np.where(count%2==0,y,-y) if joint else y
            h=table[target%m]
            hit=np.flatnonzero(h>=0)
            for z in range(K-1):
                if not len(hit):break
                mask=count[hit]>z
                q=hit[mask]
                old=idx[z,q]
                g=np.gcd(L,period[old])
                good=(h[q]%g==phase[z,q]%g)&(d%(primes[old]**2)!=0)
                keep=np.ones(len(hit),dtype=np.bool_)
                keep[mask]=good
                hit=hit[keep]
            if len(hit):
                for z in range(K-1):
                    q=hit[count[hit]==z]
                    idx[z,q]=j
                    phase[z,q]=h[q]
                count[hit]+=1
                done=count==K
                if np.any(done):
                    max_used=max(max_used,p)
                keep=~done
                y=y[keep];idx=idx[:,keep];phase=phase[:,keep];count=count[keep]
            if not len(y):break
        assert len(y)==0, list(zip(y[:100].tolist(),count[:100].tolist()))
    assert checked==(H//2-1 if joint else H-2),checked
    print("PASS",("joint" if joint else "signed"),"K",K,
          "targets",checked,"max selected prime",max_used,flush=True)

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("single","triple","joint","all"),default="all",nargs="?")
    m=parser.parse_args().mode
    if m in ("single","all"):single_check()
    if m in ("triple","all"):greedy_check(10**7,479,3,False)
    if m in ("joint","all"):greedy_check(10**7,887,6,True)
