"""Exact arithmetic checks for the CRT dependency-graph square sieve."""
from functools import lru_cache
from fractions import Fraction as F
from math import gcd

N = 10**6
SCALE = 10**15
spf = [0] * (N + 1)
phi = list(range(N + 1))
primes = []
for i in range(2, N + 1):
    if not spf[i]:
        spf[i] = i
        primes.append(i)
    for p in primes:
        j = i*p
        if j > N or p > spf[i]:
            break
        spf[j] = p
for p in primes:
    for j in range(p, N + 1, p):
        phi[j] -= phi[j]//p

def order(p):
    d = t = p-1
    while t > 1:
        q = spf[t]
        while d % q == 0 and pow(2, d//q, p) == 1:
            d //= q
        while t % q == 0:
            t //= q
    assert pow(2,d,p)==1
    return d

ordinary = [(p,order(p)) for p in primes[1:] if pow(2,p-1,p*p) != 1]
assert [p for p in primes[1:] if pow(2,p-1,p*p)==1] == [1093,3511]
assert order(1093)==364 and order(3511)==1755

def eff(L, prime_rows):
    return L//2 if prime_rows and L%4==2 else L

def ordinary_event(p,d,joint,prime_rows):
    t = d//(gcd(2,d) if joint else 1)
    L=p*t
    den=(p-1)*phi[t] if prime_rows else L
    return eff(L,prime_rows),den

def exceptional_event(d,joint,prime_rows):
    L=d//(gcd(2,d) if joint else 1)
    return eff(L,prime_rows), (phi[L] if prime_rows else L)

def bound(P,joint,prime_rows,count,expected_cost,threshold):
    bank=[ordinary_event(p,d,joint,prime_rows) for p,d in ordinary if p<=P]
    bank += [exceptional_event(d,joint,prime_rows) for d in (364,1755)]
    L=[l for l,_ in bank]
    w=[F(count,den) for _,den in bank]
    assert sum(w) < 1
    adj=[sum(1<<j for j,lj in enumerate(L) if gcd(li,lj)>1) for li in L]
    @lru_cache(None)
    def Q(mask):
        if not mask:
            return F(1)
        i=(mask&-mask).bit_length()-1
        return Q(mask^(1<<i))-w[i]*Q(mask&~adj[i])
    @lru_cache(None)
    def upper(mask):
        if not mask:
            return F(1)
        i=(mask&-mask).bit_length()-1
        return min(upper(mask^(1<<i)),(1-w[i])*upper(mask&~adj[i]))
    D=Q((1<<len(bank))-1)
    cost=0
    for p,d in ordinary:
        if p<=P:
            continue
        l,den=ordinary_event(p,d,joint,prime_rows)
        mask=sum(1<<i for i,li in enumerate(L) if gcd(l,li)==1)
        u=upper(mask)
        a=count*u.numerator*SCALE
        b=u.denominator*den
        cost+=(a+b-1)//b
    assert cost==expected_cost
    if prime_rows:
        tail=F(14 if joint else 7,1000)*count
    else:
        tail=F(count,1000 if joint else 2000)
    lower=D-F(cost,SCALE)-tail
    assert lower>F(threshold)
    print(P,joint,prime_rows,count,"mass",float(sum(w)),
          "bank",float(D),"ceil_cost",cost,"lower",float(lower),flush=True)

if __name__ == "__main__":
    bound(200,False,False,1,2770720847898,"0.68625")
    bound(200,True,False,1,3569473064487,"0.49013")
    bound(200,False,False,2,5092960334437,"0.38715")
    bound(200,False,False,3,6978359561820,"0.10250")
    bound(200,False,True,1,4189642053457,"0.28327")
    bound(79,True,True,1,11346329514900,"0.20779")
