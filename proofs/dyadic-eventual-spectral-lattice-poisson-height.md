# Lattice compound-Poisson smoothing and beta-adaptive zero suppression: height 0.56

This independently strengthens the previous positive compound-Poisson smoothing from height .62 to **.56**. Unlike the previous result, high-zero suppression is coupled directly to the zero's real part rather than bounded by a uniform negative field-index exponent. This uses the same arithmetic input from Ogarko's determinant profile (arXiv:2612.36233v2, Prop. 7.1) and finite Kummer compatibility; no additional zero-free theorem or GRH is assumed. It is a necessary consequence of a hypothetical fixed shift that is squarefree eventually, not a solution to the distinct fixed-shift squarefree-infinitude question.

For each odd prime \(\ell\) let
\[
K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell}),\quad
F_\ell=\mathbb Q(\zeta_\ell),\quad
L_\ell=\zeta_{\mathbb Q(2^{1/\ell})}/\zeta_{\mathbb Q}.
\]
As shown in the preceding companion, \(L_\ell\) is the entire nonabelian monomial Artin factor and \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\). Define
\[
E=\{\ell\text{ odd prime}:\ L_\ell(\beta+i\gamma)=0
\text{ at a nontrivial zero with }\beta>.501,\ |\gamma|\le.56\}.
\]

**Theorem.** If a positive integer \(c\) has \(2^n+c\) squarefree for all sufficiently large \(n\), then \(\sum_{\ell\in E}1/\ell=\infty\). Conversely convergence of that sum implies for every fixed odd \(c>1\) more than \(0.001X/\log X\) distinct ordinary recurrent square-divisor primes in \((X,11X)\), for all sufficiently large \(X\). The elementary \(c=1\) and even cases are excluded as before (positive powers of two or a known active ordinary prime suffice for \(c=1\)).

Moreover if such a shift exists, either the prime indices having a nonabelian zero \(\beta>.5011,|\gamma|\le.56\) have divergent reciprocal sum, or a positive lower logarithmic proportion of prime indices (at least \(10^{-5}/\log2\)) have at least \(\ell^{.9998}\) nonabelian zeros, counted with multiplicity, in
\[
.501<\beta\le.5011,\quad |\gamma|\le.56.
\]

## 1. Arithmetic input

Use the already established local finite-Kummer/Ogarko bound with \(\theta=.501,\ \alpha=.4989\). For every fixed odd \(c>1\) and sufficiently large fixed cutoff \(Z\), there are more than \(0.003X/\log X\) ordinary primes \(p\in(X,11X)\), compatible with all index tests at primes up to \(Z\), with every prime factor of the residual index \(r(p)=(p-1)/\mathrm{ord}_p(2)\) below \(p^\alpha\). Deleting the primes splitting completely in any \(K_\ell\), \(Z<\ell<(11X)^\alpha\), leaves genuinely active ordinary primes; each supplies recurrent exact square divisibility for \(2^n+c\).

## 2. Positive smoothing with lattice jumps and Gaussian convolution

Use the exact rational parameters
\[
a=.396,\quad b=.3204,\quad d=.0505,\quad u=3.3,\quad v=5.5,
\qquad
K(z)=az^2+b(\cosh(uz)-1)+d(\cosh(vz)-1).
\]
Write \(h=\log\ell\). Let \(G_\ell\) be centered normal of variance \(2(ah+1)\). Independently take \(P_+,P_-,Q_+,Q_-\) Poisson of means \(bh/2,bh/2,dh/2,dh/2\), and let
\[
Y_\ell=G_\ell+u(P_+-P_-)+v(Q_+-Q_-).
\]
Its smooth positive density \(f_\ell\) gives the positive Mellin majorant
\[
\phi_\ell(t)=C\sqrt h\,t^{-\theta}f_\ell(\log t),\qquad
\widehat\phi_\ell(s)=C\sqrt h\,e^{(s-\theta)^2}\ell^{K(s-\theta)} .
\]
Here \(C\) is sufficiently large and fixed. Indeed the centered lattice jump sum has variance \(h(bu^2+dv^2)=O(h)\), so Chebyshev puts it in \([-C_1\sqrt h,C_1\sqrt h]\) with probability at least \(1/2\). Conditional on that event, the normal density at any \(y\in[0,\log11]\) is \(\gg h^{-1/2}\). Thus \(\phi_\ell\ge1\) on \([1,11]\). The transform identity follows by multiplying the moment generating functions of the independent Gaussian and Poisson variables and holds for complex \(s\). In a fixed vertical strip, \(\Re K(x+it)\le K(x)\) and the fixed Gaussian factor gives \(e^{-t^2}\) decay.

