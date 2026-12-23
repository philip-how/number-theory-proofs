"""Exact finite consistency checks for the common-denominator lemma and sign image."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, gcd, isqrt, lcm, prod

def mul(a,b,k):
    c=[F(0)]*min(k+1,len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            if i+j<=k:c[i+j]+=x*y
    return c

def test(ds,u,Q,s):
    h=len(ds);L=lcm(*ds);T=u*u*Q
    assert Q>2**(10*h+4)*(h+1)*L**(2*h)
    count=0
    for k in range(1,h+1):
        for d in combinations(ds,k):
            a=[F(1)]
            for v in d:
                f=[F(1)]
                for m in range(1,k+1):
                    f.append(f[-1]*F(3-2*m,2*m)*F(-s,v))
                a=mul(a,f,k)
            for m,x in enumerate(a):
                assert (4*L)**m % x.denominator==0
                assert abs(x)<=comb(m+k-1,k-1)
            W=(u*Q)**k*prod(d)
            r=W*sum((x/F(T**m) for m,x in enumerate(a)),F(0))
            den=u**k*(4*L)**k
            assert den % r.denominator==0
            N=prod(v*Q*(v*T-s) for v in d)
            assert isqrt(N)**2!=N and N!=r*r
            # Exact verification that |sqrt(N)-r|<1/den.
            assert r>F(1,den)
            assert (r-F(1,den))**2<N<(r+F(1,den))**2
            count+=1
    return count

cases=0
for ds in [(1,2,3,6),(4,16,36,144),(9,36,225,900,11025),(1,4,9,25,36,100),(3,12,75,147,300,588,3675)]:
    L=lcm(*ds);h=len(ds);B=2**(10*h+4)*(h+1)*L**(2*h)
    for s,u,offset in product((-1,1),(2,11,49),(1,12345)):
        cases+=test(ds,u,B+offset,s)
image_cases=0
for r in product(range(2,7),repeat=4):
    # all-ones generator and coordinate doubles, exactly the sign-vector span
    even=sum(x%2==0 for x in r)
    doubles=list(product(*(tuple(sorted({2*k % x for k in range(x)})) for x in r)))
    image=set(doubles)
    image.update(tuple((a+1)%x for a,x in zip(v,r)) for v in doubles)
    assert len(image)==prod(r)//2**max(even-1,0)
    image_cases+=1
print(f"{cases} exact nonempty-subset checks; {image_cases} sign-image checks")
