#!/usr/bin/env python3
"""Exact diagnostics for relative-class trace averaging and frequency isolation.

No class-number calculation or proof of the Subspace Theorem is attempted.
The finite-field checks evaluate the characteristic-zero formulas via split
auxiliary primes; the frequency checks use actual Teichmueller lifts.
"""
import itertools, math
from sympy import primitive_root, isprime, cyclotomic_poly, Symbol, Poly

def tame_d(a,d):
    if d==1:return 1
    if math.gcd(a,d)>1:return 0
    if d in (3,4):return 1 if a%d==1 else -1
    if d==8:return 1 if a%8 in (1,7) else -1
    raise ValueError(d)

def vp(a,r,cap=None):
    if a==0:return cap
    v=0
    while a%r==0:a//=r;v+=1
    return v

def trace_case(r,d,k,m,e):
    Q=r**(k+1); P=r**m; L=Q//P; R=(r-1)//2
    assert L%P==0
    base=int(primitive_root(Q)); ordq=Q-Q//r
    logs={}
    x=1
    for i in range(ordq):logs[x]=i;x=x*base%Q
    assert x==1 and len(logs)==ordq
    qaux=math.lcm(Q,r-1)
    f=1
    while not isprime(f*qaux+1): f+=1
    ell=f*qaux+1
    while ell<=d*2 or ell==r:
        f+=1
        while not isprime(f*qaux+1):f+=1
        ell=f*qaux+1
    root=pow(int(primitive_root(ell)),(ell-1)//qaux,ell)
    xi=pow(root,qaux//(r**k),ell)
    chi_r=pow(root,qaux//(r-1),ell)
    rho0=pow(root,qaux//Q,ell)
    om=pow(base,r**k,Q)
    reps=[pow(om,i,Q) for i in range(R)]
    exponent=r*logs[1+L]%Q
    assert exponent%L==0 and math.gcd(exponent//L,r)==1
    rho=pow(rho0,exponent//L,ell)
    assert pow(rho,L,ell)==pow(xi,logs[1+L],ell)
    assert pow(chi_r,e*(ordq//2),ell)*tame_d(-1,d)%ell==ell-1
    inv_dQ=pow(d*Q,-1,ell)
    def chi(a):
        return tame_d(a,d)*pow(chi_r,e*logs[a%Q],ell)%ell
    def gram(a,w,t):
        return pow(rho,a*pow(w*t,-1,Q)%Q,ell)
    steps=list(range(1,L,P))
    if len(steps)>20000:raise ValueError("diagnostic too large")
    after=0
    for t in steps:
        # Direct previously unpaired trace numerator, using all Teichmueller roots
        left=0
        for i in range(r-1):
            w=pow(om,i,Q); s=w*t%L
            for a in range(s,d*Q,L):
                assert a%r
                z=pow(xi,(logs[a%Q]-logs[t%Q])%r**k,ell)
                assert z==gram(a,w,t)*pow(rho,-1,ell)%ell
                left=(left+a*chi(a)*z)%ell
        left=(-r**(k-m)*left*pow(2*d*Q,-1,ell))%ell
        right=0
        for w in reps:
            s=w*t%L
            unweighted=0
            for a in range(s,d*Q,L):
                unweighted=(unweighted+chi(a)*gram(a,w,t))%ell
                right=(right+a*chi(a)*gram(a,w,t))%ell
                after=(after+a*chi(a)*gram(a,w,1))%ell
            assert unweighted==0
        assert left==(-r**(k-m)*pow(rho,-1,ell)*inv_dQ*right)%ell
    after=after*inv_dQ%ell
    reduced=0
    for w in reps:
        a0=w%P
        num=sum(chi(u)*gram(u,w,1) for u in range(a0,d*P,P))%ell
        den=(gram(d*P,w,1)-1)%ell
        assert den
        reduced=(reduced+num*pow(den,-1,ell))%ell
    assert after==reduced
    return len(steps)

def powers_in_ring(r):
    x=Symbol('x')
    poly=Poly(cyclotomic_poly(r-1,x),x)
    D=poly.degree()
    def coeff(e):
        p=Poly(x**(e%(r-1)),x).rem(poly)
        return tuple(int(p.nth(i)) for i in range(D))
    return D,[coeff(-j) for j in range((r-1)//2)]

def isolation(r,d,m):
    D,vec=powers_in_ring(r); R=len(vec); P=r**m
    # Choose large lift modulus exceeding the norm bound.
    B=(2*R*d*P)**D
    maxv=0
    while r**maxv<=B:maxv+=1
    # One extra digit ensures zero at this modulus cannot be silently accepted.
    modulus=r**(maxv+1)
    primitive=int(primitive_root(r))
    omega=pow(primitive,r**maxv,modulus)
    assert pow(omega,r-1,modulus)==1 and all(pow(omega,(r-1)//f,modulus)!=1 for f in (set(__import__('sympy').factorint(r-1))))
    w=[pow(omega,j,modulus) for j in range(R)]
    inverse=[pow(y,-1,modulus) for y in w]
    base=1+2*max(abs(c) for v in vec for c in v)
    functional=[sum(c*base**i for i,c in enumerate(v)) for v in vec]
    assert all(functional)
    chosen={j for j in range(1,R) if functional[j]>0}
    star=(1+d*P*sum(inverse[j] for j in chosen))%modulus
    competitors=0; largest=0; zeros=0
    for i in range(R):
        other=[j for j in range(R) if i!=j]
        for a in range(w[i]%P,d*P,P):
            for mask in range(1<<len(other)):
                picked={other[j] for j in range(len(other)) if mask>>j&1}
                if i==0 and a==1 and picked==chosen:continue
                diff=(star-a*inverse[i]-d*P*sum(inverse[j] for j in picked))%modulus
                v=vp(diff,r,maxv+1)
                assert v>=m
                if diff==0:zeros+=1
                else:
                    assert r**v<=B
                    largest=max(largest,v)
                competitors+=1
    return competitors,largest,zeros

if __name__=='__main__':
    cases=[(3,1,1,1,1),(3,4,2,1,0),(3,8,3,2,1),
           (5,1,2,1,1),(5,4,3,2,0),(5,8,3,2,1),
           (7,1,2,1,1),(7,4,2,1,2),(7,3,3,2,2),
           (11,1,2,1,1),(11,4,2,1,2)]
    checks=0
    for args in cases:
        c=trace_case(*args);checks+=c
        print("trace",args,"weighted traces",c)
    print("TRACE PASS",len(cases),checks)
    terms=0
    for r in (3,5,7,11,13,17,19):
        for d in (1,4,8):
            for m in (2,3,5,8,12,20):
                cnt,v,zeros=isolation(r,d,m)
                assert zeros==0,(r,d,m,zeros)
                terms+=cnt
                print("isolation",r,d,m,"competitors",cnt,"max v",v)
    print("ISOLATION PASS",terms)