The real-axis bounds, with \(\xi=.0001\), are
\[
K(\theta)<.994838,\quad K(1-\theta)<.984416,\quad
K(\theta+\xi)<.995361,\quad K(.5-\theta)<.000002905,
\quad K(.0001)<3\cdot10^{-8}.
\]
They follow by the same Taylor certificate below (real \(\cosh\) arguments below 3). In particular
\[
\frac{\alpha K(\theta)}{\theta}<1,\quad
\alpha(1+K(\theta))<1,\quad
-\xi+\alpha(1+K(\theta+\xi))<1,\quad
.5+\alpha K(\theta)<1,\quad .5+\alpha K(.5-\theta)<1 .
\]
The real function \(K(x)\) is even and convex with \(K(0)=0\). Hence for \(0\le\beta\le\theta\), \(\ell\le(11X)^\alpha\), uniformly for sufficiently large \(X\),
\[
X^\beta\ell^{\Re K(\beta-\theta+i\gamma)}\le X^\theta.
\]
Indeed \(K(\theta-\beta)\le(\theta-\beta)K(\theta)/\theta\), and \(\alpha K(\theta)\log(11X)/(\theta\log X)<1\).

## 3. Beta-adaptive high-zero suppression

For \(\theta\le\beta\le1\) write \(x=\beta-\theta\in[0,.499]\). Define
\[
D(x,t)=\theta+x+\alpha\bigl(1+a(x^2-t^2)
+b(\cosh(ux)\cos(ut)-1)+d(\cosh(vx)\cos(vt)-1)\bigr).
\]
We claim the exact uniform bound
\[
D(x,t)<.995\qquad(0\le x\le .499,\ |t|\ge .56). \tag{1}
\]
For \(|t|\ge2.5\) this is immediate from \(\cos\le1\), monotonicity of \(K(x)\), and
\[
D(x,t)\le1+\alpha(1+K(.499)-a(2.5)^2)<.756.
\]
For the remaining rectangle, use a rational interval certificate as follows, with grid spacing \(1/1000\) in both coordinates. For a cell \(x\in[i/1000,(i+1)/1000]\), \(t\in[j/1000,(j+1)/1000]\), write \(x_0=i/1000,\ x_1=(i+1)/1000,\ t_0=j/1000\), and set \(C_j=\cos(ut_0)+u/1000,\ D_j=\cos(vt_0)+v/1000\). The Lipschitz bound for cosine makes these upper bounds throughout the cell. An upper bound for \(\cosh(ux)\cos(ut)\) is \(C_j\cosh(ux_1)\) if \(C_j\ge0\), and \(C_j\cosh(ux_0)\) otherwise. Use the analogous expression for \(v\), and bound \(x^2-t^2\le x_1^2-t_0^2\). All cosine and cosh evaluations are enclosed in exact rational intervals by their Taylor polynomials through degree 80, with absolute error less than \(10^{-12}\): arguments satisfy \(|ut|,|vt|\le14\) for cosine and \(|ux|,|vx|\le3\) for cosh, and the respective Taylor remainder bounds \(14^{82}/82!\), \(21\cdot3^{82}/82!\) are each less than \(10^{-12}\). The degree 81 coefficients are zero. The following standalone exact certificate returns maximum scaled upper bound 994603012772, which is strictly less than \(995000000000\). Arithmetic uses BigInt, including all Taylor terms, signs, and upward rounding.

