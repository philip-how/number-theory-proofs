from itertools import product
from fractions import Fraction
from math import gcd,lcm
from functools import lru_cache
import sympy as sp
import random
x=sp.Symbol('x')
def polyreduce(a,phi):
    a=list(a); d=len(phi)-1
    while len(a)>d:
        z=a.pop()
        if z:
            j=len(a)-d
            for i in range(d):a[j+i]-=z*phi[i]
    return tuple(a+[0]*(d-len(a)))
def polmul(a,b,phi):
    z=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        if v:
            for j,w in enumerate(b):
                if w:z[i+j]+=v*w
    return polyreduce(z,phi)
def phi_poly(n):
    return tuple(int(c) for c in reversed(sp.Poly(sp.cyclotomic_poly(n,x),x).all_coeffs()))
def powers(n,phi):
    v=polyreduce([1],phi); xp=polyreduce([0,1],phi)
    out=[]
    for i in range(n):
        out.append(v);v=polmul(v,xp,phi)
    assert v==out[0]
    return out
def cyc_logs(q,g,d):
    return {pow(g,i,q):(i,) for i in range(d)}
@lru_cache(None)
def prep(M):
    U=[u for u in range(M) if gcd(u,M)==1]
    ords=[]; components=[]
    for p,a in sp.factorint(M).items():
        q=int(p**a)
        if p==2:
            if a==1:continue
            if a==2:ds=(2,);logs=cyc_logs(q,3,2)
            else:
                ds=(2,2**(a-2))
                logs={((-1)**i*pow(5,j,q))%q:(i,j) for i in range(2) for j in range(ds[1])}
        else:
            d=int(sp.totient(q));g=int(sp.primitive_root(q))
            ds=(d,);logs=cyc_logs(q,g,d)
        assert len(logs)==int(sp.totient(q))
        ords.extend(ds);components.append((q,logs))
    L=lcm(*ords) if ords else 1
    log={u:sum((logs[u%q] for q,logs in components),()) for u in U}
    assert len(set(log.values()))==len(U)
    divs=sorted(map(int,sp.divisors(M)))
    char=[]
    phiL=phi_poly(L); powL=powers(L,phiL)
    for t in product(*(range(d) for d in ords)):
        if not any(t):continue
        chi={u:sum(v*w*(L//d) for v,w,d in zip(t,log[u],ords))%L for u in U}
        if chi[M-1]:continue
        f=next(d for d in divs if all(chi[u]==0 for u in U if u%d==1%d))
        cf={u%f:chi[u] for u in U}
        assert len(cf)==int(sp.totient(f))
        assert all(chi[u]==cf[u%f] for u in U)
        c=[]
        for e in range(M):
            g=gcd(e,M); n=M//g; a=e//g
            if n%f: c.append((0,)*(len(phiL)-1));continue
            v=powL[cf[a%f]]
            for p in sp.factorint(n):
                if f%p:
                    w=powL[(-cf[int(p)%f])%L]
                    v=polmul(v,tuple(a-b for a,b in zip(powL[0],w)),phiL)
            c.append(tuple(int(sp.totient(M)//sp.totient(n))*a for a in v))
        char.append(c)
    phiM=phi_poly(M);powM=powers(M,phiM)
    pure=[]
    for e in range(M):
        if e==0:pure.append(None);continue
        n=M//gcd(e,M)
        fac=sp.factorint(n)
        if len(fac)==1:
            if 2 in fac:pure.append(Fraction(1,int(sp.totient(n))))
            else:pure.append(None)
        else:pure.append(Fraction(0))
    return pure,char,phiM,powM
def exact(M,es):
    pure,char,phiM,powM=prep(M)
    pred=False
    if all(pure[e] is not None for e in es):
        k=sum((pure[e] for e in es),Fraction(0))
        if k.denominator==1:
            pred=all(all(sum(t)==0 for t in zip(*(v[e] for e in es))) for v in char)
    v=powM[0]
    for e in es:
        v=polmul(v,tuple(a-b for a,b in zip(powM[0],powM[e])),phiM)
    # Direct independent symbolic check. For each a find positive integer power of two by coefficient ratio.
    actual=False
    for a in powM:
        j=next(i for i,t in enumerate(a) if t)
        z,rem=divmod(v[j],a[j])
        if z>0 and rem==0 and z&(z-1)==0 and all(vv==z*aa for vv,aa in zip(v,a)):
            actual=True;break
    assert pred==actual,(M,es,pred,actual)
    return actual
if __name__=='__main__':
    rng=random.Random(1430)
    rows=hits=0
    for M in range(2,122,2):
        for e in range(M):
            rows+=1;hits+=exact(M,[e])
        for _ in range(40):
            es=[rng.randrange(M) for _ in range(rng.randrange(1,9))]
            rows+=1;hits+=exact(M,es)
        for e in range(1,M):
            # Distribution/telescoping special products
            if M%2==0:
                rows+=1;hits+=exact(M,[e,(e+M//2)%M])
        print(M,rows,hits,flush=True)
