#!/usr/bin/env python3
# Exact global sign-lattice comparison: integer Smith form (SymPy) and
# full integer sign determinant; no floating point or p-adic character sums.
from math import gcd, prod
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def ord2(p):
    d,z=1,2%p
    while z!=1:
        z=2*z%p;d+=1
    return d

def strip(x,S):
    while True:
        g=gcd(x,S)
        if g==1:return x
        x//=g

def sign(x,p): return 1 if 2*(x%p)<p else -1

def check(p):
    d=ord2(p)
    if d%2:return
    n,t=d//2,(p-1)//d
    A=2**n+1
    m=(p-1)//2
    M=Matrix([[sign(x*pow(2,j,p),p) for j in range(n)] for x in range(1,p)])
    D=smith_normal_form(M,domain=ZZ)
    ds=[abs(int(D[j,j])) for j in range(n)]
    assert all(ds)
    idx=prod(ds)
    S=2*d
    idxS,AS=strip(idx,S),strip(A,S)
    C=Matrix([[sign(x*y,p) for y in range(1,m+1)] for x in range(1,m+1)])
    det=abs(int(C.det(method='bareiss')))
    den=2**(m-1)*A**t
    assert det*p%den==0
    hminus=det*p//den
    assert idxS*p%AS==0
    E=idxS*p//AS
    assert hminus%E**t==0
    print(f"p={p}, N={n}, t={t}, stripped index={idxS}, E={E}, h^-={hminus}",flush=True)

for p in [3,5,11,13,17,19,29,37,43,59,67,109,157,283,331]:
    check(p)
print("PASS: exact global Smith/determinant correction and E^t divisibility")