~~~js
const S=10n**12n,N=40;
const fact=[1n];
for(let k=1;k<=2*N+2;k++)fact.push(fact[k-1]*BigInt(k));
const ceildiv=(n,d)=>n>=0n?(n+d-1n)/d:n/d;
const floordiv=(n,d)=>-ceildiv(-n,d);
function series(p,d,cos) {
  const den=d**BigInt(2*N)*fact[2*N];
  let num=0n,term=den;
  const p2=p*p,d2=d*d;
  for(let n=0;n<=N;n++){
    num+=cos&&n%2?-term:term;
    if(n<N)term=term*p2/(d2*BigInt(2*n+1)*BigInt(2*n+2));
  }
  return [floordiv(num*S,den)-1n,ceildiv(num*S,den)+1n];
}
if(!(14n**82n*S<fact[82]&&21n*3n**82n*S<fact[82]))
  throw Error("Taylor remainder");
const C=[],D=[],H=[],I=[];
for(let i=0;i<=499;i++){
  H.push(series(33n*BigInt(i),10000n,false));
  I.push(series(55n*BigInt(i),10000n,false));
}
for(let j=560;j<2500;j++){
  C.push(series(33n*BigInt(j),10000n,true)[1]+3300000000n);
  D.push(series(55n*BigInt(j),10000n,true)[1]+5500000000n);
}
let max=-100n*S,arg;
for(let j=560;j<2500;j++){
  const c=C[j-560],d=D[j-560];
  for(let i=0;i<499;i++){
    const x=BigInt(i+1),t=BigInt(j);
    const ch=c>=0n?H[i+1][1]:H[i][0];
    const dh=d>=0n?I[i+1][1]:I[i][0];
    const k=ceildiv(396n*(x*x-t*t)*S,1000n*1000000n)
          +ceildiv(3204n*(c*ch-S*S),10000n*S)
          +ceildiv(505n*(d*dh-S*S),10000n*S);
    const f=501n*S/1000n+x*S/1000n+ceildiv(4989n*(S+k),10000n);
    if(f>max){max=f;arg=[i,j];}
  }
}
if(max>=995000000000n)throw Error("high-zero bound");
console.log(max.toString(),arg); // 994603012772 [463,560]
~~~

Each term recurrence is exact since the common denominator is \(d^{80}80!\), divisible by the denominator \(d^{2n}(2n)!\) of every term. The same series function certifies the real-axis bounds in §2 at their stated rational arguments.

Now (1) implies
\[
\frac{\beta-1}{\alpha}+\Re K(\beta-\theta+i\gamma)<-1-\frac{.005}{\alpha}
\]
for every \(\beta\ge\theta,|\gamma|\ge.56\). Since \(\ell\le(11X)^\alpha\) and \(\beta\le1\),
\[
X^{\beta-1}\le 11^{1-\beta}\ell^{(\beta-1)/\alpha}
\quad\Longrightarrow\quad
X^\beta\ell^{\Re K(\beta-\theta+i\gamma)}
\le 11X\ell^{-1-.005/\alpha}. \tag{2}
\]
This is the essential new mechanism: strong suppression is required only near real part 1 and the smaller real part of other zeros offsets their weaker damping. It does not assume any zero-free region. In particular the field-index tail in (2) is summable, with fixed Gaussian height decay retained.

## 4. Uniform logarithmic-bin bounds for the positive smoothing

