import sympy as S
from random import Random
from itertools import accumulate
from sympy import primerange
rng=Random(20261228)
X,A,B=S.symbols('X A B')

def relation(B1,B2,p,D):
 for deg in range(1,D+1):
  pairs=[(i,j) for i in range(deg+1) for j in range(deg+1-i)]
  cols=[S.Poly(B1**i*B2**j,X,modulus=p) for i,j in pairs]
  nr=max(c.degree() for c in cols)+1
  mat=[[int(c.nth(k))%p for c in cols] for k in range(nr)]
  rank=0;piv=[]
  for j in range(len(cols)):
   i=next((i for i in range(rank,nr) if mat[i][j]),None)
   if i is None:continue
   mat[rank],mat[i]=mat[i],mat[rank];inv=pow(mat[rank][j],-1,p)
   mat[rank]=[v*inv%p for v in mat[rank]]
   for i in range(nr):
    if i!=rank and mat[i][j]:
     a=mat[i][j];mat[i]=[(v-a*w)%p for v,w in zip(mat[i],mat[rank])]
   piv.append(j);rank+=1
  if rank<len(cols):
   j=next(j for j in range(len(cols)) if j not in piv);v=[0]*len(cols);v[j]=1
   for i,k in enumerate(piv):v[k]=-mat[i][j]%p
   return S.Poly(sum((v[k]+p*rng.randrange(-1,2))*A**i*B**j for k,(i,j) in enumerate(pairs) if v[k]),A,B)
 raise Exception('no relation')

def poly(expr,p):return S.Poly(expr,X,modulus=p)
def sub(G,U,V,p):
 res=poly(0,p)
 for (i,j),k in G.terms():res+=poly(int(k),p)*U**i*V**j
 return res
def divp(P,p):
 vals=P.all_coeffs();assert all(int(v)%p==0 for v in vals)
 return S.Poly.from_list([int(v)//p for v in vals],gens=X,modulus=p)
def frob(C,p):return S.Poly.from_dict({(i[0]*p,):int(v) for i,v in C.terms()},gens=X,modulus=p)
def q(x,p):return ((pow(int(x),p-1,p*p)-1)//p)%p
checks=0; evals=0
for p in primerange(11,42):
 for _ in range(4):
  ds=[rng.randrange(1,3) for i in range(4)]
  ss=[0]+list(accumulate(ds)); BB=[S.prod(X+j for j in range(ss[i]+1,ss[i+1]+1)) for i in range(4)]
  B1=BB[0]
  for i in range(1,4):
   Bi=BB[i]; G=relation(B1,Bi,p,ds[0]+ds[i])
   U,V=poly(B1,p*p),poly(Bi,p*p)
   lo=sub(G,U,V,p*p);K=divp(lo,p);P=divp(sub(G,U**p,V**p,p*p)-lo,p)
   C1=poly(B1,p)*sub(G.diff(A),poly(B1,p),poly(Bi,p),p)
   Ci=poly(Bi,p)*sub(G.diff(B),poly(B1,p),poly(Bi,p),p)
   assert not C1.is_zero and not Ci.is_zero
   DD=poly(B1*Bi,p)
   rhs=poly(S.diff(B1,X)*Bi,p)*frob(C1,p)+poly(S.diff(Bi,X)*B1,p)*frob(Ci,p)-DD*K.diff()
   assert DD*P.diff()==rhs
   for n in range(p-ss[-1]):
    assert (int(P.eval(n))-int(C1.eval(n))*q(B1.subs(X,n),p)-int(Ci.eval(n))*q(Bi.subs(X,n),p))%p==0
    evals+=1
   checks+=1
print('PASS',checks,'relations and derivatives,',evals,'actual linear digit transforms')
