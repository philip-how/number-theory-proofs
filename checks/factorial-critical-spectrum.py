from math import prod

def vp(x,p):
 if not x:return float("inf")
 v=0
 while x%p==0:v+=1;x//=p
 return v

def coefficients(n,M):
 a=[1]
 for k in range(1,n+1):
  a.append(0)
  for i in range(len(a)-1,0,-1):a[i]=(k*a[i]+a[i-1])%M
  a[0]=k*a[0]%M
 return a

def hensel_positive(a,p,t,k):
 f=[0]*t+[1];q=[v%p for v in a[t:]]
 assert q[0]
 inv=[pow(q[0],-1,p)]
 for i in range(1,t):
  inv.append((-sum(q[j]*inv[i-j] for j in range(1,min(i,len(q)-1)+1))*inv[0])%p)
 M=p
 for z in range(1,k):
  ef=[]
  for i in range(len(a)):
   v=a[i]-sum(f[j]*q[i-j] for j in range(max(0,i-len(q)+1),min(t,i)+1))
   assert v%M==0
   ef.append(v//M%p)
  df=[sum(ef[j]*inv[i-j] for j in range(i+1))%p for i in range(t)]
  dq=[(ef[i]-sum(df[j]*q[i-j] for j in range(max(0,i-len(q)+1),min(t-1,i)+1)) )%p for i in range(t,len(a))]
  assert dq[-1]==0
  f=[v+(M*df[i] if i<t else 0) for i,v in enumerate(f)]
  q=[v+M*dq[i] for i,v in enumerate(q)]
  M*=p
 assert all((a[i]-sum(f[j]*q[i-j] for j in range(max(0,i-len(q)+1),min(t,i)+1)))%M==0 for i in range(len(a)))
 return f

def disc(f):
 if len(f)==3:
  c,b,_=f
  return b*b-4*c
 if len(f)==4:
  d,c,b,_=f
  return b*b*c*c-4*c**3-4*b**3*d-27*d*d+18*b*c*d
 raise ValueError

# n=3 p=11 has positive critical point tau with unit P''/2.
p=11;n=3;k=13;M=p**k;a=coefficients(n,M)
tau=0;m=p
while m<M:
 t=(-( (3*tau*tau+12*tau+11)//m) * pow(6*tau+12,-1,p))%p
 tau+=m*t
 m*=p
assert (3*tau*tau+12*tau+11)%M==0 and vp(tau,p)==1
crit=(tau+1)*(tau+2)*(tau+3)
for L in range(3,11):
 for unit in [1,2,3,4,5,6,7,8,9,10]:
  c=(-crit+unit*p**L)%M
  g=a.copy();g[0]=(g[0]+c)%M
  assert vp(g[0],p)==2
  f=hensel_positive(g,p,2,k)
  assert vp(disc(f),p)==L
print('80 exact quadratic-tail checks: n=3, p=11, depths 3..10')
# Known midpoint harmonic degeneracies t=3, c chosen at exact depth two.
for p,n in [(1093,546),(3511,1755)]:
 k=5;M=p**k;a=coefficients(n,M)
 assert vp(a[1],p)==1 and vp(a[2],p)>=1 and vp(a[3],p)==0
 for z in [1,2,3,7,19,103]:
  c=(-a[0]+z*p**2)%M
  g=a.copy();g[0]=(g[0]+c)%M
  f=hensel_positive(g,p,3,k)
  assert vp(disc(f),p)==3,(p,n,z,f)
 print('6 exact cubic positive-factor checks:',p,n,'discriminant depth 3, two critical heights 3/2')
