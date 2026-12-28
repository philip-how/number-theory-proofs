# Exact finite checks of the primitive Jacobi signature and correlation.
# No factorization of M is required; Jacobi modulo M equals Jacobi modulo its odd kernel.
from math import gcd

def jacobi(a,n):
    assert n>0 and n&1
    a%=n;j=1
    while a:
        while a%2==0:
            a//=2
            if n%8 in (3,5):j=-j
        a,n=n,a
        if a%4==3 and n%4==3:j=-j
        a%=n
    return j if n==1 else 0

def sig(N,u):
    if N<=2:return 1
    v=u%N
    assert 2*v!=N and v!=0
    return 1 if 2*v<N else -1

def g(A,B,u):return sig(2*A,u)*sig(A,u)*sig(2*B,u)*sig(B,u)

def P(t,h,M):
    z=0
    for _ in range(t):z=(z*h+1)%M
    return z

cases=tests=0
for s in range(6):
  for r in (5,7,11,13,17,19,23):
    for j in (1,2):
      A=(1<<s)*r**j; B=A//r
      if A>2500:continue
      M=((1<<A)+1)//((1<<B)+1)
      t=7 if B==8 else 3
      if gcd(t,2*A)>1:continue
      direct=pred=0
      for m in range(1,2*A,2):
        h=pow(2,m,M); z=jacobi(P(t,h,M),M);direct+=z
        if m%r:
          u=pow(m,-1,2*A); v=pow(t*m,-1,2*A)
          assert jacobi(h-1,M)==g(A,B,u),(s,r,j,m)
          assert z==g(A,B,u)*g(A,B,v),(s,r,j,m,z)
          pred+=g(A,B,u)*g(A,B,v);tests+=2
        else:pred+=z
      assert direct==pred
      if s==0 and j==1:
        e=1 if r%3==1 else -1
        assert 3*direct==-r+4*e,(r,direct)
      cases+=1
print('PASS',cases,'rows',tests,'symbol/correlation comparisons')
