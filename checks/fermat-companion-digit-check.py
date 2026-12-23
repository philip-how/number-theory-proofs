"""Finite exact sanity checks for companion-digit harmonic Fourier identities.

No numerical tolerance or external libraries. These tests are not a proof.
"""
from math import isqrt, gcd
from random import Random


def prime_factors(n):
    fac = []
    l = 2
    while l*l <= n:
        if n % l == 0:
            e = 0
            while n % l == 0:
                n //= l
                e += 1
            fac.append((l, e))
        l += 1
    if n > 1:
        fac.append((n, 1))
    return fac


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def primitive_root(p):
    factors = [q for q, _ in prime_factors(p - 1)]
    return next(g for g in range(2, p) if all(pow(g, (p - 1)//q, p) != 1 for q in factors))


def fermat_digit(p, a):
    assert a % p
    z = pow(a, p - 1, p*p)
    return (z - 1) // p % p


def check(p, d, g, rng):
    assert d % 2 == 0 and (p - 1) % d == 0
    k = (p - 1)//d
    lift = pow(pow(g, k, p*p), p, p*p)
    roots = [pow(lift, u, p*p) for u in range(d)]
    xs = [x % p for x in roots]
    assert len(set(xs)) == d and pow(lift, d, p*p) == 1
    F = {x: p-1 if x == p-1 else fermat_digit(p, 1+X) for x, X in zip(xs, roots)}
    h = [0]
    for a in range(1, p):
        h.append((h[-1] + pow(a, -1, p)) % p)
    T0 = sum(h[a*d] for a in range(k)) % p
    assert T0 == (1-fermat_digit(p,d))*pow(d,-1,p)%p
    assert sum(F[x] for x in xs if x!=p-1)%p==fermat_digit(p,d)
    t = sum(x != p-1 and F[x] != 0 for x in xs)
    assert (k+1)*t >= d-k+1
    assert t%2 == (fermat_digit(p,2)!=0)
    zs = [(-pow(x,-1,p))%p for x in xs]
    for a in range(d):
        lhs = (h[k*(a+1)]-h[k*a])%p
        rhs = sum(F[x]*(z-1)*pow(z,a,p) for x,z in zip(xs,zs))%p
        assert lhs == rhs, (p,d,a,lhs,rhs)
    for _ in range(4):
        S = {i:rng.randrange(1,p) for i in rng.sample(range(d),min(d,rng.randrange(0,3)))}
        m=rng.randrange(0,min(4,d))
        den = {i:rng.randrange(0,p) for i in range(m+1)}
        den[m]=rng.randrange(1,p)
        mismatch=0
        for x in xs:
            if x==p-1:continue
            U=sum(c*pow(x,i,p) for i,c in S.items())%p
            V=sum(c*pow(x,i,p) for i,c in den.items())%p
            mismatch+=int(V==0 or F[x]*V%p!=U)
        s=len(S)
        assert mismatch*(k+s+1)>=d-(k+1)*m-k-2*s+1
    tiers=0
    # Exact higher-level norm products in the Teich subgroup modulo p^3.
    modulus=p**3
    lift3=pow(pow(g,k,modulus),p**2,modulus)
    for r,j in prime_factors(d):
        if r==2:continue
        for i in range(1,j+1):
            rank=2*r**i
            tier=[u for u in range(d) if d//gcd(u,d)==rank]
            product=1
            for u in tier: product=product*(1+pow(lift3,u,modulus))%modulus
            assert product==r%modulus
            assert sum(F[xs[u]] for u in tier)%p==fermat_digit(p,r)
            tiers+=1
    if p==1093 and d==364:
        assert pow(2,d,p*p)==1 and all(pow(2,d//q,p)!=1 for q,_ in prime_factors(d))
        assert all(F[pow(2,u,p)]==fermat_digit(p,1+pow(2,u,p*p)) for u in range(d) if pow(2,u,p)!=p-1)
        assert t==352
    return d,4,tiers


def main():
    totals=[0,0,0]
    for p in range(3,160,2):
        if any(p%q==0 for q in range(2,isqrt(p)+1)):continue
        rng=Random(10300+p);g=primitive_root(p)
        for d in divisors(p-1):
            if d%2:continue
            totals=[a+b for a,b in zip(totals,check(p,d,g,rng))]
    for p,d in [(1093,364),(257,256),(521,104),(1223,94)]:
        totals=[a+b for a,b in zip(totals,check(p,d,primitive_root(p),Random(10300+p))) ]
    print('exact block identities:',totals[0])
    print('rational predictor checks:',totals[1])
    print('norm-tier checks modulo p^3:',totals[2])

if __name__=='__main__':main()
