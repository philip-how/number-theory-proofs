#!/usr/bin/env python3
"""Exact modular verification of the finite log-difference determinant formula.
This checks selected parameters; the proof is the alternating-polynomial argument.
"""
from math import factorial, log2
from itertools import product

def v2(x):
    if x == 0: return 10**100
    return (abs(x)&-abs(x)).bit_length()-1

def bareiss(A):
    a=[r[:] for r in A];n=len(a);s=1;z=1
    for k in range(n-1):
        if a[k][k]==0:
            i=next((i for i in range(k+1,n) if a[i][k]),None)
            if i is None:return 0
            a[k],a[i]=a[i],a[k];s=-s
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                b=a[i][j]*p-a[i][k]*a[k][j]
                a[i][j],r=divmod(b,z);assert r==0
        z=p
    return s*a[-1][-1]

def check(m,H,T,L,c):
    assert m>=2 and 1<=T<=H and L>0 and c%2
    E=T*m*(m+1)//2-v2(factorial(m))+H*m*(m-1)*(m+1)//6
    P=E+2;M=1<<P
    A=[]
    for i in range(m):
        r=T+i*H;row=[]
        for j in range(1,m+1):
            v=0;k=0
            # Coordinate of log beta_r - log beta_(r+L).
            # Term exponent before dividing 2-part of e is r e+k.
            while True:
                e=j+k*m;b=r*e+k-v2(e)
                # Universal lower bound monotonically increases with e.
                if r*e+k-(e.bit_length()-1)>=P:break
                if b<P:
                    odd=e>>v2(e);coef=pow(c,-k,M)*pow(odd,-1,M)%M
                    if (k+1)%2:coef=-coef
                    unit=(1-pow(2,L*e,M))%M
                    v=(v+(coef*unit<<b))%M
                k+=1
            row.append(v)
        A.append(row)
    det=bareiss(A)
    assert v2(det)==E,(m,H,T,L,c,E,v2(det))
    return E

tests=[]
for m in range(2,9):
    for H,T in [(1,1),(3,1),(5,3),(8,8)]:
        for L,c in [(1,3),(H,-5),(17*H,9),(123456789,3)]:
            tests.append((m,H,T,L,c))
for x in [(10,7,4,14,5),(11,3,2,999,-3),(12,5,1,5,7),
          (15,1,1,638820,3),(16,1,1,1755,-5)]:
    tests.append(x)
for params in tests:
    E=check(*params)
print('checked',len(tests),'exact determinants; last E',E)
