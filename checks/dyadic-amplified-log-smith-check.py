# Exact finite p-adic Smith checks for the amplified logarithm theorems.
# Only integer modular arithmetic; precision 2h+2 suffices for predicted pivots.
# The p=1093 case is the genuine depth-two owner of 2^182+1, n=91.
from collections import Counter
from math import gcd
def vp(a,p):
 if a==0:return 100000
 t=0
 while a%p==0:a//=p;t+=1
 return t
def order(a,p):
 t=1;x=a%p
 while x!=1:t+=1;x=x*a%p
 return t
def smith(A,p,N):
 q=p**N
 A=[row[:] for row in A]
 out=[]
 r,c=len(A),len(A[0])
 for i in range(min(r,c)):
  v,j,k=min((min(N,vp(A[j][k],p)),j,k) for j in range(i,r) for k in range(i,c))
  if v>=N:out.extend([N]*(min(r,c)-i));break
  A[i],A[j]=A[j],A[i]
  for row in A:row[i],row[k]=row[k],row[i]
  unit=A[i][i]//p**v; iv=pow(unit,-1,p**(N-v))
  for j in range(i+1,r):
   mul=(A[j][i]//p**v*iv)%(p**(N-v))
   for k in range(i+1,c): A[j][k]=(A[j][k]-mul*A[i][k])%q
   A[j][i]=0
  out.append(v)
 return dict(sorted(Counter(out).items()))
def matrices(p,P,n):
 assert order(2,p)==2*P*n
 X=-2**P
 h=vp(X**n-1,p)
 N=2*h+2; q=p**N
 assert p>N
 z=pow(X,p**(N-1),q)
 assert pow(z,n,q)==1 and z%p==X%p
 assert vp(X-z,p)==h
 u=(X*pow(z,-1,q)-1)%q
 def log(t):
  return sum(((-1)**(j-1))*pow(t,j,q)*pow(j,-1,q) for j in range(1,N))%q
 def g(k,a):
  if (a-k)%n==0:return 0
  eta=(pow(1+u,k,q)-1)%q
  return log(eta*pow((1-pow(z,(a-k)%n,q))%q,-1,q)%q)
 full=[[g(k,a) for a in range(1,n+1)] for k in range(1,n+1)]
 prim=[[g(k,a) for a in range(1,n) if gcd(a,n)==1] for k in range(1,n+1)]
 full_type=smith(full,p,N); prim_type=smith(prim,p,N)
 assert full_type=={h:n-1,2*h:1}
 assert prim_type=={h:sum(gcd(a,n)==1 for a in range(1,n))}
 print('p',p,'P',P,'n',n,'h',h,'additive',full_type,'primitive cols',prim_type,flush=True)
 if all(n%d for d in range(2,int(n**.5)+1)):
  pmat=[[g(k,a) for a in range(1,n)] for k in range(1,n)]
  inherited=[[g(k,(k*b)%n) for b in range(n) if b!=1] for k in range(1,n)]
  pruned=[[(v-w)%q for v,w in zip(row,inherited[0])] for row in inherited[1:]]
  pt,it,qt=smith(pmat,p,N),smith(inherited,p,N),smith(pruned,p,N)
  assert pt=={h:n-1}
  # Chosen tested prime-rank examples have good class/zeta factors.
  assert it=={h:(n+1)//2,2*h:(n-3)//2}
  assert qt==({h:(n+1)//2,2*h:(n-5)//2} if n>5 else {h:3})
  print('prime primitive',pt,'inherited',it,'pruned',qt,flush=True)
for p,P,n in [(11,1,5),(29,2,7),(1093,2,91),(43,1,7),(61,2,15)]:
 matrices(p,P,n)
print('ALL EXACT CHECKS PASSED')
