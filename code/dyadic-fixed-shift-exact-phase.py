# Exact signed phase refinement; first run the companion D=50000 rank checker.
import math, json, sys
S=10**12; B=50003; D=50000; H=12
prime=bytearray(b'\x01')*(B+1); prime[:2]=b'\x00'*2
for p in range(2,math.isqrt(B)+1):
 if prime[p]:prime[p*p::p]=b'\x00'*((B-p*p)//p+1)
def order(p):
 d=p-1;v=d;q=2
 while q*q<=v:
  if v%q==0:
   while v%q==0:v//=q
   while d%q==0 and pow(2,d//q,p)==1:d//=q
  q+=1
 if v>1:
  while d%v==0 and pow(2,d//v,p)==1:d//=v
 assert pow(2,d,p)==1
 return d
def phase(t,p,d):
 p2=p*p;m=d if pow(2,d,p2)==1 else p*d
 assert (m==d)==(p in (1093,3511))
 if math.gcd(t,p)!=1 or pow(t,m,p2)!=1:return None
 # baby step giant step modulo p
 k=math.isqrt(d)+1; a=1;baby={}
 for j in range(k):
  baby.setdefault(a,j);a=2*a%p
 step=pow(a,-1,p);v=t%p;r=None
 for i in range(k+1):
  if v in baby:
   j=i*k+baby[v]
   if j<d:r=j;break
  v=v*step%p
 assert r is not None and pow(2,r,p)==t%p
 if m!=d:
  v=t*pow(pow(2,r,p2),-1,p2)%p2
  z=pow(2,d,p2);assert v%p==z%p==1 and z!=1
  r+=d*((v-1)//p*pow((z-1)//p,-1,p)%p)
 assert 0<=r<m and pow(2,r,p2)==t%p2
 return (p,m,r)
def crt(a,m,b,n):
 g=math.gcd(m,n)
 if (a-b)%g:return None
 t=((b-a)//g*pow(m//g,-1,n//g))%(n//g) if n//g>1 else 0
 return (a+m*t,m//g*n)
def ceil(n,d):return (n+d-1)//d
def one(t):
 classes=[]
 for p in range(3,B+1):
  if prime[p]:
   z=phase(t,p,order(p))
   if z:classes.append(z)
 classes.sort(key=lambda z:z[1])
 anchors=classes[:H];M=math.lcm(*(m for _,m,_ in anchors))
 subs=[]
 for i,(p,m,r) in enumerate(anchors):
  new=[(r,m,1)]
  for a,k,sign in subs:
   z=crt(a,k,r,m)
   if z:new.append((*z,-sign))
  subs+=new
 u=sum(sign*(M//m) for a,m,sign in subs)
 assert 0<=u<=M
 weights=[]
 for p,d,r in classes[H:]:
  cov=0
  for a,m,sign in subs:
   g=math.gcd(m,d)
   if (a-r)%g==0:cov+=sign*(M//m)*g
  assert 0<=cov<=M
  weights.append((p,ceil(S*(M-cov),M*d)))
 base=ceil(S*u,M)
 def bound(K):
  assert all(p<=K+3 for p,_,_ in anchors)
  return base+sum(w for p,w in weights if p<=K+3)+K*ceil(S,D+1)
 lo=30000;hi=D
 assert bound(lo)<S
 while hi-lo>1:
  mid=(lo+hi)//2
  if bound(mid)<S:lo=mid
  else:hi=mid
 assert bound(lo)<S<=bound(lo+1)
 expected={3:(46121,999980975356),-3:(44107,999988505627),5:(40515,999993820211),-5:(37983,999991112758)}
 assert (lo,bound(lo))==expected[t]
 out={'target':t,'D':D,'K':lo,'upper':bound(lo),'next':bound(lo+1),'anchor_count':len(anchors),'anchor_modulus':M,'anchor_union_upper':base,'eligible':sum(p<=lo+3 for p,_,_ in classes),'anchors':anchors,'term_count':len(subs),'fixed_upper':bound(lo)-lo*ceil(S,D+1)}
 print(json.dumps(out),flush=True)
 return out
if __name__=='__main__':
 print(json.dumps([one(t) for t in (3,-3,5,-5)]),flush=True)
