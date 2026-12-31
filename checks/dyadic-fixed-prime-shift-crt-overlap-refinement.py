import runpy
D=runpy.run_path('checks/dyadic-fixed-prime-shift-phase-conditioned-kummer-sieve.py');globals().update({k:v for k,v in D.items() if not k.startswith('__')})
@lru_cache(None)
def tor(n):return tot(n)
def union_terms(picked):
 # exact CRT polynomial dictionary, aggregate all intersections
 d={(0,1):1}
 for p,b,m in picked:
  new=d.copy()
  for (a,L),coeff in d.items():
   x=merge(a,L,b,m)
   if x is not None:new[x]=new.get(x,0)-coeff
  d={x:k for x,k in new.items() if k}
 return d
for c in [3,5,7,11,13,17,19,23,29,31]:
 E=events(c);S0=set(p for p in primes if 3<=p<=499)
 safe_pick=sorted(E,key=lambda x:tor(x[2]))[:14]
 a=union_terms(safe_pick)
 safe=sum(F(k,1)/tor(L) for (_,L),k in a.items())-sum(F(1,1)/tor(L) for p,b,L in E if (p,b,L) not in safe_pick)-tail
 picked=sorted(E,key=lambda e:mass(c,e[2],sorted(S0|(set(factors(e[2]))-{2}))),reverse=True)[:14]
 S=sorted(S0|{ell for p,b,L in picked for ell in factors(L) if ell!=2})
 d=union_terms(picked);survive=sum(k*mass(c,L,S) for (_,L),k in d.items())
 threshold={3:'2.81',5:'3.19',7:'1.93',11:'3.55',13:'1.79',17:'2.93',19:'3.59',23:'3.18',29:'3.65',31:'1.98'}[c]
 assert safe>0 and survive>0 and safe-F(threshold)*survive>0
 print(c,len(a),len(d),float(safe),float(survive),float(safe/survive),flush=True)
