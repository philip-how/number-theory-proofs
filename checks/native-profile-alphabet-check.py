"""Finite checks of box equivalence counts and exact projected width; not a proof."""
from itertools import product
from math import gcd, prod, isqrt
from functools import reduce
import random

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]
def mu(n):
    z=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;z=-z
            if n%p==0:return 0
        p+=1
    return -z if n>1 else z
def phi(n):return sum(gcd(i,n)==1 for i in range(1,n+1))
def rad(n):return prod(p for p in divisors(n)[1:] if len(divisors(p))==2)
def ram(d,k):return sum(e*mu(d//e) for e in divisors(gcd(d,k)))
def first(x,u):
    q=min(a//b for a,b in zip(x,u))
    return tuple(a-q*b for a,b in zip(x,u))
box_checks=0;pair_checks=0
for w in (1,2,3):
    for h in product(range(1,7),repeat=w):
        for t in divisors(reduce(gcd,h)):
            u=tuple(x//t for x in h)
            for R in (1,2):
                reps={first(x,u) for x in product(*(range(R*a+1) for a in h))}
                assert len(reps)==prod(R*a+1 for a in h)-prod(R*a+1-b for a,b in zip(h,u))
                assert all(first(x,u)==x for x in reps)
                box_checks+=1
                for x in reps:
                    assert all(a>=0 for a in x)
                    if w>1: assert any(a<b for a,b in zip(x,u))
for d in range(1,241):
    vals=[ram(d,k) for k in range(d)]
    assert reduce(gcd,vals)==d//rad(d),(d,vals)
    assert sum(abs(v) for v in vals)>0
print('exact box counts:',box_checks,'Ramanujan gcd checks:',240)
rng=random.Random(20261227)
for _ in range(40000):
    # Model a set of rational tame orbit coefficients with conjugation pairing.
    d=rng.randrange(2,31)*2
    vals=[ram(d,k) for k in range(d)]
    # Odd character condition: c corresponds to k=d/2.
    assert all(vals[(k+d//2)%d]==-vals[k] for k in range(d))
    r=rng.choice((3,5,7));l=rng.randrange(0,3)
    f=[r-1]*r**l+[-1]*((r-1)*r**l)
    a=[v*z for v in vals for z in f]
    S=sum(abs(z) for z in a)
    assert reduce(gcd,[2*z for z in a])==2*d//rad(d)
    R=rng.randrange(1,4);h=[rng.randrange(1,15) for _ in range(rng.randrange(1,7))]
    x=[rng.randrange(R*v+1) for v in h];y=[rng.randrange(R*v+1) for v in h]
    def width(e):return sum(max([0]+[(max(0,2*z*b)+H-1)//H for b,H in zip(e,h)]) for z in a)
    assert width(x)<=R*S and width([-b for b in y])<=R*S
    z=[a0-b for a0,b in zip(x,y)]
    assert width(z)<=2*R*S
    # normalized integral constraints iff difference lies in Z(h/t).
    # If not all normalized ratios equal, they already fail the profile.
    condition=all(all((2*v*b)%H==0 and b*h[0]==z[0]*H for b,H in zip(z,h)) for v in a if v)
    t=reduce(gcd,[2*d//rad(d),*h]);u=[H//t for H in h]
    equal=(z[0]%u[0]==0 and all(b*u[0]==z[0]*U for b,U in zip(z,u)))
    assert condition==equal
    pair_checks+=1
print('projected width and integral-profile tests:',pair_checks)
