# A 33.473% lower bound, and a limit of the fixed determinant weight

*AI-assisted refinement, December 2026. This is a density statement about base-2 non-Wieferich primes. It neither bounds the isolated Wieferich rank cover nor proves fixed-shift squarefreeness.*

We sharpen the [33.46% asymmetric determinant estimate](non-wieferich-density-asymmetric.md) to a relative lower natural density greater than \(0.33473\). We also show that the **single normalized weighted inequality from that proof**, even used at every scale, cannot by itself force a lower density exceeding \(0.334754\). The latter statement is about the information in a fixed scalar inequality, not a claimed upper bound on the true prime density.

## The coefficient and the lower bound

Use the same parity selection \(\alpha=7/8\), \(m=15/16\), and let \(G_\alpha\) be the low-prime valuation integral of the asymmetric proof. Its normalized weight is
\[
 v(t)=
 \begin{cases}
  11t-1,&1/11\le t\le1/7,\\
  4t,&1/7\le t\le1/5,\\
  1-t,&1/5\le t\le1,\\
  0,&\text{otherwise}.
 \end{cases}
\]
The inequality along even matrix dimensions \(n\), in variables \(Y=12mn\), has the form
\[
 \sum_{p\in\mathcal O} v(p/Y)\log p\ \ge\ (\gamma+o(1))Y,\qquad
 \gamma=\frac{2807/704-(1+\alpha+277/256-\log 2-G_\alpha)}{12m^2}.
 \tag{1}
\]
Here \(\mathcal O\) is the set of odd ordinary (non-Wieferich) primes.

On the integration interval \(1/512\le u\le1\), the integrand \(u\max(d_E(u),d_O(u))\) is Lipschitz with constant \(514\). Each nearest parity index in the affine distance terms is at most \(514\), and taking a minimum or maximum preserves this Lipschitz bound. The omitted tail is between 0 and \(1/(4\cdot512^2)\), using the cap \(u/2\). A midpoint sum of mesh \(1/N\), \(N=2^{24}\), gives
\[
 S_G=\frac{1938250235721760}{48N^2},\qquad
 S_G-\frac{514}{4N}\le G_\alpha
 \le S_G+\frac{514}{4N}+\frac1{4\cdot512^2}.
\]
This yields \(0.17699873340<\gamma<0.17700027625\). The midpoint error follows by integrating \(514|u-\text{midpoint}|\) on each cell.

Apply (1) for the six scales \(s_j=(32/25)6^{-j}\), \(0\le j\le5\), with \(Y=s_j X+O(1)\) chosen from the even dimensions. Let \(V(t)=\sum_jv(t/s_j)\) and \(h=163/250\). Rounding changes the weighted counts by \(o(X)\). As in the [five-scale certificate](non-wieferich-density-tail-certificate.md), bound the excess \(V-h\) above zero on \([0,1]\) and the entire tail on \((1,\infty)\) using all primes and the prime number theorem. The exact constants are
\[
 \sum_j s_j=\frac{9331}{6075},\qquad
 \int_0^1(V-h)_+=\frac{162933529}{7087500000},\qquad
 \int_1^\infty V=\frac{49}{1600}.
\]
It follows that the lower relative natural density is at least
\[
 \frac{1}{h}\left(\gamma\,\frac{9331}{6075}
                -\frac{162933529}{7087500000}-\frac{49}{1600}\right)
 >0.33473983080>0.33473 .
\]

## A ceiling for the fixed weighted inequality

Set \(A=267377/100000\), and define an actual comparison subset of primes \(\mathcal E\) by including all odd primes in the disjoint intervals \([6^j,A6^j]\), integers \(j\ge0\). This is not asserted to be the set of ordinary primes. Its lower relative natural density is \((A-1)/5=0.334754\), by the prime number theorem: the ratio increases during an active interval and decreases through the following gap in the corresponding continuous model; at a band start, the sum of prior band lengths divided by that start tends to \((A-1)/5\). Uniform PNT approximation holds for each fixed number of neighboring bands, and the older bands have a uniformly vanishing relative tail.

