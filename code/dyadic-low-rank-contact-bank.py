#!/usr/bin/env python3
"""Exact signed contact bank for tame ranks <=50000, with deterministic 64-bit primality."""
from math import gcd,isqrt,lcm
from functools import lru_cache
import json,sys,sympy as sp
D=50000;H=1000000;S=10**12
__import__("pathlib").Path("rank-bank-output").mkdir(exist_ok=True)
@lru_cache(None)
def factors(n):
 fs={int(p):int(e) for p,e in sp.factorint(n).items()}
 assert __import__('math').prod(p**e for p,e in fs.items())==n
 for p in fs:assert p<2**64 and prime64(p)
 return fs
def prime64(n):
 if n<2:return False
 for p in (2,3,5,7,11,13,17,19,23,29,31,37):
  if n%p==0:return n==p
 s=0;d=n-1
 while d%2==0:s+=1;d//=2
 for a in (2,325,9375,28178,450775,9780504,1795265022):
  if a%n==0:continue
  x=pow(a,d,n)
  if x==1 or x==n-1:continue
  for _ in range(s-1):
   x=x*x%n
   if x==n-1:break
  else:return False
 return True
def phase(t,p,d):
 k=isqrt(d)+1;x=1;baby={}
 for j in range(k):baby.setdefault(x,j);x=x*2%p
 step=pow(x,-1,p);x=t%p;r=None
 for i in range(k+1):
  if x in baby:
   j=i*k+baby[x]
   if j<d:r=j;break
  x=x*step%p
 assert r is not None and pow(2,r,p)==t%p
 p2=p*p;z=pow(2,d,p2)
 if z==1:
  if pow(t,d,p2)!=1:return [p,d,t,r,None,None]
  a=r;m=d
 else:
  v=t*pow(pow(2,r,p2),-1,p2)%p2
  assert v%p==z%p==1
  a=r+d*((v-1)//p*pow((z-1)//p,-1,p)%p);m=p*d
 assert 0<=a<m and pow(2,a,p2)==t%p2
 return [p,d,t,r,a,m]
values=[1]*(D+1)
for d in range(1,D+1):
 a,r=divmod((1<<d)-1,values[d]);assert r==0
 for e in range(2*d,D+1,d):values[e]*=a
 values[d]=a
print('cyclotomic values done',flush=True)
records=[];counts={3:0,-3:0,5:0,-5:0};maxg={3:(0,0),-3:(0,0),5:(0,0),-5:(0,0)}
for d in range(2,D+1):
 a=values[d]
 for c in (3,5):
  b=pow(c,d,a);g0=gcd(a,b-1);g1=gcd(a,b+1) if d%2 else g0
  for t,g in ((c,g0),(-c,g1)):
   while (q:=gcd(g,d))>1:g//=q
   if g>maxg[t][0]:maxg[t]=(g,d)
   assert g<6700000000000000,(d,t,g)
   for p in factors(g):
    assert pow(2,d,p)==1 and all(pow(2,d//q,p)!=1 for q in factors(d))
    assert pow(t,d,p)==1
    records.append(phase(t,p,d));counts[t]+=1
 if d%5000==0:print('rank',d,'records',len(records),'max',maxg,flush=True)
 assert len({(r[0],r[2]) for r in records})==len(records) if d%5000==0 else True
def crt(a,m,b,n):
 g=gcd(m,n)
 if (a-b)%g:return None
 h=n//g;k=((b-a)//g*pow(m//g,-1,h))%h if h>1 else 0
 return a+m*k,m*h
def ceil(n,d):return (n+d-1)//d
def union_upper(rows,A=12):
 rows=sorted(rows,key=lambda r:r[-1]);anchors=rows[:A];M=lcm(*(r[-1] for r in anchors));subs=[]
 for p,d,t,r,a,m in anchors:
  new=[(a,m,1)]
  for b,n,s in subs:
   x=crt(b,n,a,m)
   if x:new.append((*x,-s))
  subs+=new
 u=sum(s*(M//m) for a,m,s in subs);assert 0<=u<=M
 full=ceil(S*u,M)
 for _,_,_,_,r,d in rows[A:]:
  v=0
  for a,m,s in subs:
   g=gcd(d,m)
   if (a-r)%g==0:v+=s*g*M//m
  assert 0<=v<=M
  full+=ceil(S*(M-v),M*d)
 return full,ceil(S*u,M),[r[:3]+r[4:] for r in anchors]
summary={}
masks=[]
for t in (3,-3,5,-5):
 rows=[r for r in records if r[2]==t]
 good=bytearray(b'\x01')*(H+1);good[0]=0
 square=[r for r in rows if r[-1] is not None]
 for p,d,t,r,a,m in square:
  a=a or m
  if a<=H:good[a:H+1:m]=b'\x00'*((H-a)//m+1)
 summary[t]={'support_count':len(rows),'max_prime':max(r[0] for r in rows),'max_gcd':maxg[t],'square_count':len(square),'W_support':[(r[0],r[4]) for r in rows if pow(2,r[1],r[0]**2)==1],'max_square_phase':max(r[-2] for r in square),'clear_rows_H':sum(good),'union_upper':union_upper(square)}
 masks.append(good)
sim=sum(all(x) for x in zip(*masks))
summary['sim_clear']=sim
print('SUMMARY',json.dumps(summary),flush=True)
json.dump({'D':D,'H':H,'records':records,'summary':summary},open('rank-bank-output/contact_bank.json','w'),separators=(',',':'))
