from fractions import Fraction as F
from math import comb
import sympy as s
x=s.symbols('x')
count=0
for g in range(3,25):
    ts=[F(2*j-g+1,2) for j in range(g)]
    U=s.Poly(s.prod(x+s.Rational(t.numerator,t.denominator) for t in ts),x)
    for e in range(2,g):
        d=g-e+1
        a=comb(g,d)
        A=s.Poly(s.diff(U.as_expr(),x,g-d)/s.factorial(g-d),x)
        B=s.Poly(s.diff(U.as_expr(),x,g-d-1)/s.factorial(g-d-1),x)
        lam=F(comb(g,d+1),a)
        mu=F(comb(g,d+2),a) if d+2<=g else F(0)
        om=F(comb(g,d+3),a) if d+3<=g else F(0)
        # Check coefficients E_j; derivative formula E_j = U^(g-j)/(g-j)!.
        def u(j):return F((g+1)*j*(j-1),24)
        def v(j):return F((g+1)*(5*g+7)*j*(j-1)*(j-2)*(j-3),5760)
        for j,E in [(d,A),(d+1,B)]:
            den=comb(g,j)
            assert E.nth(j)==den
            if j>=2:assert E.nth(j-2)==-den*u(j)
            if j>=4:assert E.nth(j-4)==den*v(j)
        b1=-lam*(u(d+1)-u(d))
        b3=lam*(v(d+1)-v(d)-u(d)*(u(d+1)-u(d)))
        assert b1==-lam*d*F(g+1,12)
        assert b3==lam*d*(d-1)*F((g+1)*(2*d-10*g-14),1440)
        assert lam*lam-mu>0
        if d==3:
            assert a*lam*d*F(g+1,12)/(lam*lam-mu)==5*a
        if d==2:
            nu=(lam*lam-mu)/a
            eta=(2*lam**3-3*lam*mu+om)/a**2
            assert eta>0
            assert lam*F(g+1,6)/eta==F(15*a*a,2*g-1)
            # Test formal residual coefficients by substituting candidate R and expanding in z=1/x.
            # R_actual expression evaluated at p=(A-R)/k. Symbolic Laurent to order z.
            z,k=s.symbols('z k')
            # A = a/z^2 + A0; B=b/z^3+B1/z, except possibly constant alteration.
            srat=lambda q:s.Rational(q.numerator,q.denominator)
            R=srat(lam)*k/z+srat(nu)*k*k
            Ap=A.as_expr().subs(x,1/z)
            Bp=B.as_expr().subs(x,1/z)
            Cp=s.diff(U.as_expr(),x,g-d-2)/s.factorial(g-d-2) if d+2<=g else 0
            Dp=s.diff(U.as_expr(),x,g-d-3)/s.factorial(g-d-3) if d+3<=g else 0
            # Fixed formal reciprocal enough to z^4; direct symbolic expansion for chosen g<=10.
            if g<=10:
                inv=s.series(k/(Ap-R),z,0,6).removeO()
                expr=s.expand(Bp*inv-(Cp.subs(x,1/z) if Cp!=0 else 0)*inv**2+(Dp.subs(x,1/z) if Dp!=0 else 0)*inv**3-R)
                # The coefficient z is asymptotic RHS minus chosen R.
                assert s.simplify(expr.coeff(z,1)-(-srat(lam*F(g+1,6))*k+srat(eta)*k**3))==0
        count+=1
print('PASS',count,'centered derivative and coefficient cases')
