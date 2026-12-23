#!/usr/bin/env python3
"""Exact sample checks of split tame rank, Cauchy principal rank, and native gains."""
from math import isqrt,gcd
def prime(p):return p>1 and all(p%d for d in range(2,isqrt(p)+1))
def factors(n):
 out=[];q=2
 while q*q<=n:
  if n%q==0:
   out.append(q)
   while n%q==0:n//=q
  q+=1
 if n>1:out.append(n)
 return out
def order(a,q):
 d=q-1
 for l in factors(d):
  while d%l==0 and pow(a,d//l,q)==1:d//=l
 return d
def rank(a,q):
 a=[row[:] for row in a];n=len(a);m=len(a[0]);r=0
 for j in range(m):
  i=next((i for i in range(r,n) if a[i][j]%q),None)
  if i is None:continue
  a[r],a[i]=a[i],a[r]
  inv=pow(a[r][j]%q,-1,q)
  a[r]=[v*inv%q for v in a[r]]
  for i in range(r+1,n):
   if a[i][j]%q:
    b=a[i][j];a[i]=[(x-b*y)%q for x,y in zip(a[i],a[r])]
  r+=1
  if r==n:return r
 return r
def lift(x,c,m,q,k):
 Q=q
 for i in range(1,k):
  v=(c*pow(x,m)+2)//Q
  z=(-v*pow(c*m*pow(x,m-1,q)%q,-1,q))%q
  x+=Q*z;Q*=q
 assert (c*pow(x,m)+2)%Q==0
 return x
def test(q,c,m,L):
 if gcd(q,2*c*m*L)>1:return None
 th=[x for x in range(1,q) if (c*pow(x,m,q)+2)%q==0]
 if len(th)!=m:return None
 d=order(2,q);e=d//gcd(d,L)
 if e <= m*isqrt(q)+2*m+1+m:return None # strictly stronger than required
 h=1
 while pow(2,d,q**(h+1))==1:h+=1
 g=next(g for g in range(2,q) if order(g,q)==q-1)
 logs={};v=1
 for i in range(q-1):logs[v]=i;v=v*g%q
 safe=[];contacts=[];x=2%q;step=pow(2,L,q)
 for j in range(e):
  t=1+j*L
  vs=[(1-x*y)%q for y in th]
  if all(vs):safe.append((t,vs))
  else:contacts.append((t,vs.index(0)))
  x=x*step%q
 base=safe[0][1]
 rows=[[ (logs[v]-logs[b])%(q-1) for v,b in zip(vs,base)] for _,vs in safe]
 for l in factors(q-1):assert rank(rows,l)==m,(q,c,m,L,e,l)
 Q=q**(h+1);th1=[lift(y,c,m,q,h+1) for y in th]
 mat=[]
 for t,_ in safe[:m]:
  x=pow(2,t,Q);z=pow(2,t+L*e,Q)
  v=[(1-x*y)%Q for y in th1];w=[(1-z*y)%Q for y in th1]
  ratios=[(b*pow(a,-1,Q))%Q for a,b in zip(v,w)]
  assert all((u-1)%q**h==0 for u in ratios)
  mat.append([((u-1)//q**h)%q for u in ratios])
 assert rank(mat,q)==m
 gains=0
 if h>1:
  Q2=q**(h+1);M=q**h
  for t,j in contacts:
   x=pow(2,t,Q2);z=pow(2,t+L*e,Q2)
   v=[(1-x*y)%Q2 for y in th1];w=[(1-z*y)%Q2 for y in th1]
   if v[j]%(q*q)==0:continue
   assert v[j]%q==w[j]%q==0 and w[j]%(q*q)
   ratio=[(w[i]//q*pow(v[i]//q,-1,M))%M if i==j else (w[i]*pow(v[i],-1,M))%M for i in range(m)]
   assert all((u-1)%M==0 for i,u in enumerate(ratio) if i!=j)
   assert (ratio[j]-1)%q**(h-1)==0 and (ratio[j]-1)%q**h
   gains+=1
 return gains
tests=gains=0
for q in [p for p in range(5,600) if prime(p)]+[1093,3511]:
 for c in [1,-1,3,-3,5,-5,7,-7,9,-9]:
  for m in [2,3,4]:
   for L in [1,2,3]:
    z=test(q,c,m,L)
    if z is not None:tests+=1;gains+=z
print('verified',tests,'split tame + Cauchy principal banks,',gains,'actual exact valuation-one native gains')
