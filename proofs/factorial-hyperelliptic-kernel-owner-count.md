# Small squarefree kernels of arbitrary fixed polynomial prime neighbors

*AI-assisted proof note. This excludes a thin class of actual isolated factorial square divisors, without a condition on the wild phase.*

Let \(F\in\mathbb Z[T]\) be separable of degree \(d\ge3\), and fix \(c\ne0\). For every fixed \(K,\epsilon>0\), almost all integer rows \(X\le n<2X\) have no actual prime-square owner \(p^2\mid n!+c\) satisfying
\[
n<p\le X^K,\qquad \operatorname{sf}(F(p))\le X^{1/3-\epsilon}.
\]
Here \(\operatorname{sf}\) is the positive squarefree core of a nonzero integer, and discard the finitely many zeros of F. This restriction is on a polynomial in the owner prime itself, independent of the factorial cofactor or Wilson phase. No sharing of the owner is assumed. It extends the much sharper quadratic / cubic statements in the separate neighbor-kernel note to fixed polynomials of arbitrary degree, at polynomial prime scales.

## Uniform kernel bound from the fixed Jacobian

Take the smooth projective model \(C\) of \(y^2=F(x)\), genus \(g\ge1\), its fixed Jacobian \(J/\mathbb Q\), and the hyperelliptic involution \(\iota\). For each signed squarefree integer \(a\ne0\), consider the twist \(C_a:a y^2=F(x)\) and the corresponding \([-1]\)-twist \(J_a\). A candidate integer \(p\le Y\) with \(F(p)=a e^2\ne0\) gives \(P=(p,\sqrt a\, e)\in C(\mathbb Q(\sqrt a))\). The intrinsic fixed morphism
\[
\Phi:C\longrightarrow J,\qquad P\longmapsto [P-\iota(P)]
\]
has finite fibers of size at most \(2^{2g}\): \(\Phi(P)-\Phi(P')=2[P-P']\) because \(P+\iota(P)\sim P'+\iota(P')\), and the Abel–Jacobi embedding after choosing any geometric base point is injective. Put \(Q=\Phi(P)\). For \(|a|\) a nonsquare or \(a<0\), conjugation takes Q to −Q (the same descent statement is vacuous for \(a=1\)); thus Q is the fixed-J realization of an element of \(J_a(\mathbb Q)\).

Choose a fixed symmetric very ample line bundle on J, its projective height, and the associated canonical height. On C, the x-coordinate gives a degree-two map to \(\mathbb P^1\), and the pullback to C of the height on J is bounded above by a fixed multiple of the x-height plus a constant. Indeed a sufficiently large multiple of \(x^*\mathcal O(1)\) minus the fixed pullback line bundle has positive degree and hence height bounded below. By height functoriality and bounded difference between projective and canonical heights,
\[
 \widehat h(Q)\ll_F\log(2Y).
\]
Every non-torsion point of \(J_a(\mathbb Q)\) realized in J has
\[
 \widehat h(Q)\gg_F\log(2|a|).
\]
For large |a|, a nontorsion Q cannot be rational on the fixed model: a rational anti-invariant point would equal −Q. Some ratio of fixed projective coordinates then generates the quadratic field \(\mathbb Q(\sqrt a)\). For a degree-two number \(\theta\) with primitive minimal polynomial, its discriminant is bounded by a constant times the square of the Mahler measure; the latter is \(e^{2h(\theta)}\). Hence \(h(\theta)\ge\frac14\log|\operatorname{disc}(\mathbb Q(\sqrt a))|-O(1)\ge\frac14\log|a|-O(1)\). Coordinate ratios have height at most the projective height, and the canonical height differs by a fixed additive amount. For bounded \(|a|\), the finitely many canonical-height lattices have positive shortest nonzero norm (ignoring rank zero), so adjust the fixed constant. Torsion in all twists is uniformly bounded: the fixed J has finitely many points of degree at most two and canonical height zero by Northcott, as their projective heights are bounded independently of twist.

