import math
from fractions import Fraction
from sympy import primerange

# Check the precise finite-depth degree via direct finite differences, not Dwork.
checks=0
worst=0
for p in primerange(3, 104):
    for e in range(1,min(p-1,8)+1):
        mod=p**e
        K=e*p+2*p
        f=[1]
        for n in range(1,K):
            f.append((-f[-1]*(n if n%p else 1))%mod)
        vals=[]
        while f:
            vals.append(f[0])
            f=[(f[j+1]-f[j])%mod for j in range(len(f)-1)]
        assert all(a==0 for a in vals[e*p:]),(p,e,'upper')
        d=max(j for j,a in enumerate(vals) if a)
        assert e*p-e-1 <= d <= e*p-1,(p,e,d,'lower')
        worst=max(worst,e*p-1-d)
        # For k below ep, normalized b via quotient by k! is integral mod p
        # whenever valuation(k!)<e; then check differential recurrence.
        bs=[]
        for k in range(e*p):
            v=k//p
            z=math.factorial(k)//p**v
            assert vals[k]%p**v==0
            bs.append(vals[k]//p**v*pow(z,-1,p)%p)
        for n in range(e*p-1):
            rhs=-(n+2)*bs[n]-(bs[n-1] if n>=1 else 0)-(bs[n-p+1] if n>=p-1 else 0)-(bs[n-p] if n>=p else 0)
            assert ((n+1)*bs[n+1]-rhs)%p==0,(p,e,n,'differential')
        checks+=1
print('PASS',checks,'prime-depth pairs; maximum observed top-tail length',worst)
