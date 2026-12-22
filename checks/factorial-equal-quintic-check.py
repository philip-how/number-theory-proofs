# Exact algebraic checks for equal-degree quintic centers in six factorial cubes.
# All computations over Q or Q(H); no numerical approximations.
import sympy as s
H,t,z,b,c=s.symbols('H t z b c')
p=t**5+b*t**4+c*t**3
# one hidden triple on each side, no other selected repeated root (loss3)
q=sum(s.expand(p*s.prod(3/H-i for i in range(j))/s.factorial(j)*(-1)**j/t**j).coeff(t,k)*t**k for j in range(5) for k in range(1,6))
E1=s.factor(s.diff(q,t).subs(t,1)); E2=s.factor(s.diff(q,t,2).subs(t,1))
det=s.factor(s.det(s.Matrix([[s.diff(E1,b),s.diff(E1,c)],[s.diff(E2,b),s.diff(E2,c)]]))); assert s.factor(det+3*(H-1)**2*(2*H-3)*(4*H-3)/(2*H**4))==0; S=s.solve([E1,E2],[b,c]); B=-(5*H-3)/(2*H); C=(5*H-3)*(4*H-3)/(12*H**2)
assert s.factor(S[b]-B)==0 and s.factor(S[c]-C)==0
pp=p.subs({b:B,c:C}); qq=q.subs(S)
assert s.diff(s.factor(qq+pp.subs(t,1-t)),t)==0
assert s.factor(B**2-4*C)==(5*H-3)*(3-H)/(12*H**2) or s.factor(B**2-4*C-(5*H-3)*(3-H)/(12*H**2))==0
lin=s.factor(s.Poly(s.rem(qq,t*t+B*t+C,t),t).coeff_monomial(t))
assert s.factor(lin+3*(H-3)*(H-1)*(2*H-3)/(8*H**4))==0
print('loss3 identities OK')
# loss5: additional two selected doubles, correction t*pprime
u,v,w,k=s.symbols('u v w k'); q=t**5+u*t**4+v*t**3+w*t**2+k*t
def logs(poly):
 f=s.Poly(poly,t); N=f.degree(); a=[s.Integer(1)]+[f.nth(N-j)/f.LC() for j in range(1,5)]; l=[]
 for j in range(1,5): l.append(s.factor(a[j]-sum((i+1)*l[i]*a[j-1-i] for i in range(j-1))/j))
 return l
P=logs(p);Q=logs(q);Dp=logs(s.diff(p,t));Dq=logs(s.diff(q,t)); eq=[s.factor(H*(Q[j]-P[j])-(Dq[j]-Dp[j])+s.Rational(1,j+1)) for j in range(4)];sol={}
for i,x in enumerate((u,v,w,k)):
 E=s.factor(eq[i].subs(sol)); assert s.Poly(E,x).degree()==1; assert s.factor(s.Poly(E,x).LC()-(H-s.Rational(4-i,5)))==0
 sol[x]=s.factor(s.solve(E,x)[0])
q=q.subs(sol);E1=s.factor(s.diff(q,t).subs(t,1));E2=s.factor(s.diff(q,t,2).subs(t,1));RES=s.factor(s.resultant(s.together(E1).as_numer_denom()[0],s.together(E2).as_numer_denom()[0],c)); fac=s.factor_list(RES)[1]
for f,m in fac:
 if s.degree(f,b)==0:
  coeff=s.Poly(f.subs(H,z+2),z).all_coeffs();assert all(a>0 for a in coeff) or all(a<0 for a in coeff)
 elif s.degree(f,b)==1:
  B=s.solve(f,b)[0];assert s.factor(B-25*(1-H)/(2*(5*H-4)))==0
 elif s.degree(f,b)==2:
  disc=s.Poly(s.discriminant(f,b).subs(H,z+2),z);assert all(a<0 for a in disc.all_coeffs())
 else: raise AssertionError('unexpected degree')
