from sympy import primerange
checks=0; zero=[]
for p in primerange(3,74):
 for e in range(1,min(12,p-2)+1):
  M=p**e; M1=M*p
  K=(e+3)*p
  g=[]
  for n in range(1,K+1):
   if n%p==0:g.append(0);continue
   z=(pow(n,p-1,M1)-1)%M1
   # All terms k>e vanish after dividing by p at this range.
   l=0
   for k in range(1,e+1):
    l+=(1 if k%2 else -1)*(pow(z,k,M1)//p)*pow(k,-1,M)
   g.append(l*pow(p-1,-1,M)%M)
  a=[]
  while g:
   a.append(g[0]);g=[(g[j+1]-g[j])%M for j in range(len(g)-1)]
  d=max(j for j,v in enumerate(a) if v)
  H=sum(pow(j,-1,p) for j in range(1,e+1))%p
  if H:
   assert d==(e+1)*p-e-1,(p,e,d,'exact')
  else:
   assert d==e*p-e,(p,e,d,'drop')
   zero.append((p,e,d,e*p-1-d))
  checks+=1
print('PASS',checks,'prime-depth checks; harmonic-zero cases:',zero)