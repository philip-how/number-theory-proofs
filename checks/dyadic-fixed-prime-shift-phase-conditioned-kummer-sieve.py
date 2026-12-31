"""Exact actual fixed-prime-shift phase sieve with finite Kummer candidate weights."""
from math import gcd,isqrt,lcm
from fractions import Fraction as F
from functools import lru_cache
import itertools
N=10**6
spf=list(range(N+1))
phi=list(range(N+1))
for p in range(2,isqrt(N)+1):
 if spf[p]==p:
  for m in range(p*p,N+1,p):
   if spf[m]==m:spf[m]=p
primes=[p for p in range(2,N+1) if spf[p]==p]
for p in primes:
 for m in range(p,N+1,p):phi[m]-=phi[m]//p
def factors(n):
 a={}
 while n>1:
  p=spf[n] if n<=N else next((p for p in primes if n%p==0),n)
  a[p]=a.get(p,0)+1;n//=p
 return a
def order(p):
 d=p-1
 for q in factors(d):
  while d%q==0 and pow(2,d//q,p)==1:d//=q
 return d
def tot(n):
 return n*prod_fraction(F(p-1,p) for p in factors(n))
def prod_fraction(it):
 v=F(1)
 for z in it:v*=z
 return v
CUT=2000
SCALE=10**15
tail=0
for p in primes:
 if p<=CUT or p==3511:continue
 d=order(p)
 den=(p-1)*phi[d]
 tail+=(SCALE+den-1)//den
tail=F(tail,SCALE)+F(7,1000)
assert tail==F(3832151280289,500000000000000)
print('tail',float(tail),tail,flush=True)
def events(c):
 # positive shift only
 E=[]
 for p in [p for p in primes[1:] if p<=CUT]+[3511]:
  if c%p==0:continue
  d=order(p); x=1;a=None
  for i in range(d):
   if x==(-c)%p:a=i;break
   x=x*2%p
  if a is None:continue
  x=pow(2,a,p*p)
  if p in [1093,3511]:
   if (x+c)%(p*p):continue
   L=d
  else:
   B=(pow(2,d,p*p)-1)//p
   k=((-c*pow(x,-1,p*p)% (p*p)-1)//p)*pow(B,-1,p)%p
   a+=d*k;L=p*d
  assert pow(2,a,p*p)==(-c)%(p*p)
  if gcd(a,L)==1:E.append((p,a,L))
 return E
def mass(c,L,S):
 # finite equal-order necessary tests and exact contact phase requirement mod L
 f=factors(L);h=f.pop(2,0)
 W=F(1);T=F(1) if c in S else F(0)
 for ell in S:
  e=f.get(ell,0);delta=F(ell,ell**3-1)
  if e:
   w=F(ell**3,ell**3-1)/ell**(2*e)
   char=w
  else:
   w=1-2*delta
   char=-2*delta
  W*=w;T*=char if ell==c else w
 # d=c positive prime, eta=(-1)^((c-1)/2)
 eta=1 if c%4==1 else -1
 if h==0:return (47*W-9*T)/112
 if h==1:return (W+eta*T)/8+(W-T)/8+F(9,224)*(W+T)
 if h==2:return (W-T)/16+(W+T)/56
 return (W+T)*F(2,7*2**(2*h))
def merge(a,m,b,n):
 g=gcd(m,n)
 if (a-b)%g:return None
 q=n//g
 t=0 if q==1 else ((b-a)//g)*pow(m//g,-1,q)%q
 return (a+m*t)%(m*q),m*q
def run(c):
 E=events(c)
 # exact union bound for low actual owner classes; use ceil to avoid huge denominator if needed
 safe=1-sum(F(1,tot(L)) for p,a,L in E)-tail
 S0=set(p for p in primes if 3<=p<=499)
 # rank strongest 8 by individual event mass (using extended S per candidate)
 scored=[]
 for event in E:
  p,a,L=event;S=S0|(set(factors(L))-{2})
  scored.append((mass(c,L,sorted(S)),event))
 picked=[x[1] for x in sorted(scored,reverse=True)[:8]]
 S=sorted(S0|{ell for p,a,L in picked for ell in factors(L) if ell!=2})
 survive=mass(c,1,S)
 for k in range(1,len(picked)+1):
  for seq in itertools.combinations(picked,k):
   a,L=0,1
   for p,b,m in seq:
    res=merge(a,L,b,m)
    if res is None:break
    a,L=res
   else:survive+=(-1)**k*mass(c,L,S)
 assert survive>0 and safe>0
 threshold={3:'2.77',5:'3.17',7:'1.91',11:'3.55',13:'1.51',17:'2.88',19:'3.58',23:'3.18',29:'3.65',31:'1.91'}[c]
 assert safe-F(threshold)*survive>0
 print(c,'events',len(E), 'safe',float(safe),'support',float(survive),'cutoff',float(safe/survive),'picked',picked,flush=True)
 return safe,survive,picked
if __name__=='__main__':
 for c in [3,5,7,11,13,17,19,23,29,31]:run(c)
