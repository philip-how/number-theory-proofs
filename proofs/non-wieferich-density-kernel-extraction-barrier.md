# An essentially tight extraction bound for one non-Wieferich density kernel

*AI-assisted proof note. This is a limitation of a particular weighted-inequality extraction method, not an upper bound on the actual density of non-Wieferich primes, and not a resolution of Erdős #1102.*

The [optimized fourth-digit proof](non-wieferich-density-optimized-fourth-digit.md) with cutoff \(\alpha=17/20\), \(m=37/40\) implies
\[
 \sum_{p\text{ ordinary}}v(p/x)\log p\ \ge\ (g+o(1))x,
\quad
g=\frac{\frac{50}{11}m^2-\frac12(1-\alpha)^2-1-\alpha-\frac{337}{320}+\log2+G_\alpha+2B}{12m^2},
\]
where \(B=13904745823/4659118464000\), and \(v\) vanishes outside \([1/11,1]\) and equals \(11t-1,4t,1-t\) respectively on the subintervals cut by \(1/7,1/5\). The inequality holds as \(x\to\infty\), by scaling the matrix size to the nearest even integer. Here ordinary means base-2 non-Wieferich. We show that applying this single weighted inequality, even at every scale, cannot improve the lower relative natural-density estimate past \(0.335928\) without further information about the prime set. The existing seven-scale extraction, with a sharper integral evaluation, gives \(>0.33592569\).

## Exact integral bounds and lower estimate

The [second-digit definition](non-wieferich-density-asymmetric.md) of \(G_\alpha\) is the integral of the maximum of the following two piecewise affine functions:
\[
 E(u)=\min\{u/3,\min_{j\ge2,\ j\text{ even}}|1-ju|,\min_{j\ge1,\ j\text{ odd}}|\alpha-ju|\},
\]
\[
 O(u)=\min\{u/2,\alpha,\min_{j\ge1,\ j\text{ odd}}|1-ju|,\min_{j\ge2,\ j\text{ even}}|\alpha-ju|\}.
\]
On \([1/2048,1]\) the nearest lattice-index branch can change only at \(a/j\) or \(a/(j+1)\), for \(a=1,\alpha\) and the corresponding parity index \(j\). All relevant indices are at most 2049. On each resulting interval, split at every pairwise intersection of the finitely many affine branches; the max of the two minima is affine on every subinterval. Integrate exactly by the trapezoid formula. Since \(0\le\max(E,O)\le u/2\), the omitted integral is at most \(1/(4\cdot2048^2)\). The exact rational certificate below gives
\[
 0.148526570<G_\alpha<0.148526631.
\]
The standard series \(2\sum_{j\ge0}( (2j+1)3^{2j+1})^{-1}=\log2\) bounds \(\log2\) between \(0.69314718055\) and \(0.69314718056\) using 20 terms and the geometric bound for the tail. Consequently
\[
 g_L=\frac{1326736490309005493}{7474609192050000000}
 <g<
 g_U=\frac{829210334202192641}{4671630745031250000}.
\]
Insert \(g_L\) into the seven-scale rational capacity calculation of the optimized proof: multiply by \(10991740069/4665600000\), subtract \(1977607639365379/55651152384000000\) and \(23897187/511600000\). This yields a lower relative natural density greater than
\[
  \frac{216195176269000093148006068110613747}
  {643580342887013851999680000000000000}
  >0.33592569.
\]

## Scale-invariant obstruction

Let \(a=1/6\), \(\delta=335928/10^6\), \(b=a+(1-a)\delta\), and set
\[
 f(t)=\mathbf1_{\bigcup_{j\in\mathbb Z}[a6^j,b6^j]}(t)\quad(t>0).
\]
It is invariant under dilation by 6. Its cumulative density \(x^{-1}\int_0^x f(t)\,dt\) has infimum exactly \(\delta\), attained at every \(x=6^j\): at \(x=1\) the geometric series of occupied lengths sums to \(\delta\); on \([1,6b]\) the density is increasing since the new occupied interval starts at 1, and on \([6b,6]\) it decreases back to \(\delta\). It therefore suffices to check the weighted integral
\[
 H(s)=\frac1s\int_0^\infty v(t/s) f(t)\,dt
\]
for \(1\le s\le6\). Earlier occupied intervals end by \(b/6<1/11\) and later ones start at \(6\), so only the intervals \([a,b]\) and \([1,6b]\) can contribute. If \(V(y)=\int_0^y v(t)\,dt\), then
\[
 H(s)=V(b/s)-V(a/s)+V(6b/s)-V(1/s).
\]
In \(x=1/s\in[1/6,1]\), this is explicitly piecewise quadratic. Split at all preimages of the four kernel breakpoints and test endpoints plus the stationary points of the convex quadratic pieces. The exact certificate gives
\[
 \min_{s>0} H(s)=\frac{1192739}{6719685}>g_U
\]
at \(1/s=50000/63997\) in the chosen fundamental interval. Hence all the normalized weighted lower bounds hold with slack, while lower cumulative density is \(\delta\).

This obstruction can even be realized by a subset of the primes: select the primes \(p\) for which \(f(p)=1\). For \(x\to\infty\), write \(x=6^j s\), \(1\le s<6\). The prime number theorem approximates the cumulative and weighted normalized sums by the corresponding integrals, uniformly in \(s\) on this compact interval. For the weighted sum there are finitely many relevant occupied intervals, and a piecewise affine kernel; for the cumulative sum first discard an initial interval \([0,\varepsilon x]\) at cost \(O(\varepsilon)\), then use finitely many intervals and let \(\varepsilon\downarrow0\). The relative prime count has the same limiting density profile as the logarithmic prime mass by partial summation (or the same finite-interval PNT argument for ordinary counts). Thus the prime-set weighting and 0/1 nature of membership do not by themselves invalidate this counterprofile. It does **not** assert that this subset is the actual non-Wieferich set.

