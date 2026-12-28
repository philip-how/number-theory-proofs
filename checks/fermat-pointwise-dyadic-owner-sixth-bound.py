"""Exact identities and finite scan of the pointwise dyadic-depth cutoff.

The theorem is proved by carry identities; the scan is supplementary.
No use of a primality or probabilistic test. Enumerates arbitrary D.
"""
from math import isqrt
from sympy import symbols, expand
from time import monotonic

def identities():
    X,k,w,c,d,a,t=symbols('X k w c d a t')
    A=(c*X**2-w*X+2)**2*(1+w*X)
    assert expand(A-(4+(4*c-3*w**2)*X**2+(w**3+2*c*w)*X**3+(c**2-2*c*w**2)*X**4+c**2*w*X**5))==0
    assert expand(3*(w**3+2*c*w-d)-w*(3*w**2-4*c-d*X)-(10*c*w-3*d+d*w*X))==0
    B=(1+k*X)**2*(1-2*k*X+3*k**2*X**2+w*X**3)
    assert expand(B-(1+(4*k**3+w)*X**3+(3*k**4+2*k*w)*X**4+k**2*w*X**5))==0
    assert expand(4*(a+3*k**4+2*k*w)-3*k*(4*k**3+w-a*X)-(4*a+5*k*w+3*a*k*X))==0
    C=(1+k*X)**2*(1-2*k*X+t*X**2)
    R1=3*k**2-a*X-t
    assert expand(C-(1+X**3*(-a+2*k*(t-k**2)+k**2*t*X))+R1*X**2)==0
    assert expand(3*(-a+2*k*(t-k**2)+k**2*t*X)-(-3*a+4*k*t-2*a*k*X+a*t*X**2+t**2*X)-R1*(-2*k+t*X))==0
    R2=4*k*t-3*a-c*X;R3=2*a*k-t*t-c-d*X
    assert expand(12*k*R3-8*a*R1+3*t*R2-(X*(8*a*a-3*c*t-12*d*k)-a*t-12*c*k))==0
    print('PASS seven symbolic carry identities',flush=True)

def exhaustive(m):
    X=1<<m
    nmax=6*m-21
    Nmax=(1<<nmax)+1
    # Every D=1+kX with Q>1 has Q>=X+1.
    kmax=(isqrt(Nmax//(X+1))-1)//X
    cnt=0
    for k in range(1,kmax+1):
        D=1+k*X;D2=D*D
        z=pow(2,3*m,D2)
        for n in range(3*m,nmax+1):
            cnt+=1
            assert z!=D2-1,(m,n,D)
            z=z*2%D2
    print('PASS exhaustive m,nmax,kmax,modular checks',m,nmax,kmax,cnt,flush=True)
    return cnt

def actual_examples():
    for D,n,m in [(3,3,1),(5,10,2),(17,68,4),(1093,182,2)]:
        N=(1<<n)+1;Q,r=divmod(N,D*D);assert r==0
        X=1<<m;k=(D-1)//X;assert k*X+1==D
        for j in range(1,min(n//m,7)+1):
            v=sum((-1)**i*(i+1)*k**i*X**i for i in range(j))
            assert (Q-v)%(X**j)==0
    print('PASS actual square examples and inverse congruences: 3,5,17,1093',flush=True)

if __name__=='__main__':
    identities();actual_examples()
    total=sum(exhaustive(m) for m in (16,17,18,19))
    print('TOTAL exhaustive modular checks',total,flush=True)