The rank satisfies
\[
 r_a\ll_F 1+\omega(|a|).
\]
Here is the standard 2-Kummer argument. The \([-1]\)-twist leaves \(J_a[2]=J[2]\) as Galois modules. Take the fixed Galois splitting field \(K_0\) of this module. The image of \(J_a(\mathbb Q)/2J_a(\mathbb Q)\) is unramified outside a fixed prime set and the prime divisors of a: at a good odd prime multiplication by two is finite étale on the abelian scheme, its local rational points extend by properness, and a halving point can be lifted over an unramified extension from a residue-field halving point. The inflation–restriction kernel on passing to \(K_0\) has dimension bounded by the fixed field and the module. Over \(K_0\) the module is constant, so each coordinate is a quadratic Kummer class unramified outside the corresponding prime set. Such classes have even valuations outside that finite set (include all primes above 2) and have dimension at most the S-unit rank plus the fixed 2-rank of the ideal class group: the classes of the outside prime-ideal square roots land in the S-class-group 2-torsion. There are \(O_F(1+\omega(|a|))\) primes above this set, giving the rank bound.

The Euclidean packing bound in the Mordell–Weil lattice, together with uniform torsion and the bounded fiber size, now gives
\[
 \#\{1\le p\le Y:F(p)=a e^2,\ e\in\mathbb Z\}
 \ll_F\left(1+C_F\sqrt{\frac{\log(2Y)}{\log(2|a|)}}\right)^{C_F(1+\omega(|a|))}.
\]
Indeed disjoint balls of half the shortest lattice norm centered at the candidates fit in the ball with the candidate radius plus that half-norm. All valid kernels satisfy \(|a|\ll_F Y^d\); this displayed upper bound is \(Y^{o_F(1)}\) uniformly for that range. To check this quantitatively, put \(L=\log(2Y)\), \(t=\log(2|a|)\le O_F(L)\). Use \(\omega(|a|)\ll t/\log(2+t)\). When \(t\le\sqrt L\), the logarithm of the displayed bound is \(O_F(\sqrt L\log L)\). Otherwise \(\log(2+t)\ge\frac12\log L\), and \(t\log(1+C_F\sqrt{L/t})\ll_F L\), so it is \(O_F(L/\log L)\).

## Deduction for actual factorial owners

The total candidate integer prime menu with \(p\le X^K\) and core \(\le X^{1/3-\epsilon}\) is \(O_F(X^{1/3-\epsilon+o(1)})\). For each fixed prime p, all actual ordinary visits \(p\mid n!+c\) with \(n<p\) in the row interval have count \(O_c(X^{2/3})\): if two successive hits have gap h, the first start is a root modulo p of \(\prod_{j=1}^h(T+j)-1\), a degree h polynomial. At least half gaps are \(\ll X/R\) for R visits; sum the degree root bounds. Exclude \(p\mid c\) for large X. This is the close-gap method of [Luca–Shparlinski, Lemma 4](https://doi.org/10.1112/S0024609305004923). Multiply to get \(o(X)\) ordinary visits and hence \(o(X)\) actual square owners. The same estimate is \(o(X/\log X)\), so it is also density-zero relative to prime physical rows.

## Optional superpolynomial range

The displayed pointwise packing formula shows that for fixed \(K>1\), \(Y\le\exp((\log X)^K)\), and \(|a|\le X^\beta\), one has \(X^{O_F(\beta(K-1))+o(1)}\) candidates per kernel. To see this let \(\ell=\log X\) and split \(t=\log(2|a|)\) at \(\sqrt\ell\): the smaller part costs \(O_F(\sqrt\ell\log\ell)=o(\ell)\). In the larger part the effective upper expression \(t\log(1+C_F\sqrt{\ell^K/t})\) is increasing in t, so bound it at \(\beta\ell+O(1)\), and use \(\log(2+t)\ge\frac12\log\ell\). This gives \(O_F(\beta(K-1)\ell)+o(\ell)\). Thus sufficiently small fixed \(\beta=\beta(F,K)>0\) gives \(o(X^{1/3})\) candidate primes over this entire superpolynomial range and hence density-zero actual owners. This is a sparse-neighbor theorem, not a generic squarefreeness theorem. The stronger \(O_F(A)\) candidate bound for degree three without any p cutoff is separate and uses fixed elliptic-curve twist averages.