The lower estimate and obstruction bracket what can be inferred from this particular kernel between \(0.33592569\) and \(0.335928\). A different determinant, a stronger weight, or arithmetic information about the prime set can still improve the actual estimate.

## Exact arithmetic certificate

~~~python
from fractions import Fraction as F
from itertools import combinations
A=F(17,20);lo=F(1,2048);hi=F(1)
# For distance to parity lattice j≥b, minimizing |a-j u|, switches when a/u=j+1
# Zero at a/j; include both turning/switch points, plus min base can switch at intersections below
pairs=[(F(1),2),(A,1),(F(1),1),(A,2)]
pts={lo,hi}
for a,b in pairs:
 for j in range(b,2050,2):
  for k in [j,j+1]:
   x=a/k
   if lo<x<hi:pts.add(x)
def ev(l,u):return l[0]+l[1]*u
def dist(a,b,u):
 j=b+2*max(0,((a/u-b+1)//2)) # nearest lattice
 f=(a,-F(j))
 if ev(f,u)<0:f=(-f[0],-f[1])
 return f
area=F(0);inner=0
for x,y in zip(sorted(pts),sorted(pts)[1:]):
 mid=(x+y)/2
 e=[(F(0),F(1,3)),dist(F(1),2,mid),dist(A,1,mid)]
 o=[(F(0),F(1,2)),(A,F(0)),dist(F(1),1,mid),dist(A,2,mid)]
 cc={x,y}
 for l,m in combinations(e+o,2):
  if l[1]!=m[1]:
   z=(m[0]-l[0])/(l[1]-m[1])
   if x<z<y:cc.add(z)
 for u,v in zip(sorted(cc),sorted(cc)[1:]):
  mid=(u+v)/2
  j=max(min(e,key=lambda l:ev(l,mid)),min(o,key=lambda l:ev(l,mid)),key=lambda l:ev(l,mid))
  area+=(v-u)*(ev(j,u)+ev(j,v))/2
  inner+=1
assert len(pts)==3686 and inner==18424
assert area>F(148526570,10**9)
assert area+lo*lo/4<F(148526631,10**9)
B=F(13904745823,4659118464000)
m=F(37,40)
W=F(50,11)*m*m-F(1,2)*(1-A)**2
I=F(337,320)
lnL=F(69314718055,10**11);lnU=F(69314718056,10**11)
def g(G,ln):return (W-1-A-I+ln+G+2*B)/(12*m*m)
ln_approx=2*sum(F(1,(2*j+1)*3**(2*j+1)) for j in range(20))
assert lnL<ln_approx<ln_approx+F(18,41*8*3**41)<lnU
gl=g(F(148526570,10**9),lnL)
gu=g(F(148526631,10**9),lnU)
assert gl==F(1326736490309005493,7474609192050000000)
assert gu==F(829210334202192641,4671630745031250000)
# seven-scale old coefficient
weighted=F(10991740069,4665600000);excess=F(1977607639365379,55651152384000000);tail=F(23897187,511600000)
density=gl*weighted-excess-tail
assert density==F(216195176269000093148006068110613747,643580342887013851999680000000000000)
assert density>F(33592569,10**8)

from fractions import Fraction as F
A=F(1,6);delta=F(335928,10**6);B=A+delta*(1-A)
def intpoly(k,u0,p0):
    # v(t)=k0+k1 t; integral from u0 plus p0.
    c,l=k
    return [p0-c*u0-l*u0*u0/2,c,l/2]
def polval(p,x):return p[0]+p[1]*x+p[2]*x*x
kn=[F(0),F(1,11),F(1,7),F(1,5),F(1)]
vs=[(F(0),F(0)),(F(-1),F(11)),(F(0),F(4)),(F(1),F(-1))]
P=[];p0=F(0)
for i,v in enumerate(vs):
 p=intpoly(v,kn[i],p0);P.append(p);p0=polval(p,kn[i+1])
P.append([p0,F(0),F(0)])
def Vcoeff(x,t):
 for i in range(4):
  if x*t<kn[i+1]:
   p=P[i];break
 else:p=P[-1]
 return [p[0],p[1]*x,p[2]*x*x]
# x=1/s; x∈[1/6,1]. Only blocks j=0,1 have positive support.
points=sorted({F(1,6),F(1)}|{k/u for k in kn[1:] for u in [B,A,6*B,1] if F(1,6)<k/u<F(1)})
mins=[]
for lo,hi in zip(points,points[1:]):
 mid=(lo+hi)/2
 coeff=[sum(sign*Vcoeff(u,mid)[k] for sign,u in [(1,B),(-1,A),(1,6*B),(-1,F(1))]) for k in range(3)]
 X=[lo,hi]
 if coeff[2]>0:
  x0=-coeff[1]/(2*coeff[2])
  if lo<x0<hi:X.append(x0)
 best=min((polval(coeff,x),x) for x in X)
 mins.append(best)
assert min(mins)==(F(1192739,6719685),F(50000,63997))
assert min(mins)[0]>gu
print('Exact lower extraction and barrier certified.')
~~~
