# An explicit global pair-gcd bound and weighted sparse relations for shifted factorials

*AI-assisted partial result, 23 December 2026. No priority claim.* The pair bound is unconditional, including arbitrary separation of the two actual factorial rows. Its valuation-one and power-signature consequences use the exact independently checked rational abc statement below. We give a ratio-dependent explicit coefficient by a two-dimensional Minkowski polygon, not a claim of optimality. No individual prime-square owner is ruled out merely by the common-gcd estimate.

Fix a finite menu \(C\) of distinct nonzero integer shifts. Consider distinct actual labels \((n,c),(m,d)\), \(1\le n\le m\), \(c,d\in C\), with \(n!+c,m!+d\ne0\). Write \(\gamma\) for Euler's constant, \(c_0=1-\gamma\), and for \(0<\alpha\le1\) set
\[
 H(\alpha)=\alpha(c_0-\log\alpha),\qquad J(\alpha)=\alpha c_0,\qquad
 K(\alpha)=\frac{2H(\alpha)}{\sqrt{3H(\alpha)-J(\alpha)}} .
\]
Uniformly over these labels, as the *larger* index \(m\) tends to infinity,
\[
 \boxed{\displaystyle
 \log\gcd(|n!+c|,|m!+d|)
 \le(1+o_C(1))m\sqrt{\log m}\,K(n/m).}
 \tag{1}
\]
In particular \(K(\alpha)\le K_*<1\), where
\[
 u_*=\frac{c_0+3+\sqrt{c_0^2-18c_0+9}}6,\qquad
 K_*=\frac{2e^{(c_0-u_*)/2}u_*}{\sqrt{3u_*-c_0}}
       =0.9423685317\ldots .
 \tag{2}
\]
This extends the earlier implicit \(O_{U,C}(X\sqrt{\log X})\) pair-gcd bound on comparable indices in [the actual prime matching note](factorial-exact-once-matchings.md) and [many-row shared factors](factorial-many-row-shared-factors.md). The [exact fixed balanced-dilation height theorem](factorial-balanced-dilation-exact-heights.md) supplies sharper bounds for its specialized fixed rational scale patterns; (1) is uniform even when the ratio varies down to \(1/m\).

## 1. Exact weighted Legendre error

Put
\[
 S(m)=\sum_{q\le m}\frac{\log q}{q-1},\quad
 \delta_k(q)=\frac{k}{q-1}-v_q(k!)\ge0,\quad
 E_k(m)=\sum_{q\le m}\delta_k(q)\log q=kS(m)-\log(k!).
\]
Here and throughout these sums are over primes; \(k\le m\) so they include the entire factorial. We use
\[
 S(m)=\log m-\gamma+o(1).
 \tag{3}
\]
For a self-contained derivation from the prime number theorem, fix \(0<\epsilon<1\). The part of \(E_m(m)\) over \(q\le\epsilon m\) is \(O(\epsilon m)+o_\epsilon(m)\), using the digit-sum form of Legendre's formula \(\delta_m(q)\le1+\log m/\log q\), and the prime counts and log weights. For \(q>\epsilon m\), at large \(m\), \(v_q(m!)=\lfloor m/q\rfloor\) and \(\delta_m(q)=\{m/q\}+O_\epsilon(1/m)\). On the scaled interval \([\epsilon,1]\) there are only finitely many discontinuities in \(\{1/x\}\). The prime number theorem for fixed scaled intervals therefore gives
\[
 \frac{E_m(m)}m\longrightarrow\int_0^1\{1/x\}\,dx
 =\lim_{L\to\infty}\sum_{j=1}^L
       \left(\log\frac{j+1}{j}-\frac1{j+1}\right)
 =1-\gamma .
\]
In the limit we sent \(\epsilon\downarrow0\); boundedness of the integrand handles its singular endpoint. The exact identity \(E_m=mS-\log m!\) and Stirling prove (3).

Now, uniformly for all \(1\le k\le m\),
\[
 E_k(m)=m H(k/m)+k\,o(1)+O(\log(k+1))
       =(1+o(1))m H(k/m).
 \tag{4}
\]
Indeed the first equality is (3) and Stirling; for \(k\le\sqrt m\) the factor \(c_0+\log(m/k)\) is at least \((\log m)/2\), and for \(k>\sqrt m\) the relative Stirling error tends uniformly to zero. Also
\[
 m H(k/m)=k(c_0+\log(m/k))\ge
              \min(c_0 m,c_0+\log m)\longrightarrow\infty
 \tag{5}
\]
by concavity of the expression in \(k\) on \([1,m]\). The exact formula (4), rather than an absolute bound on two separate digit errors, is how the coefficient in (1) arises.

