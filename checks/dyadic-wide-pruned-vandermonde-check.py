# Exact finite checks of wide-pruned shared-log Smith exponents.
# This implementation uses only modular integer operations; it is not a proof.
from collections import Counter
from math import gcd
from time import monotonic

def vp(a,p):
 if a==0:return 10**6
 t=0
 while a%p==0:a//=p;t+=1
 return t

def smith(A,p,N):
 q=p**N
 A=[row[:] for row in A]
 r,c=len(A),len(A[0])
 out=[]
 for i in range(min(r,c)):
  v,j,k=min((min(N,vp(A[j][k],p)),j,k) for j in range(i,r) for k in range(i,c))
  if v>=N:out.extend([N]*(min(r,c)-i));break
  A[i],A[j]=A[j],A[i]
  for row in A:row[i],row[k]=row[k],row[i]
  ppower=p**v
  inv=pow(A[i][i]//ppower,-1,p**(N-v))
  for j in range(i+1,r):
   mul=(A[j][i]//ppower*inv)%(p**(N-v))
   for k in range(i+1,c):A[j][k]=(A[j][k]-mul*A[i][k])%q
   A[j][i]=0
  out.append(v)
 return out

def check(p,P,n):
 X=-2**P; A=abs(X**n-1); h=vp(A,p); d=n-1
 assert h>0 and pow(X,n,p)==1
 assert all(pow(X,j,p)!=1 for j in range(1,n))
 N=h*d+2; q=p**N
 assert p>N # all retained denominators prime to p
 z=pow(X,p**(N-1),q)
 assert pow(z,n,q)==1 and vp(X-z,p)==h
 u=(X*pow(z,-1,q)-1)%q
 # choose genuine inherited-pruned multipliers, not necessarily prime.
 ks=[]; seen=set()
 for j in range(1,p*10):
  k=1+2*n*j
  if gcd(k,A)==1 and k%p not in (0,1) and k%p not in seen:
   ks.append(k);seen.add(k%p)
   if len(ks)==d:break
 assert len(ks)==d
 invs=[0]+[(-1)**(s+1)*pow(s,-1,q)%q for s in range(1,N)]
 def log(t):
  val=0; term=1
  for s in range(1,N):
   term=term*t%q
   val=(val+term*invs[s])%q
  # for omitted s>=N with p>N, sh-v_p(s)>=N
  return val
 m=[pow((1-pow(z,(b-1)%n,q))%q,-1,q) for b in range(n) if b!=1]
 base=[log(u*v%q) for v in m]
 L=[]
 for k in ks:
  eta=(pow(1+u,k,q)-1)%q
  L.append([(log(eta*v%q)-w)%q for v,w in zip(m,base)])
 result=smith(L,p,N)
 assert result==[h*s for s in range(1,d+1)], (p,n,h,result)
 print('p',p,'P',P,'n',n,'depth',h,'matrix',d,'Smith range',result[0],result[-1], 'checked',len(result),'exact invariants',flush=True)

if __name__=='__main__':
 for args in [(11,1,5),(29,2,7),(1093,2,91)]:
  start=monotonic(); check(*args); print('seconds',round(monotonic()-start,2),flush=True)
 print('ALL EXACT CHECKS PASSED')
