#!/usr/bin/env python3
"""Exact rational/integer verification of optimized cyclic factorial cutoff.
No floating point enters the inequalities.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

S=10**16
Q=10**12
TERMS=20
q=F(84,25)
Cmax=80
N=22000

def low_log_series(a,b):
    assert 0<=3*a<=b
    aa,bb=a*a,b*b
    ap,bp=a,b
    result=0
    for j in range(TERMS):
        result+=(2*S*ap)//((2*j+1)*bp)
        ap,bp=ap*aa,bp*bb
    return result

assert 3*S<3**(2*TERMS+1)
LO2=low_log_series(1,3)

@lru_cache(None)
def log_bound_ratio(a,b=1):
    assert a>=b>0
    k=0
    while a>=2*b:
        b*=2;k+=1
    lo=k*LO2+low_log_series(a-b,a+b)
    return lo,lo+(k+1)*(TERMS+1)

def ratlog(x):
    return tuple(F(v,S) for v in log_bound_ratio(x.numerator,x.denominator))

# Prove the doubled archimedean overhead is <381/100.
_,L2=ratlog(F(2));_,L3=ratlog(F(3));_,L6=ratlog(F(6))
_,Lq=ratlog(q);lm,_=ratlog(q-1)
budget=2*Lq+2*(q/(q-1)*Lq-lm)-F(483,100)
C_arch=F(2,3)*L2+F(1,500)+L3+2*max(F(0),L6+budget)
C=F(381,100)
assert C_arch<C

# A_s lower bounds: A_short^8=q^4*3/4; A_long^8=q^4/12.
ash=F(1768285137239,Q)
alo=F(1343606149682,Q)
assert 1<ash and ash**8<q**4*F(3,4)
assert 1<alo and alo**8<q**4/F(12)
ash_hi=F(1768286,10**6);alo_hi=F(1343607,10**6)
assert ash_hi**8>q**4*F(3,4) and alo_hi**8>q**4/F(12)
assert (ash_hi**2+alo_hi**2-2)/(2*(q-1))<F(5,8)

@lru_cache(None)
def flag(depth2,short):
    # depth = depth2/2, d=depth-1, c within [d,depth].
    M=F(depth2,2);d=M-1
    assert d>=0
    A=ash if short else alo
    c=min(M,d*(1+A*A)/2)
    assert d<=c<=M
    sq=d*(2*c-d)
    sqrtlo=F(isqrt(sq.numerator*Q*Q//sq.denominator),Q)
    assert sqrtlo**2<=sq
    G=2*(A*sqrtlo-c)/(q-1)
    return G.numerator*Q//G.denominator

def score(p,k):
    # Placeholder at small invalid wild depths: used only while building
    # the sums, never in the checked rows (asserted below).
    if p==2:
        if k<4:return 0
        return flag(k-2,True)+flag(k-2,False)
    if p==3:
        if k<5:return 0
        return Q+flag(k-3,True)+flag(k-1,False)
    if k==0:return 0
    if k==1:return -Q
    return flag(k,True)+flag(k,False)

spf=list(range(N+1))
for p in range(2,isqrt(N)+1):
    if spf[p]==p:
        for j in range(p*p,N+1,p):
            if spf[j]==j:spf[j]=p

def factors(n):
    out=[]
    while n>1:
        p=spf[n];a=0
        while n%p==0:n//=p;a+=1
        out.append((p,a))
    return out

def contribution(p,k):
    v=score(p,k)
    if v==0:return 0
    lo,hi=log_bound_ratio(p)
    return v*(lo if v>=0 else hi)

all_factors=[factors(c) for c in range(Cmax+1)]
correction_log=[log_bound_ratio(max(1,c))[0] for c in range(Cmax+1)]
exps=[0]*(N+1)
g=0;facthi=0;minimum=None;checked=0
min_uniform=None;min_thirds=None
for n in range(2,N+1):
    facthi+=log_bound_ratio(n)[1]
    for p,a in factors(n):
        old=exps[p];new=old+a;exps[p]=new
        g+=contribution(p,new)-contribution(p,old)
    if n<5127:continue
    # Uniform score-loss bounds (independently derived in the proof):
    # for |c| <= n/3, loss <= (5/8-1/3) log |c|;
    # for |c| <= n, loss <= (1-1/3) log |c|.
    base=3*g-Q*facthi-(3*Q*S*C.numerator)//C.denominator
    if n>=5129:
        lo3=8*base-7*Q*log_bound_ratio(n,3)[1]
        assert lo3>0,n
        if min_thirds is None or lo3<min_thirds[0]:min_thirds=(lo3,n)
    if n>=5131:
        lu=base-2*Q*log_bound_ratio(n)[1]
        assert lu>0,n
        if min_uniform is None or lu<min_uniform[0]:min_uniform=(lu,n)
    for c in range(1,Cmax+1):
        assert exps[2]-(dict(all_factors[c]).get(2,0))>=4
        assert exps[3]-(dict(all_factors[c]).get(3,0))>=5
        total=g
        for p,a in all_factors[c]:
            old=exps[p];new=old-a
            assert new>=1
            total+=contribution(p,new)-contribution(p,old)
        # Lower bound, units 3*Q*S: local gains - log(n!/c)/3 - C
        lower=3*total-Q*(facthi-correction_log[c])-(3*Q*S*C.numerator)//C.denominator
        assert lower>0,(n,c,lower)
        checked+=1
        if minimum is None or lower<minimum[0]:minimum=(lower,n,c)
print("Exact certificate for 5127 <= n <= 22000, 1 <= |c| <=",Cmax)
print("Checked n,|c| labels:",checked)
print("Minimum scaled lower bound and label:",minimum,"scale=",3*Q*S)
print("Uniform |c| <= n/3 from 5129: minimum",min_thirds,"scale=",24*Q*S)
print("Uniform |c| <= n from 5131: minimum",min_uniform,"scale=",3*Q*S)
