import math,sympy as S

def mul(a,b,N,M):
 c=[0]*(N+1)
 for i,x in enumerate(a[:N+1]):
  for j,y in enumerate(b[:N+1-i]): c[i+j]=(c[i+j]+x*y)%M
 return c

def power(a,k,N,M):
 z=[1]
 while k:
  if k&1:z=mul(z,a,N,M)
  a=mul(a,a,N,M);k//=2
 return z

def div(a,b,N,M):
 z=[];inv=pow(b[0],-1,M)
 for k in range(N+1):z.append(( (a[k] if k<len(a) else 0)-sum(b[j]*z[k-j] for j in range(1,min(k+1,len(b)))) )*inv%M)
 return z

def coeff(r,b):
 k=(r+1)//2
 A=[3]+[2*math.comb(k,i) for i in range(1,k+1)]
 AX=[0]*(r+1);AX[0]=3;AX[r]=A[1]
 P=div(power(A,r,r,r*r),AX,r,r*r);P[0]=(P[0]-1)%(r*r)
 assert all(c%r==0 for c in P)
 L=[c//r for c in P]
 z=b*k%r
 B=[1-(-1)**b]+[-(-1)**b*math.comb(z,i) for i in range(1,z+1)]
 e=0
 if B[0]==0:e=1;B=B[1:]
 dB=[i*B[i] for i in range(1,len(B))]
 der=div(dB,B,r-1,r)
 Q=(pow(B[0],r-1,r*r)-1)//r%r
 E=(e*L[r]+sum(der[i]*L[r-1-i] for i in range(r))-Q*A[1]*pow(3,-1,r)+e*pow(2,-1,r)*L[0])%r
 return E

def direct(r,b):
 M=(2**r+1)//3;res=0
 for p,h in S.factorint(M).items():
  z=pow(2,-2,p);v=pow((1-pow(2,-b,p))%p,(p-1)//r,p)
  e=next(i for i in range(r) if pow(z,i,p)==v)
  res+=e*h
 return res%r
for r in list(S.primerange(5,62)):
 for b in range(1,2*r):
  a=coeff(r,b);d=direct(r,b)
  assert a == d, (r, b, a, d)
 print('PASS', r)
