import json,math,time,pathlib
P=pathlib.Path('rank-bank-output/contact_bank.json')
while not P.exists():time.sleep(3)
while True:
 try:data=json.loads(P.read_text());break
 except json.JSONDecodeError:time.sleep(1)
S=10**12
def crt(a,m,b,n):
 g=math.gcd(m,n)
 if (a-b)%g:return None
 h=n//g;k=((b-a)//g*pow(m//g,-1,h))%h if h>1 else 0
 return a+m*k,m*h
def up(x,y):return (x+y-1)//y
def upper(rows,A):
 rows=sorted(rows,key=lambda r:(r[-1],r[2],r[0]));anchors=rows[:A];M=math.lcm(*(r[-1] for r in anchors));subs=[]
 for p,d,t,r,a,m in anchors:
  new=[(a,m,1)]
  for b,n,s in subs:
   x=crt(b,n,a,m)
   if x:new.append((*x,-s))
  subs+=new
 u=sum(s*(M//m) for a,m,s in subs);assert 0<=u<=M
 acc=up(S*u,M)
 for _,_,_,_,r,d in rows[A:]:
  v=0
  for a,m,s in subs:
   g=math.gcd(d,m)
   if (a-r)%g==0:v+=s*g*M//m
  assert 0<=v<=M
  acc+=up(S*(M-v),M*d)
 return {'anchor_count':A,'subsets':len(subs),'anchor_upper':up(S*u,M),'upper':acc,'anchors':anchors}
out={}
allrows=[r for r in data['records'] if r[-1] is not None]
for target in (3,-3,5,-5,'all'):
 rows=[r for r in allrows if target=='all' or r[2]==target];cases=[]
 for A in (12,16,20):
  cases.append(upper(rows,A));print(target,A,cases[-1]['upper'],cases[-1]['subsets'],flush=True)
 out[str(target)]=min(cases,key=lambda z:z['upper'])
json.dump(out,open('rank-bank-output/union.json','w'))
print('final',json.dumps(out),flush=True)
