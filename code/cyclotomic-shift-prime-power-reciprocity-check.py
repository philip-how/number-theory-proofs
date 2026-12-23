#!/usr/bin/env python3
"""Finite arithmetic checks of the prime-power cyclotomic reciprocity identity.

The proof does not depend on these tests. All factorizations in this
test bank are verified as products of primes below 2^64 (SymPy isprime
is deterministic in this range).
"""
from sympy import factorint, isprime

def test(l,s,c,n):
    assert l>=3 and isprime(l) and c%2
    x=1<<n
    A=(pow(2,l-1,l*l)-1)//l
    assert A%l!=0
    M=l**s
    D=l**(s-1)
    F=(x**M+c**M)//(x**D+c**D)
    assert F*(x**D+c**D)==x**M+c**M and F>0
    fac=factorint(F)
    assert __import__('math').prod(int(p)**e for p,e in fac.items())==F
    # Keep the finite test bank within the deterministic primality range.
    if max(fac,default=0)>=2**64:return None
    lhs=0;witnesses=0
    for p,e in fac.items():
        p=int(p);e=int(e)
        assert isprime(p)
        if p==l:continue
        assert p%M==1 and c%p!=0
        z=(-x*pow(c,-1,p))%p
        assert pow(z,M,p)==1 and pow(z,D,p)!=1
        zz=pow(z,D,p)
        y=pow(2,(p-1)//l,p)
        k=next(k for k in range(l) if pow(zz,k,p)==y)
        lhs=(lhs+e*k)%l
        if k:
            witnesses+=1
            assert pow(2,(p-1)//l,p)!=1
        # No prime must have e=1 except under the eventual squarefree hypothesis.
    if l==3 and s==1 and (x+c)%l==0:
        rhs=A*(pow(2,-1,l)+((x+c)//l)*pow(c,-1,l))%l
    else:
        rhs=A*(x*pow(x+c,-1,l)%l if (x+c)%l else pow(2,-1,l))%l
    assert lhs==rhs and (not rhs or witnesses),(l,s,c,n,F,lhs,rhs)
    return witnesses

cases=0;wit=0;skipped=0;counts={}
for l in [3,5,7,11,13,17,19]:
    for s in range(1,5):
        # Restrict norms to a practical finite range for complete factoring.
        for c in [1,-1,3,-3,5,-5,7,-7,l,-l,2*l+1]:
            for n in range(1,6):
                if (l**s-l**(s-1))*max(n,abs(c).bit_length())>100:continue
                w=test(l,s,c,n)
                if w is None:
                    skipped+=1
                    continue
                wit+=w;cases+=1;counts[s]=counts.get(s,0)+1
# Include high local cyclotomic level examples at low height:
for l,s,c,n in [(5,3,1,1),(5,3,-1,1),(5,4,1,1),(5,4,-1,1),(7,3,1,1),(7,3,-1,1)]:
    # These high-level factorizations are optional, only when small.
    # Skip costly examples above ~128 bits.
    if l**s-l**(s-1)>128:continue
    w=test(l,s,c,n)
    if w is None:skipped+=1
    else:wit+=w;cases+=1;counts[s]=counts.get(s,0)+1
print('verified',cases,'exact identities by level',counts,'witness factors',wit,'large-prime skips',skipped)
