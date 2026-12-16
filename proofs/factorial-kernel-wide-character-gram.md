# A uniform near-root cutoff for square divisors of many shifted factorials

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Let $L=\log N$, $\ell=\log\log N$, and fix a real $\beta<2$. For $N\le n\le2N$ consider
$$
n!+A=D Y_0^2,\qquad 0<|A|,\quad D>0\ \text{squarefree},\qquad |A|D\le Q=\exp\!\left((2+\beta/\ell)L^2/\ell\right).
$$
The number of triples $(n,A,D)$ satisfying this is at most
$$
N\exp\!\left(-\bigl(1-\beta/2+o(1)\bigr)L/\ell\right).
$$
In particular, for almost every $n$ in the interval, **all** shifts and residual squarefree kernels up to $\exp(L^2/\ell)$ are excluded simultaneously. More generally one may allocate the product bound asymmetrically between the shift and kernel. This is unconditional and controls only cofactors near the root of the entire shifted factorial, not generic intermediate prime squares in Erdős #1102.

## Reduction to discriminants with a long initial run of residues

Let $T$ be the signed squarefree part of $AD$, and put $y=\lfloor N/(10\log Q)\rfloor$. For each $p\le y$, $v_p(n!)>v_p(A)$, with a margin of at least three at $p=2$ for large $N$. Thus $v_p(D)+2v_p(Y_0)=v_p(A)$. Dividing out these valuations gives $\chi_T(p)=1$ at every odd $p\le y$ and $T\equiv1\bmod8$, hence also $\chi_T(2)=1$. If $T\ne1$, this is a primitive quadratic character of conductor $|T|\le Q$ with no prime factors at most $y$.

For each fixed $T$, the [split-prime Gram argument](factorial-squares-polylogarithmic-count.md#arbitrary-fixed-polynomial-width) counts $O((\log N)^3)$ possible triples in the present ranges. Here are the parameter changes: retain a common factorial baseline on each window of length $\delta N/\log(2N)$ and work in $\mathbb Q(\sqrt T)$ with $X_i=D_iY_i$ and $D_iA_i=T m_i^2$. The norm comparison for agreeing/disagreeing signs loses only $O(\log Q)$ in local exponents and the archimedean bound, since $\log |A_i|,\log D_i,\log|T|=O(\log Q)$. This is $o(N)$, below the 2-adic weight $\asymp N$. A normalized label $n!/A_i$ has multiplicity $O(1+\log Q/\log N)$, since factorial ratios grow at least as $N^{j-i}$ and the shift ratio is at most $Q$. There are $O(\log N)$ distinct representatives per window, $O(\log N)$ windows, and the same rational argument for $T=1$. This gives the stated polylogarithmic bound per $T$.

## A second Gram bound, now for characters

Take $H=\lceil Q^{1/2+\ell^{-2}}\rceil$ and $r=\lceil\ell^2\rceil$. Make a vector $(\chi_T(m))_{m\le H}$ for each nontrivial candidate. The product of two distinct characters is induced by a nonprincipal primitive quadratic character of squarefree conductor $q\le Q^2$, with all prime divisors exceeding $y$. The common prime factors of the two conductors impose a further coprimality restriction; write $g$ for their product. Möbius inversion gives a sum of primitive character sums of lengths at most $H/d$, $d\mid g$.

Use [Hasanalizade, Lin, Luna Martínez, Martin and Treviño, Theorem 1.2](https://arxiv.org/pdf/2511.17778), whose explicit cubefree-modulus bound is uniform in this $r$. Every $q>1$ here exceeds $y$ and hence $2^{4r-2}$ and the fixed threshold in that theorem for large $N$. For squarefree $q$ its factor $m_r(q)$ is at most $\tau_{2r}(q)=(2r)^{\omega(q)}$. Since $\omega(q)\ll L/\ell$, the combined Burgess factors other than length and conductor powers have logarithm $O(L\log \ell/\ell^3+\log L)$. The same upper bound absorbs the Möbius divisor factor, by summing $d^{-1+1/r}$ over $d\mid g$ with all its primes exceeding $y$. Relative to $H$, the main Burgess power saving has logarithm
$$
-\left(\frac{1/2+\ell^{-2}}r-\frac{r+1}{2r^2}\right)\log Q
\le -cL^2/\ell^5
$$
for an absolute $c>0$. Thus the maximum off-diagonal Gram entry in absolute value is at most $E=H\exp(-c' L^2/\ell^5)$.

Let $V=\Psi(H,y)$ and take the indicator vector of the $y$-smooth integers up to $H$. Its squared norm is $V$, and every candidate character pairs with it to give $V$. If there are $k$ characters, the Gram bound gives
$$
k V^2\le (H+(k-1)E)V.
$$
The [uniform smooth-number asymptotic of Hildebrand](https://doi.org/10.1016/0022-314X(86)90013-2) gives $V=(1+o(1))H\rho(u)$ with $u=\log H/\log y$. By [de Bruijn's Dickman asymptotic](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf),
$$
\log(H/V)=u(\log u+\log\log u-1+o(1))
=L-\bigl(1-\beta/2+o(1)\bigr)L/\ell.
$$
In particular $E=o(V)$. Rearranging the Gram inequality gives $k\le(1+o(1))H/V$. Multiplying by the polylogarithmic per-class bound and including $T=1$ proves the result.