For each fixed real \(w\), \(M_\ell(w)=\mathbb E e^{wY_\ell}=e^{w^2}\ell^{K(w)}\). The tilted density \(e^{wy}f_\ell(y)/M_\ell(w)\) is exactly a convolution of a Gaussian of unchanged variance \(2(ah+1)\) and shifted mean \(2(ah+1)w\), with independent Poisson jump variables of respective means \((bh/2)e^{\pm uw}\) and \((dh/2)e^{\pm vw}\). This follows by exponential tilting of the independent variables. The absolute expectation of the entire random lattice shift plus Gaussian mean is \(O_w(1+h)\), by the Poisson first moments.

A normal density of variance \(2s\), \(s\ge1\), and mean \(m\), has sum of its maxima on bins \(k\log2\le y\le(k+1)\log2\), weighted by \(1+|k|\), bounded by \(O(1+|m|+\sqrt s)\). To see this, compare each bin's maximum to the decreasing Gaussian tail as the bin moves away from its center; summing the unweighted and distance-weighted maxima gives \(O(1)\) and \(O(\sqrt s)\). Conditional on lattice jumps this applies to the tilted distribution; averaging the maxima bounds the maxima of the mixture. Consequently for \(r=1,1/2\), using \(w=r-\theta\),
\[
\sum_{k\in\mathbb Z}(1+|k|)\,2^{rk}\max_{2^k\le t\le2^{k+1}}\phi_\ell(t)
\ll (1+h)^{3/2}\ell^{K(r-\theta)}.
\]
The global peak bound is likewise \(\ll\sqrt h\,\ell^{K(\theta)}\), since the tilted normal density has bounded supremum and so does its mixture. Constants depend on the fixed parameters only.

## 5. Explicit formula and cyclotomic subtraction

As in the fixed-height companion, for any number field \(A\) write \(S_{A,\ell}(X)\) for the prime-ideal-power logarithmic sum with weight \(\phi_\ell(q/X)\), where \(q\) is the norm of a prime-ideal power. Mellin inversion and the zeta log derivative on \(\Re s=2\), shifted to \(\Re s=-\xi\), give the explicit formula. Uniform control follows from the functional equation and absolute convergence at \(1+\xi\), yielding \(O_\xi(\log|\Delta|+[A:\mathbb Q]\log(2+|t|))\) on the left vertical line; the unit-height zero count gives absolute convergence and the horizontal contour justification. The zero at zero has multiplicity \(O([A:\mathbb Q])\).

Subtract the two explicit formulae for \(K_\ell,F_\ell\). Their pole main terms cancel, their zero sums differ by the exact \(\ell-1\) multiplicity of the nonabelian factor, and after normalization by \(\ell(\ell-1)\) the error is
\[
O((1+h)^{3/2}(\ell^{K(\theta)}+X^{-\xi}\ell^{K(\theta+\xi)})).
\]
The root discriminant bound used is \(O(\log\ell)\) in logarithmic form, directly from the Kummer discriminant. Here and in the zero estimates the standard Dedekind unit-height zero count also bounds \(L_\ell\) zero multiplicity multiplied by \(\ell-1\), from the exact factorization. Summing those errors even over all integer indices up to \((11X)^\alpha\) gives \(o(X)\) by §2's strict exponents.

For \(\ell\notin E\), all low-height zeros have \(\beta\le\theta\). Indeed all zeros with \(\beta\le\theta\) cost at most \(O(X^\theta(1+h)^{3/2})\) after normalization, by §2 and the fixed Gaussian decay. The other zeros, necessarily at height above .56, cost \(O(X(1+h)^{3/2}\ell^{-1-.005/\alpha})\) by (2). Summed over medium indices \(\ell>Z\), these costs are respectively \(o(X)\) (since \(\theta+\alpha=.9999<1\)) and \(X b_1(Z)\), where \(b_1(Z)\to0\).

