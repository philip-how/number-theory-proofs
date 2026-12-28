"""Independent symbolic certificate for the direct remainder carry argument.

Requires SymPy. These exact polynomial identities supplement the proof;
they do not by themselves establish the asymptotic number-theoretic bound.
"""
import sympy as s
T, X, c, v, E, A, w, d = s.symbols("T X c v E A w d")
f = (c-T)**2*(v+T)-A
g = 9*T**2-(10*c-8*v)*T+E
P = c**2-88*c*v-8*v**2-9*E
R = 81*(c**2*v-A)+E*(8*c-v)
assert s.expand(81*s.rem(f,g,T)-P*T-R)==0
assert s.expand(s.discriminant(g,T).subs(E,(c**2-88*c*v-8*v**2)/9)-96*(c+v)**2)==0
prod = s.Poly(s.expand((c*X**2-w*X+2)**2*(1+w*X+v*X**2)),X)
assert [s.expand(prod.nth(i)-z) for i,z in enumerate([
  4,0,4*(c+v)-3*w**2,w**3+2*c*w-4*w*v,
  c**2-2*c*w**2+(w**2+4*c)*v,c**2*w-2*c*w*v,c**2*v
])] == [0]*7
# Identity after substituting E and d.
num = s.expand(X**2*g.subs(T,w/X)-12*(c+v))
assert s.expand(num.subs(E,((10*c-8*v)*w-3*d)/X) 
                .subs(d,(3*w**2-4*(c+v))/X)) == 0
print("PASS: direct remainder, discriminant, all seven product coefficients, and exact quadratic carry")