assert s.Poly(E2,b,c).degree(c)<=1
assert s.factor(s.diff(E2,c).subs(b,B)-2*(75*H**2-115*H+36)/((5*H-4)*(5*H-2)))==0; assert all(a>0 for a in s.Poly((75*H**2-115*H+36).subs(H,z+2),z).all_coeffs()); C=s.factor(s.solve(E2.subs(b,B),c)[0]);assert s.factor(C-25*(H-1)*(1500*H**3-3875*H**2+3145*H-768)/(12*(5*H-4)**2*(75*H**2-115*H+36)))==0
pp=p.subs({b:B,c:C});qq=q.subs({b:B,c:C});assert s.diff(s.factor(qq+pp.subs(t,1-t)),t)==0
num,den=s.fraction(s.factor(B*B-4*C));assert all(a<0 for a in s.Poly(num.subs(H,z+2),z).all_coeffs());assert all(a>0 for a in s.Poly(den.subs(H,z+2),z).all_coeffs())
lin=s.factor(s.Poly(s.rem(qq,t*t+B*t+C,t),t).coeff_monomial(t));num,den=s.fraction(lin);assert all(a<0 for a in s.Poly(num.subs(H,z+2),z).all_coeffs());assert all(a>0 for a in s.Poly(den.subs(H,z+2),z).all_coeffs())
print('loss5 identities and strict signs OK')
# loss4: same hidden root normalized to zero, first selected double root 1
x,y,e=s.symbols('x y e');
for hh in range(2,8):
 h=s.Integer(hh); c=-(5+4*b)/3; A=[s.S.One]
 for j in range(1,5): A.append(s.expand(sum((1-y**l)*A[j-l] for l in range(1,j+1))/(h*j)))
 Q=[s.expand(A[j]+(b*A[j-1] if j>=1 else 0)+(c*A[j-2] if j>=2 else 0)) for j in range(5)]
 q=sum(Q[j]*t**(5-j) for j in range(5));E=[s.diff(q,t).subs(t,0),s.diff(q,t,2).subs(t,0),s.diff(q,t).subs(t,y)]
 g=s.factor(s.gcd(s.resultant(E[0],E[1],b),s.resultant(E[0],E[2],b))); assert s.Poly(g,y).monic().as_expr()==s.expand((y-1)**2)
print('loss4 coincident hidden roots, all H=2..7 OK')
# loss4: distinct hidden roots 0,1; x,y are the selected double roots.
for hh in range(2,8):
 h=s.Integer(hh);c=-x*(5*x+4*b)/3; A=[s.S.One]
 for j in range(1,5): A.append(s.Poly(sum((x**l-y**l-3)*A[j-l] for l in range(1,j+1))/(h*j),y,x).as_expr())
 Q=[s.Poly(A[j]+(b*A[j-1] if j>=1 else 0)+(c*A[j-2] if j>=2 else 0),b,y,x).as_expr() for j in range(5)]
 q=sum(Q[j]*t**(5-j) for j in range(5)); E=[s.diff(q,t).subs(t,1),s.diff(q,t,2).subs(t,1),s.diff(q,t).subs(t,y)]
 E=[s.Poly(v,b,y,x,domain=s.QQ).clear_denoms()[1].primitive()[1].as_expr() for v in E]
 R=[s.Poly(s.resultant(E[0],E[j],b),y,x).sqf_part().as_expr() for j in (1,2)]
 for factor in [x,x-1,y,y-1,x-y]:
  for j in range(2):
   quo,rem=s.div(R[j],factor,x,y)
   if not rem:R[j]=quo
 RES=s.resultant(*R,y);assert RES!=0
 roots=s.ground_roots(RES,x); assert set(roots)<=({0,1,4} if hh==3 else {0,1})
 for xx in roots:
  if xx in [0,1]:continue
  P1=s.Poly(R[0].subs(x,xx),y);P2=s.Poly(R[1].subs(x,xx),y);assert not(P1.is_zero and P2.is_zero)
  g=s.gcd(P1,P2);assert set(s.ground_roots(g,y))<={0,1,xx}
 print('loss4 distinct hidden H=',hh,'rational x roots',list(roots))
print('All exact equal-loss quintic hidden checks passed.')
