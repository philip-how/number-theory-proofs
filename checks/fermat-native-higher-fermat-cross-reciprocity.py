import sympy as s
for r in s.primerange(5,100):
 M=(2**r+1)//3; fac=s.factorint(M)
 for p,h in fac.items():
  C=M//p**h
  if any(a>1 for q,a in fac.items() if q!=p):continue
  D={q:{pow(pow(2,-2,q),j,q):j for j in range(r)} for q in fac}
  def E(q,u):return D[q][pow(u%q,(q-1)//r,q)]
  T=sum((1-pow(1+2*z,-1,r))*E(p,1-pow(2,-2*z,p)) for z in range(1,r) if (1+2*z)%r)%r
  t=(p-1)//(2*r)
  rhs=(E(p,C)-T+2*t*pow(3,-1,r))%r
  lhs=sum(E(q,p) for q in fac if q!=p)%r
  if lhs!=rhs:print('FAIL',r,p,lhs,rhs);raise SystemExit
  lhs2=sum(E(q,pow(2,q-1,q*q)//q * pow(-6*((q-1)//(2*r)),-1,q)) - E(q,C//q) for q in fac if q!=p)%r
  # pow value =1+qQ exactly as q-th quotient, okay
  higher=(pow(2,p-1,p**(h+1))-1)//p**h
  rhs2=h*(E(p,higher)-E(p,-6*t)-T+2*t*pow(3,-1,r))%r
  if lhs2!=rhs2:print('FAIL2',r,p,lhs2,rhs2);raise SystemExit
 print('PASS',r)