The cyclotomic prime-ideal sum is controlled unconditionally. Degree-one rational primes \(p\equiv1\bmod\ell\) below \(\sqrt X\) use Chebyshev and the global peak bound; above \(\sqrt X\) use dyadic bins and Brun--Titchmarsh, noting \(\ell\le(11X)^\alpha\) and \(1/2-\alpha>0\). Before multiplication by the cyclotomic prime multiplicity this gives
\[
O(\sqrt X\sqrt h\,\ell^{K(\theta)}
+X(1+h)^{3/2}\ell^{K(1-\theta)-1}).
\]
Indeed for each dyadic upper endpoint \(Y\ge\sqrt X\), BT is \(O(Y/(\ell\log X))\); the extra logarithm of \(Y\) is absorbed by the factor \(1+|k|\) in §4. Higher rational powers use the elementary bound \(\sum_{p^j\le Y,\ j\ge2}\log p\ll\sqrt Y\log(2Y)\) and the \(r=.5\) bin bound to give \(O(\sqrt X\log(2X)(1+h)^{3/2}\ell^{K(.5-\theta)})\), before the same multiplicity. The ramified prime \(\ell\) is included in the small-prime upper bound. Normalizing by degree \(\ell(\ell-1)\), each expression is divided by \(\ell\). The summed first and third terms are \(o(X)\) by the numerical exponents in §2; the middle term is \(X b_2(Z)\), \(b_2(Z)\to0\), since \(K(1-\theta)<1\).

The positively smoothed normalized prime-ideal count bounds the log-weighted number of completely split primes \(p\in(X,11X)\), since \(\phi_\ell\ge1\) on \([1,11]\). Combining the above bounds over nonexceptional \(\ell>Z\) yields total \(X b(Z)+o(X)\), \(b(Z)\to0\). If \(\sum_{\ell\in E}1/\ell<\infty\), then BT similarly bounds the exceptional-field union by \(<0.0005X/\log X\) for large fixed \(Z\). Choose \(Z\) also to make the nonexceptional union \(<0.0005X/\log X\). Deletion from the >.003 X/log X ordinary survivors in §1 leaves >.001 X/log X actual ordinary active primes. This proves the theorem.

## 6. Near-degree moderate-zero population at height .56

Let \(A\) be the set of prime indices having a zero with \(\beta>.5011,|\gamma|\le.56\), and suppose \(\sum_{\ell\in A}1/\ell\) converges. Discard these fields by BT with arbitrarily small medium-index tail cost. For every other medium-index field let \(U_\ell\) count zeros with \(.501<\beta\le.5011,|\gamma|\le.56\). These are the only zeros not already controlled above. Each such zero contributes at most
\[
O\big(X^{.5011+\alpha\,3\cdot10^{-8}}\sqrt{\log X}/\ell\big)
\]
after normalization, since \(\Re K(\beta-\theta+i\gamma)\le K(.0001)<3\cdot10^{-8}\). Call a field light when \(U_\ell<X^{.49885}\); Mertens bounds their summed moderate contribution by \(o(X)\) since \(.5011+.49885+\alpha\,3\cdot10^{-8}<1\). Therefore all severe and light fields together cover fewer than .001 X/log X of the ordinary-compatible primes.

A hypothetical eventual-good shift forces more than .002 X/log X survivors to split in heavy nonsevere fields. BT implies their reciprocal index sum exceeds \(10^{-5}\), for all sufficiently large \(X\). The standard degree zero count gives \(U_\ell\ll\ell\log\ell\) (factorization multiplicity \(\ell-1\) as above). Thus each heavy field lies in \(X^{.49884}<\ell<(11X)^\alpha\), and \(U_\ell\ge X^{.49885}>\ell^{.9998}\) since \(\alpha\cdot.9998=.49880022\). Using disjoint bands \(X_j=\exp(2^j)\), the accumulated reciprocal mass gives lower logarithmic prime density at least \(10^{-5}/\log2\) of the nearly-degree-population fields.

Neither the reciprocal divergence nor the high-population branch is known here to contradict any valid unconditional zero-density theorem for this varying prime-degree Kummer family. No distinct-zero-location assertion across fields or fixed-shift squarefree-infinitude theorem is made.
