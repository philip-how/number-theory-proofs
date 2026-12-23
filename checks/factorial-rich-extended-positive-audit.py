"""Independent positive candidate audit. Python exact arbitrary-precision arithmetic.
Usage: python rich-more-verify.py input G K minp maxp mode."""
import sys,math
from pathlib import Path
path,G,K,minp,maxp,mode=sys.argv[1],*(int(x) for x in sys.argv[2:])
def primes(L):
 a=bytearray(b'\x01')*(L+1);a[:2]=b'\x00\x00'
 for p in range(2,math.isqrt(L)+1):
  if a[p]:a[p*p:L+1:p]=b'\x00'*((L-p*p)//p+1)
 return [p for p in range(2,L+1) if a[p]]
P=primes(max(maxp,1009))
def test_prime(p):
 return p>=2 and all(p%q for q in P if q*q<=p)
seen=set();count=0;checks=0
for line in Path(path).read_text().splitlines():
 c,d,t,k=map(int,line.split())
 assert 0<c<2**256 and c==d*t and c not in seen
 seen.add(c)
 fs=[];z=d
 for p in P:
  if p>G:break
  if z%p==0:
   assert p>=5;z//=p;assert z%p
   fs.append(p)
 assert z==1 and len(fs)>=K
 z=t;ts=[]
 for p in P:
  if p*p>z:break
  if z%p==0:
   z//=p;assert z%p
   ts.append(p)
 if z>1:ts.append(z)
 assert len(ts)==mode and all(minp<=q<=maxp and test_prime(q) for q in ts)
 fs+=ts;assert len(fs)==k and len(set(fs))==k and math.prod(fs)==c
 for p in fs:
  m=p*p;f=1;target=(-c)%m
  for n in range(1,2*p):
   f=f*n%m;assert f!=target,(c,p,n)
   checks+=1
 for p in P:
  if p>1009:break
  m=p*p;f=1;target=(-c)%m
  for n in range(1,min(2*p,301)):
   f=f*n%m;assert f!=target,(c,p,n)
   checks+=1
 count+=1
 print('verified',count,c,k,flush=True)
print('verified total',count,'recurrences',checks)
