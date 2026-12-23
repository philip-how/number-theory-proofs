#!/usr/bin/env python3
"""Exact finite-field determinant for the base-two refinement at p=1093."""
from math import gcd, isqrt, prod

p, D = 1093, 364
assert all(p % d for d in range(2, isqrt(p)+1))
assert pow(2,D,p)==1
assert all(pow(2,k,p)!=1 for k in range(1,D))
r=pow(2,p-1,p**3)
assert (r-1) % p**2 == 0 and r != 1
Q2=((r-1)//p**2)%p
H=[a for a in range(D) if gcd(a,D)==1]
assert len(H)==144

def row_value(a):
    if a==1:
        return Q2
    x=pow(2,a-1,p)
    assert x!=1
    coefficients=[0]+[pow(i,p-3,p) for i in range(1,p)]
    f=0
    for c in reversed(coefficients):
        f=(f*x+c)%p
    return f*pow(1-x,p-2,p)%p

row={a:row_value(a) for a in H}
A=[[row[b*pow(a,-1,D)%D] for b in H] for a in H]
det=1
for j in range(len(H)):
    k=next(i for i in range(j,len(H)) if A[i][j])
    if k!=j:
        A[k],A[j]=A[j],A[k]
        det=-det
    z=A[j][j]
    det=det*z%p
    inv=pow(z,-1,p)
    for i in range(j+1,len(H)):
        f=A[i][j]*inv%p
        if f:
            A[i][j:]=[(x-f*y)%p for x,y in zip(A[i][j:],A[j][j:])]

# Independent multiplicative Fourier determinant over F_p using H=C2*C6*C12.
mods=(4,7,13)
gens=(3,3,2)
orders=(2,6,12)
logs=[{pow(g,k,m):k for k in range(n)}
       for m,g,n in zip(mods,gens,orders)]
assert all(len(L)==n for L,n in zip(logs,orders))
assert (p-1)%12==0
omega=next(z for z in range(2,p) if pow(z,12,p)==1
           and all(pow(z,k,p)!=1 for k in range(1,12)))
# Independently sum the dilogarithm terms with modular inverse squares.
row2={}
for a in H:
    if a==1:
        row2[a]=((pow(2,p-1,p**3)-1)//p**2)%p
    else:
        x=pow(2,a-1,p)
        row2[a]=sum(pow(x,i,p)*pow(i*i,-1,p) for i in range(1,p)) \
                 *pow(1-x,-1,p)%p
assert row==row2
lambdas=[]
for i in range(2):
    for j in range(6):
        for k in range(12):
            value=0
            for a in H:
                exponent=6*i*logs[0][a%4]+2*j*logs[1][a%7]+k*logs[2][a%13]
                value=(value+row2[a]*pow(omega,exponent,p))%p
            lambdas.append(value)
det_fourier=prod(lambdas)%p
assert all(lambdas)
assert Q2==487 and det==det_fourier==258
print(f"p={p}, D={D}, |H|={len(H)}, Q2={Q2}, det={det}, Fourier det={det_fourier}")
