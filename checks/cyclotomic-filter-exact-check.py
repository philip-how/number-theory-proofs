#!/usr/bin/env python3
"""Self-contained exact certificate for the 9/2 cyclotomic filter bound.
No floating point or external package is used.
"""
from math import comb

W = {2:208,3:147,4:66,5:85,6:8,7:52,8:13,9:14,10:1,11:24,
     13:15,16:5,17:5,18:3,19:3,20:1}
# P_j(x)=z^(-deg Phi_j/2) Phi_j(z), x=(z+z^-1)/2.
# Coefficients are descending; Phi_2 has |Phi_2(z)|^2=2+2x.
P = {
3:[2,1], 4:[2,0], 5:[4,2,-1], 6:[2,-1],
7:[8,4,-4,-1], 8:[4,0,-2], 9:[8,0,-6,1], 10:[4,-2,-1],
11:[32,16,-32,-12,6,1], 13:[64,32,-80,-32,24,6,-1],
16:[16,0,-16,0,2], 17:[256,128,-448,-192,240,80,-40,-8,1],
18:[8,0,-6,-1], 19:[512,256,-1024,-448,672,240,-160,-40,10,1],
20:[16,0,-20,0,5],
}

# Exact rational polynomial identities, independent of the displayed table.
def div_monic(a,b):
    a=a[:]
    q=[0]*(len(a)-len(b)+1)
    for j in range(len(q)-1,-1,-1):
        q[j]=a[j+len(b)-1]
        for i,v in enumerate(b):a[j+i]-=q[j]*v
    assert not any(a)
    return q

phi={}
for j in range(1,21):
    f=[-1]+[0]*(j-1)+[1]
    for d in range(1,j):
        if j%d==0:f=div_monic(f,phi[d])
    phi[j]=f

for j,coeffs in P.items():
    m=len(coeffs)-1
    assert len(phi[j])==2*m+1
    left=[0]*(2*m+1)
    for idx,c in enumerate(coeffs):
        d=m-idx
        for i in range(d+1):
            left[m+d-2*i]+=c*(2**(m-d))*comb(d,i)
    assert left==[2**m*v for v in phi[j]],j
assert phi[2]==[1,1]

# For x ∈ [l/D,h/D], obtain a rigorous upper bound |P_j(x)|≤v/D^deg.
def poly_interval(coeffs,l,h,D):
    lo=hi=coeffs[0]; den=1
    for c in coeffs[1:]:
        vals=[lo*l,lo*h,hi*l,hi*h]
        den*=D
        lo=min(vals)+c*den; hi=max(vals)+c*den
    return max(abs(lo),abs(hi))

D=2000
E=1000+W[2]+sum(2*(len(P[j])-1)*w for j,w in W.items() if j!=2)
rhs=9**1000*D**E
for l in range(-D,D):
    h=l+1
    # On this closed interval 5−4x and 2+2x are bounded at opposite endpoints.
    num=(5*D-4*l)**1000*(2*D+2*h)**W[2]
    for j,w in W.items():
        if j==2:continue
        v=poly_interval(P[j],l,h,D)
        num*=v**(2*w)
    # num/D^E ≤ (9/2)^1000, checked by integer multiplication.
    assert num*2**1000 <= rhs, (l,h)

print(f"PASS: {len(P)+1} cyclotomic identities; {2*D} exact interval bounds; denominator exponent {E}.")
