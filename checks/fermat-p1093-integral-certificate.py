#!/usr/bin/env python3
from math import gcd
import sympy as s
X=s.Symbol('X');p=1093;N=182;Q=s.Poly(s.cyclotomic_poly(364,X),X,domain=s.ZZ);B=int(Q.eval(2))
def pol(M,x):
    digits=s.Poly.from_list([0 if 2*(x*pow(2,j,M)%M)<M else 1 for j in range(N)],X,domain=s.ZZ)
    return -s.Poly(1,X)-s.Poly(X-1,X)*digits
D=gcd(*(abs(int(Q.resultant(pol(p,x)))) for x in [1,5,7]))
D2=gcd(D,abs(int(Q.resultant(pol(p*p,(p*p-1)//2)))))
print('B',B,'D1',D,'D2',D2,'E1',D*p//B,'E2',D2*p*p//B)
assert D*p==B and D2*p*p==B
print('PASS fully integral actual primitive singleton certificate')