Let \(I(t)=\int_0^t v(u)\,du\). After scaling out the geometric bands, the limit model for \(Y^{-1}\sum_{p\in\mathcal E}v(p/Y)\log p\) is
\[
 F(x)=\sum_{j=-4}^2\big(I(A6^j x)-I(6^j x)\big),\qquad x\in[1/6,1],
\]
where \(x=6^k/Y\) for an appropriate integer \(k\). The difference between the prime sum and this model is \(o(1)\), uniformly for these phases: only a bounded number of bands meet \([Y/11,Y]\), and the prime number theorem and partial summation apply uniformly over their endpoints. The sum contains all possible intersecting bands. An exact piecewise quadratic calculation gives
\[
 \min_{1/6\le x\le1}F(x)=\frac{4753933}{26858195}
 =0.177001209500\ldots>\gamma ,
 \qquad x_{\min}=\frac{600000}{767377}.
\]
Thus \(\mathcal E\) satisfies (1), with strict margin at every scale, despite its lower relative density \(0.334754\). Additional arithmetic information or a different matrix inequality could improve the bound; assembling more scales of (1) alone cannot beat this ceiling.

The same observation explains why improving a global density number is not enough for the small-rank part of the Fermat problem. By the [unconditional tame small-\(\Omega\) sieve](fermat-small-omega-prime-order-upper-sieve.md), primes whose odd order has at most a fixed \(K\) prime factors form a relative-density-zero set. One can add all of those primes to \(\mathcal E\), or remove all of them, without changing its counting-density bound or either side of its limiting weighted model: their total possible contribution in a fixed scaled window is \(o(Y)\). Thus (1) alone cannot determine membership on those rank families in either direction. This is a limitation of the global weight, not of a future estimate localized to the actual rank or the wild lift.

## Reproducing the rational calculations

The midpoint calculations use the same integer arithmetic as in the asymmetric certificate, merely increasing the mesh and extending its interval. The integral for \(V\) is obtained by cutting at \(s_j/11,s_j/7,s_j/5,s_j\) in \([0,1]\) and integrating the positive part of the single affine function on each piece. For the comparison model, cut at the corresponding breakpoints of \(I(A6^j x)\) and \(I(6^j x)\), then check endpoints and quadratic vertices. The following compact checker covers the new midpoint and model bounds:

~~~python
from fractions import Fraction as Q
N = 2**24; D = 48*N
def dist(x,u,b):
    j = b+2*max(0,(x-b*u)//(2*u))
    return min(abs(x-j*u),abs(x-(j+2)*u))
f = 0
for i in range(N//512,N):
    u = 24*(2*i+1)
    a = min(u//3,dist(D,u,2),dist(42*N,u,1))
    b = min(u//2,42*N,dist(D,u,1),dist(42*N,u,2))
    f += max(a,b)
assert f == 1938250235721760
S = Q(f,48*N*N)
err = Q(514,4*N)
glo, ghi = S-err, S+err+Q(1,4*512**2)
def gamma(g,log2):
    return (Q(2807,704)-(1+Q(7,8)+Q(277,256)-log2-g))/(12*Q(15,16)**2)
lo = gamma(glo,Q(69314718055,10**11))
hi = gamma(ghi,Q(69314718057,10**11))
# The log bounds follow from 2*sum_{i>=0} 1/((2*i+1)*3^(2*i+1)).
assert (lo*Q(9331,6075)-Q(162933529,7087500000)-Q(49,1600))/Q(163,250)>Q(33473,10**5)
A = Q(267377,100000)
B = [Q(1,11),Q(1,7),Q(1,5),Q(1)]
def I(t):
    if t <= B[0]: return Q(0)
    u = min(t,B[1])
    z = Q(11,2)*(u*u-B[0]**2)-u+B[0]
    if t <= B[1]: return z
    u = min(t,B[2]); z += 2*(u*u-B[1]**2)
    if t <= B[2]: return z
    u = min(t,1)
    return z+u-u*u/2-Q(9,50)
scales = [Q(6)**j for j in range(-4,3)]
def F(x): return sum(I(A*x*s)-I(x*s) for s in scales)
cuts = sorted({Q(1,6),Q(1)} | {
    b/t for b in B for s in scales for t in (s,A*s)
    if Q(1,6)<b/t<1})
vals = [F(x) for x in cuts]
for x,y in zip(cuts,cuts[1:]):
    v0,v1,vm = F(x),F(y),F((x+y)/2)
    aa = 2*(v0+v1-2*vm)
    bb = v1-v0-aa
    if aa>0 and 0<-bb<2*aa:
        vals.append(v0-bb*bb/(4*aa))
assert min(vals)==Q(4753933,26858195)>hi
~~~