## 2. A convex-body height bound

Write \(v=\log m\), \(\alpha=n/m\), \(H=H(\alpha)\), \(J=J(\alpha)\). Thus \(0<J\le H\le e^{-\gamma}\). Consider the determinant-one lattice
\[
 \mathcal L=\left\{(x,y)=
    \left(\frac{a}{\sqrt v},(a\alpha-b)\sqrt v\right):
                         a,b\in\mathbb Z\right\}.
\]
For \(K=2H/\sqrt{3H-J}\) and \(K'=(1+\epsilon_m)K\), where \(\epsilon_m>0\) tends to zero, use the centrally symmetric polygon given on the half-plane \(x\ge0\) by
\[
 0\le x\le K'/H,\qquad -K'+Hx\le y\le K'-Jx ,
 \tag{6}
\]
and reflected through the origin for \(x<0\). It is convex: the slopes of its upper boundary are \(H\) and \(-J\) on the left and right, respectively, and the lower boundary slopes are \(-J\) and \(H\). Its area is
\[
 2\int_0^{K'/H}\bigl(2K'-(H+J)x\bigr)\,dx
   =\frac{(K')^2(3H-J)}{H^2}=4(1+\epsilon_m)^2>4 .
\]
Minkowski's convex body theorem supplies a nonzero point of \(\mathcal L\) in this body.

Since \(K'\asymp\sqrt H\) uniformly, the point has \(|x|\ll1/\sqrt H\) and \(|y|\ll\sqrt H\). If \(a=0\), then \(|y|=|b|\sqrt v\) would force \(b=0\) for sufficiently large \(m\), a contradiction. Reflect if necessary so \(a>0\). The bound \(|a\alpha-b|\ll\sqrt{H/v}<1\) implies \(0\le b\le a\), since \(a\alpha\in(0,a]\). In particular \(a,b=O(\sqrt{v/H})\).

Reduce the positive rational number
\[
 \frac{A}{B}=\frac{(n!)^a}{(m!)^b},\qquad \gcd(A,B)=1,
\]
and put \(\ell=an-bm\). Its prime valuations satisfy the exact identity
\[
 V_q=v_q(A/B)=\frac{\ell}{q-1}-a\delta_n(q)+b\delta_m(q).
\]
If \(y\ge0\), so \(\ell\ge0\), the respective sums of positive and negative parts give
\[
 \log A\le\ell S(m)+bE_m(m),\qquad \log B\le aE_n(m).
\]
If \(y\le0\), then
\[
 \log A\le bE_m(m),\qquad \log B\le|\ell|S(m)+aE_n(m).
\]
Divide by \(m\sqrt v\). We have \(S(m)/v=1+O(1/v)\), \(E_n(m)/(mH)=1+o(1)\), \(E_m(m)/m=c_0+o(1)\), and \(b/\sqrt v=\alpha x-y/v\). These produce, for \(y\ge0\),
\[
 \frac{\log A}{m\sqrt v}\le y+Jx+o(\sqrt H),
 \qquad
 \frac{\log B}{m\sqrt v}\le Hx+o(\sqrt H).
\]
For \(y\le0\), the respective bounds are \(Jx+o(\sqrt H)\) and \(-y+Hx+o(\sqrt H)\). The last dominates \(Jx\). The errors here are uniform over \(\alpha\in[1/m,1]\): \(x=O(1/\sqrt H)\), \(|y|=O(\sqrt H)\), and \(\alpha\le H/c_0\) imply \(b/\sqrt v=O(\sqrt H)\). Each asserted bound is at most \(K'+o(\sqrt H)\) by (6). Thus
\[
 \max(\log A,\log B)\le(1+o(1))m\sqrt v\,K(\alpha).
 \tag{7}
\]
This proof constructs an actual nonzero integer relation vector; there is no assumption about the Diophantine type of \(n/m\). It also makes no claim that the chosen relation is optimal.

## 3. The actual common-divisor marker, including far-separated indices

For all sufficiently large \(m\), the entire prime-power part through \(m\) in \(m!+d\) is bounded by \(|d|\): for primes not dividing \(d\) the valuation is zero, and for the finitely many dividing \(d\) it is eventually exactly the valuation of \(d\). Let \(G\) be the exterior part of the common gcd in (1). The two factorials and the fixed shifts are units modulo \(G\). Hence the actual divisibilities give the marker
\[
 G\mid (-d)^b A-(-c)^a B.
 \tag{8}
\]
This must be a nonzero integer.

If \(n\) remains in a fixed initial range, the nonzero value \(n!+c\) already bounds the gcd by a constant. Choose this initial range large enough that beyond it \(n!>|c|\) uniformly. Its constant cost is negligible compared with the scale in (1), which tends uniformly to infinity by (5) and \(K(\alpha)\asymp\sqrt H\). If \(n=m\), distinct shifts give a fixed nonzero difference. If \(0<m-n\le m^{3/4}\), use the nonzero transfer marker \(c(m!/n!)-d\), which is nonzero for sufficiently large \(m\) because \(m!/n!\ge m\) and \(c,d\) are fixed. It has logarithmic height \(O_C(m^{3/4}\log m)\), which is \(o(m\sqrt{\log m}K(\alpha))\) since \(\alpha\to1\).

We may therefore assume that \(n!>|c|\) and \(m-n>m^{3/4}\). If \(b=0\), then \(A=(n!)^a,\ B=1\), and the marker is nonzero by \(a>0,\ n!>|c|\). If \(b>0\), apply Baker–Harman–Pintz, [The Difference Between Consecutive Primes, II, Theorem 1](https://doi.org/10.1112/plms/83.3.532) ([paper text](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf)): a prime \(q\) lies in \([m-m^{0.525},m]\subset(n,m]\) for all sufficiently large \(m\). This \(q\) avoids the fixed shifts. Therefore \(v_q(A/B)=-b v_q(m!)\ne0\), whereas \((-c)^a/(-d)^b\) has valuation zero at \(q\). The two rationals are distinct, proving that (8) is nonzero.

By (7) the logarithmic height of (8) is at most
\[
 (1+o(1))m\sqrt v\,K(\alpha)+O_C(1+\sqrt{v/H}).
\]
The last term is negligible relative to \(m\sqrt{vH}\) by (5). Restoring the bounded internal part of the gcd proves (1). In particular this is a bound on the whole common gcd, not just on each constituent prime.

For the maximum coefficient, substitute \(u=c_0-\log\alpha\ge c_0\) to obtain
\[
 K(\alpha)^2=\frac{4e^{c_0-u}u^2}{3u-c_0}.
\]
Its logarithmic derivative in \(u\) is \(-1+2/u-3/(3u-c_0)\). It is positive at \(u=c_0\) because \(c_0<1/2\), and tends to \(-1\) at infinity. The numerator of this derivative is \(-3u^2+(c_0+3)u-2c_0\), after multiplication by the positive \(u(3u-c_0)\). The unique root above \(c_0\) is \(u_*\) in (2), giving the global maximum. For example \(u_*=0.77920556015\ldots\), attained at \(\alpha=e^{c_0-u_*}=0.70017762575\ldots\). The coarse rigorous intervals \(0.42<c_0<0.43\), \(0.77<u_*<0.79\) imply \(K_*^2<4(0.712)(0.79)^2/1.88<1\), confirming the strict coefficient improvement independently of the displayed numerical precision.

## 4. Weighted private valuation-one mass from checked abc

Here we add the exact independently checked rational abc theorem of Alpöge–Anonymous–Claude, [formal statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), [Andrew Sutherland's verification, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). We use its effective consequence in [factorial radical-deficit equation (5)](factorial-radical-deficit-checked-abc.md): the logarithmic mass of exterior primes with valuation at least two, counted with their full valuations, is at most \((24\log2+o(1))n\log n/\log\log n\). Accordingly the exterior valuation-one prime mass of \(n!+c\) is at least
\[
 \log n!-(24\log2+o(1))\frac{n\log n}{\log\log n}.
 \tag{9}
\]
The fixed shift menu makes the error uniform, and the corresponding positive-shift radical implication is [formalized from the exact external theorem hypothesis](../formal/FactorialRadicalDeficit/FactorialRadicalDeficit.lean).

Consider any finite selection of distinct labels with largest index \(m\to\infty\), and choose one label \((m,d)\) at this index. For every other label, define
\[
 W_i=\min\left(\log|n_i!+c_i|,\ 
                 m\sqrt{\log m}\,K(n_i/m)\right).
\]
For another label at the same largest index one can use the stronger \(W_i=\log|c_i-d|\) if desired (the actual gcd divides this nonzero difference). By (1) and the trivial gcd bound, the shared valuation-one prime mass of the chosen largest row with this other label is at most \((1+o(1))W_i\), uniformly. The estimate holds even for nonzero \(\pm1\) initial values, for which the first weight is zero. Therefore the largest label has a set of exterior valuation-one primes, each absent from every other selected label, with total logarithmic mass at least
\[
 \boxed{\displaystyle
 \log m!
 -(24\log2+o(1))\,\frac{m\log m}{\log\log m}
 -(1+o(1))\sum_{i\ne *} W_i .}
 \tag{10}
\]
The uniform relative error permits the number of selected labels to vary arbitrarily. The result for this arbitrary selection guarantees private mass for the chosen **largest** row, not necessarily all smaller rows. For comparable sparse rows, the earlier many-row theorem already guarantees private mass for every row under its stated conditions.

In particular, if the selection has \(s\le\eta\sqrt{\log m}\) labels for any fixed \(\eta<1/K_*=1.061155977\ldots\), then the displayed private mass is at least
\[
 (1-\eta K_*-o(1))m\log m .
\]
The prime number theorem also supplies one such private valuation-one prime of size at least \((1-\eta K_*-o(1))m\log m\): all primes below a smaller fixed proportion have less total logarithmic mass. More generally (10) gives positive private mass whenever the sum of the actual pair-cost weights is at most \((1-\delta)\log m!\) for fixed \(\delta>0\). Very small older rows pay their own logarithmic value rather than the worst-case pair cost.

## 5. Dual relation-size constraint and full pairwise parity separation

Use the signed normalized rational labels
\[
 A_{n,c}=1+n!/c=(n!+c)/c .
\]
They are nonzero by assumption; for \(n\) sufficiently large they are signed integers and satisfy \(A_{n,c}\equiv1\bmod8\) and \(1\bmod q\) at every odd prime \(q\le n\) other than the fixed possible normalization primes, which also satisfy the local congruence eventually. For the present exterior-private argument only \(p>m\) is relevant, so the fixed rational denominators cannot affect it. Let \(r\ge2\) be any integer, and suppose
\[
 \prod_i A_{n_i,c_i}^{u_i}\in(\mathbb Q^\times)^r
\]
for integer exponents \(u_i\), not all zero modulo \(r\). Combine duplicates of the exact same label and discard exponents zero modulo \(r\). Let \(m\) be the largest remaining index. If the right hand side of (10) were positive for this support, a private valuation-one prime of the chosen largest label would give valuation exactly the exponent of that chosen label, which is nonzero modulo \(r\), in the product, contrary to being an \(r\)-th power. Consequently every such nontrivial relation with \(m\to\infty\) must obey
\[
 \sum_{i\ne *}W_i\ge(1-o(1))\log m!,
 \qquad
 \#\{i:u_i\not\equiv0\bmod r\}\ge
           (K_*^{-1}-o(1))\sqrt{\log m}.
 \tag{11}
\]
The same private-prime argument excludes integer multiplicative relations with sufficiently sparse support, with support defined by nonzero integer exponents in that case. For \(r=2\), (11) is a minimum relation-size bound on the binary squareclass span, i.e. a dual support constraint; it complements the [GRH squareclass-code support theorem](factorial-grh-weighted-squareclass-code.md) governing the primes of a nonzero class. Removing any actual square factors from the normalized labels leaves (11) unchanged. The result does not require the labels to be in a common dyad; large separations are permitted.

There is also a direct all-height pairwise parity gap. For any nonzero rational number let \(\operatorname{sf}_{\pm}\) mean its signed squarefree integer representative modulo rational squares. Write \(D_{n,c}=\operatorname{sf}_{\pm}(A_{n,c})\). The same abc consequence as (9) implies
\[
 \log n!-o(n\log n)\le\log|D_{n,c}|
                   \le\log n!+O_C(1),
\]
for large \(n\). For bounded \(n\) its fixed contribution is negligible as the larger index increases. A common prime of \(|D_{n,c}|\) and \(|D_{m,d}|\) other than primes dividing the fixed shifts must divide both unnormalized factorial translates. Thus by (1)
\[
 \log\gcd(|D_{n,c}|,|D_{m,d}|)
     \le (K_*+o(1))m\sqrt{\log m}+O_C(1)=o(m\log m).
\]
Finally
\[
 |\operatorname{sf}_{\pm}(D_{n,c}D_{m,d})|
 =\frac{|D_{n,c}D_{m,d}|}{\gcd(|D_{n,c}|,|D_{m,d}|)^2}.
\]
Combining these equalities and bounds gives the uniform asymptotic
\[
 \boxed{\displaystyle
 \log|\operatorname{sf}_{\pm}(A_{n,c} A_{m,d})|
       =(1+o_C(1))\bigl(\log n!+\log m!\bigr)}
 \tag{12}
\]
for distinct labels as \(m\to\infty\), with the normalizing fixed primes harmless. This is not only a nontrivial conductor lower bound: the logarithmic relative kernel retains nearly the sum of both factorial log heights. In particular two distinct labels cannot have the same normalized signed squareclass once their larger index is sufficiently large. The prior [uniform full-height kernel-fibre theorem](shifted-factorial-full-height-kernel-fibres.md) gives unconditional polylogarithmic multiplicity; (12) uses the checked abc input and concerns arbitrary separated rows.

The unconditional gcd bound, the effective private-prime constraints, and the relative parity separation all concern true integer factorial translates and actual prime valuations. They leave isolated even-depth square owners in the generic intermediate-height family unresolved. No fixed-shift squarefree infinitude theorem and no resolution of Erdős #1102 follows.


## Appendix. An explicit independent logarithmically spaced sequence

The weighted relation constraint (11) permits a global sparse selection with increasingly dense logarithmic spacing. Define
\[
 I=\int_0^\infty K(e^{-t})\,dt
   =\frac43\sqrt{2c_0}
       +\frac29(3+c_0)e^{c_0/3}\sqrt{6\pi}\,
                     \operatorname{erfc}\!\sqrt{c_0/3}
   =3.4901572\ldots .
\]
Here \(\operatorname{erfc}(x)=(2/\sqrt\pi)\int_x^\infty e^{-z^2}\,dz\). For the evaluation, \(K(e^{-t})=2e^{-t/2}(c_0+t)/\sqrt{2c_0+3t}\). Substituting \(z=\sqrt{2c_0+3t}\) transforms its integral to
\[
 \frac49e^{c_0/3}\int_{\sqrt{2c_0}}^\infty(z^2+c_0)e^{-z^2/6}\,dz;
\]
one integration by parts gives the displayed formula.

Fix \(\lambda>I\) and any increasing sequence of integer indices \(n_j>1\) with
\[
 \log n_{j+1}-\log n_j\ge\frac{\lambda}{\sqrt{\log n_j}}.
 \tag{13}
\]
Choose just one shift per index from the fixed finite menu \(C\). Then a sufficiently late suffix of the normalized labels is multiplicatively independent over the integers and also independent modulo rational \(r\)-th powers for every integer \(r\ge2\). This sufficiency statement uses the same checked abc input as (10). The suffix threshold is independent of \(r\), since a private exterior prime has valuation exactly one.

Indeed let \(m\) be the largest row in any finite selection of these sufficiently late labels, \(v=\log m\), and set \(t_i=\log(m/n_i)>0\) for the older selected rows. By (13) those \(t_i\) are separated by at least \(b=\lambda/\sqrt v\). For \(f(t)=K(e^{-t})\), the intervals \([t_i,t_i+b]\) are disjoint up to endpoints. The nonnegative function \(f\) is integrable and of finite total variation on \([0,\infty)\) (it has the single maximum calculated in (2), and its tail decays exponentially up to a polynomial factor). Each sample value is at most its interval average plus the variation there. Summing over the disjoint intervals,
\[
 \sum_i f(t_i)\le I/b+O(1).
\]
Thus the sum of the pair costs \(W_i\) in (10) is at most
\[
 m\sqrt v\sum_i f(t_i)\le (I/\lambda+o(1))m\log m.
\]
The coefficient is strictly below one, so (10) supplies a private valuation-one prime for the largest row, uniformly for all finite selections with largest index sufficiently large. Every putative nontrivial relation within such a suffix is contradicted at that prime. No conclusion is made about the omitted initial rows or about choosing multiple shifts per index under the same spacing constant.

For a concrete sequence, take \(n_{j+1}=\lceil n_j\exp(\lambda/\sqrt{\log n_j})\rceil\), starting past the fixed threshold. Its logarithmic gaps equal the right side of (13) plus \(O(1/n_j)\), so the increments of \((\log n_j)^{3/2}\) tend to \(3\lambda/2\). It therefore gives \((2/(3\lambda)+o(1))(\log X)^{3/2}\) independent labels through \(X\), across arbitrarily separated scales. This is an independence corollary, not a squarefree count.
