import sympy as S
from random import Random
from itertools import product
from sympy import primerange

rng=Random(20261228)
X,A,B=S.symbols('X A B')
checks=0; contacts=0; nonzeroK=0
for p in primerange(5,38):
 for d1 in range(1,4):
  for d2 in range(1,4):
   if d1+d2>=p:continue
   B1=S.prod(X+j for j in range(1,d1+1))
   B2=S.prod(X+j for j in range(d1+1,d1+d2+1))
   # Build relation by factoring integer resultant, reduce factors mod p,
   # then choose least-degree relation among factors of modular resultant.
   R=S.resultant(B1-A,B2-B,X)
   # Sympy lacks multivariate GF factor, use minimal-degree relation nullspace
   G=None
   for deg in range(1,d1+d2+1):
    pairs=[(i,j) for i in range(deg+1) for j in range(deg+1-i)]
    cols=[S.Poly(B1**i*B2**j,X,modulus=p) for i,j in pairs]
    nr=max(c.degree() for c in cols)+1
    mat=[[int(c.nth(k))%p for c in cols] for k in range(nr)]
    rank=0;piv=[]
    for j in range(len(cols)):
     i=next((i for i in range(rank,nr) if mat[i][j]),None)
     if i is None:continue
     mat[rank],mat[i]=mat[i],mat[rank]; inv=pow(mat[rank][j],-1,p)
     mat[rank]=[v*inv%p for v in mat[rank]]
     for i in range(nr):
      if i!=rank and mat[i][j]:
       a=mat[i][j];mat[i]=[(v-a*w)%p for v,w in zip(mat[i],mat[rank])]
     piv.append(j);rank+=1
    if rank<len(cols):
     j=next(j for j in range(len(cols)) if j not in piv);v=[0]*len(cols);v[j]=1
     for i,k in enumerate(piv):v[k]=-mat[i][j]%p
     G=S.Poly(sum((v[k]+p*rng.randrange(-1,2))*A**i*B**j for k,(i,j) in enumerate(pairs) if v[k]),A,B)
     break
   assert G is not None
   # Modular poly utility functions, independent direct polynomial division by p.
   def pp(expr,mod): return S.Poly(expr,X,modulus=mod)
   def sub(G,U,V,mod):
    U,V=pp(U,mod),pp(V,mod)
    res=pp(0,mod)
    for (i,j),k in G.terms(): res+=pp(int(k),mod)*U**i*V**j
    return res
   def divp(P):
    vals=P.all_coeffs()
    assert all(int(v)%p==0 for v in vals)
    return S.Poly.from_list([int(v)//p for v in vals],gens=X,modulus=p)
   G1=S.diff(G,A);G2=S.diff(G,B)
   C1=pp(B1,p)*sub(G1,B1,B2,p)
   C2=pp(B2,p)*sub(G2,B1,B2,p)
   assert not (C1.is_zero and C2.is_zero),(p,d1,d2,G)
   D=pp(B1*B2,p)
   def mk_P(t1,t2):
    mod=p*p
    U=pp((1+p*t1)*B1,mod);V=pp((1+p*t2)*B2,mod)
    low=sub(G,U.as_expr(),V.as_expr(),mod); K=divp(low)
    high=sub(G,(U**p).as_expr(),(V**p).as_expr(),mod)
    P=divp(high-low)
    # Frobenius substitution in T at X^p without giant expanded expressions:
    def frob(C):
     return S.Poly.from_dict({(i[0]*p,):int(v) for i,v in C.terms()},gens=X,modulus=p)
    rhs=pp(S.diff(B1,X)*B2,p)*frob(C1)+pp(S.diff(B2,X)*B1,p)*frob(C2)-D*K.diff()
    assert D*P.diff()==rhs,(p,d1,d2,t1,t2,'derivative')
    return P,K
   P0,K0=mk_P(0,0)
   # Select a physical n with unit blocks and force target digits to test actual contacts.
   ns=[n for n in range(p-d1-d2) if n+d1+d2<p]
   n=rng.choice(ns)
   q=lambda u:((pow(int(u),p-1,p*p)-1)//p)%p
   t1=q(B1.subs(X,n));t2=q(B2.subs(X,n))
   Pt,Kt=mk_P(t1,t2)
   nonzeroK+=not Kt.is_zero
   assert Pt==P0-t1*C1-t2*C2,(p,d1,d2,'menu')
   for n in range(p-d1-d2):
    if (q(B1.subs(X,n)),q(B2.subs(X,n)))==(t1,t2):
     assert int(Pt.eval(n))%p==0
     contacts+=1
   checks+=1
print('PASS',checks,'relations/derivatives/menu pairs,',contacts,'actual contact evals,',nonzeroK,'nonzero K lifts')
