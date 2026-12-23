#!/usr/bin/env python3
"""Verify factor completeness and actual phases against independently computed GMP primitive gcds."""
import math,json,pathlib,subprocess,time,os
from collections import defaultdict
root=pathlib.Path('rank-bank-output')
while not (root/'contact_bank.json').exists() or not (root/'raw_gcd.log').exists() or not (root/'raw_gcd.log').read_text().rstrip().endswith('done'):time.sleep(3)
while True:
 try:data=json.loads((root/'contact_bank.json').read_text());break
 except json.JSONDecodeError:time.sleep(1)
D=data['D'];assert D==50000;rows=data['records'];by=defaultdict(list)
for p,d,t,r,a,m in rows:
 assert d>=2 and d<=D and t in (3,-3,5,-5) and p>2 and p<2**64
 by[d,t].append((p,r,a,m))
ps=sorted({row[0] for row in rows})
gp=__import__('shutil').which(os.environ.get('GP_BINARY','gp'));assert gp, 'Install PARI/GP or set GP_BINARY'
program=f'ps={ps};for(i=1,#ps,if(!isprime(ps[i]),error("not prime",ps[i])));print("APRCL verified ",#ps);\n'
q=subprocess.run([str(gp),'-fq','-s','128M'],input=program,text=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=600)
assert q.returncode==0 and f'APRCL verified {len(ps)}' in q.stdout and not q.stderr,(q.stdout,q.stderr)
print(q.stdout.strip(),flush=True)
spf=list(range(D+1))
for p in range(2,math.isqrt(D)+1):
 if spf[p]==p:
  for i in range(p*p,D+1,p):
   if spf[i]==i:spf[i]=p
def fac(d):
 a=[]
 while d>1:
  p=spf[d];a.append(p)
  while d%p==0:d//=p
 return a
gcds={}
for line in (root/'raw_gcd.tsv').read_text().splitlines():
 d,t,g=map(int,line.split());assert (d,t) not in gcds and g>1 and 2<=d<=D and t in (3,-3,5,-5);gcds[d,t]=g
seen=0;maxs={t:(0,0) for t in (3,-3,5,-5)}
for d in range(2,D+1):
 for t in (3,-3,5,-5):
   g=gcds.get((d,t),1)
   if g>maxs[t][0]:maxs[t]=(g,d)
   side=by.get((d,t),[]);assert len({p for p,r,a,m in side})==len(side)
   for p,r,a,m in side:
    assert g%p==0 and pow(2,d,p)==1 and all(pow(2,d//q,p)!=1 for q in fac(d))
    while g%p==0:g//=p
    assert 0<=r<d and pow(2,r,p)==t%p
    p2=p*p;W=pow(2,d,p2)==1
    if a is None:assert m is None and W and pow(t,d,p2)!=1
    else:assert m==(d if W else p*d) and 0<=a<m and pow(2,a,p2)==t%p2
    seen+=1
   assert g==1,(d,t,g)
 if d%5000==0:print('verified',d,'records',seen,flush=True)
assert seen==len(rows)
print('ALL COMPLETE',seen,len(ps),maxs,flush=True)
