# Rational coefficients in arbitrary sparse pure Kummer supports

_AI-assisted proof note. Independently checked within the research workflow; not external peer review._

The consecutive-power interpolation bound in [the companion consecutive-power note](pure-kummer-rational-profile-integrality.md) has a dual Vandermonde form that applies to arbitrary wrapped or unwrapped sparse power-basis supports. It does not require the field's natural order to be maximal. No square-owner exclusion follows for a general dense generator.

Let \(n\ge2,\ c\in\mathbb Z\setminus\{0\}\), with \(T^n+c\) irreducible over Q, and \(\theta^n=-c\). Suppose
$$
 \gamma=\sum_{i=1}^r b_i\theta^{m_i}\quad
 (b_i\in\mathbb Q,\quad 0\le m_1<\cdots<m_r<n)
$$
is an algebraic integer. For each rational prime p, fix an extension of v_p to an algebraic closure of Q_p, normalized by v_p(p)=1. Let ζ be a primitive n-th root of unity. Then for each coefficient,
$$
 \boxed{\ v_p(b_i)\ge -
 \left\lfloor\frac{m_i v_p(c)}n+
 \sum_{l\ne i}v_p(1-\zeta^{m_l-m_i})\right\rfloor.\ }\tag{1}
$$
The summands have the explicit tame/wild values from the companion interpolation proof and do not depend on the chosen primitive ζ. In particular if p∤n they all vanish. If \(n=M p^e\) with \(p\nmid M\) and e≥1, the sum vanishes for exponent differences not divisible by M, while every nonzero summand is ≤1/(p−1). Put
$$
 s_i(p)=\#\{l\ne i: m_l\equiv m_i\pmod M\}.
$$
Then the simpler bound at wild primes p|n is
$$
 v_p(b_i)\ge-
 \left\lfloor\frac{m_i v_p(c)}n+\frac{s_i(p)}{p-1}\right\rfloor.\tag{2}
$$
No assumption about absence of wrap of the support is made.

## Proof

Write \(B_i=b_i\theta^{m_i}\) and \(\lambda_i=\zeta^{m_i}\), which are pairwise distinct. For each \(0\le j<r\), irreducibility of the binomial implies that \(\theta\mapsto\theta\zeta^j\) is an embedding of Q(θ) into the chosen algebraic closure. Hence
$$
 Y_j=\sum_i B_i\lambda_i^j
$$
is a conjugate of the integral element γ and has nonnegative p-adic valuation. Let
$$
 L_i(T)=\frac{\prod_{l\ne i}(T-\lambda_l)}
                  {\prod_{l\ne i}(\lambda_i-\lambda_l)}
       =\sum_{j=0}^{r-1}a_{ij}T^j .
$$
Since \(L_i(\lambda_l)=\delta_{il}\), the inverse Vandermonde identity gives
$$
 \sum_{j=0}^{r-1}a_{ij}Y_j
 =\sum_l B_lL_i(\lambda_l)=B_i.
$$
All λ_l are p-adic units, so the coefficients of the numerator of L_i have nonnegative valuation. The denominator valuation is exactly
\(\sum_{l\ne i}v_p(1-\zeta^{m_l-m_i})\).
The ultrametric inequality applied to this identity proves
\(v_p(B_i)\ge-\sum_{l\ne i}v_p(1-\zeta^{m_l-m_i})\).
Subtract \(v_p(\theta^{m_i})=m_i v_p(c)/n\), and take the integer floor because b_i is rational. Zero coefficients have valuation +∞.

For p∤n, nontrivial n-th roots of unity have nontrivial reduction, so their difference from 1 is a p-unit. For p|n write n=M p^e as above. A root \(\zeta^{m_l-m_i}\ne1\) has valuation of its difference from 1 zero unless its order is a power \(p^j,\ 1\le j\le e\), equivalently M divides the exponent difference. In that case the valuation is \(1/\varphi(p^j)\le1/(p-1)\). This is the usual cyclotomic uniformizer calculation (or use \(\Phi_{p^j}(1)=p\) and conjugate equality). This proves (1)–(2).

## Consequences

If c is signed squarefree, \(\gcd(c,n)=1\), and \(r\le P^-(n)-1\), where \(P^-(n)\) is the least prime factor of n, then every rational coefficient b_i is an integer. Indeed at p|c, p∤n and \(m_i/n<1\); at p|n, p∤c and \((r-1)/(p-1)<1\); at every other prime both quantities vanish. This gives arbitrary sparse supports, including those arising by reducing exponents modulo n in a dilation. More generally under the same coprimality and squarefree hypotheses, it suffices that at each p|n a residue class modulo \(n/p^{v_p(n)}\) contain at most p−1 support exponents; then each s_i(p)≤p−2 and (2) proves integrality, even if r itself is much greater than the least prime factor of n.

For general c and n, the denominators in (1) are supported on nc. If p|n but p∤c, a denominator at p requires at least p−1 other support exponents in the same tame residue class, more precisely \(s_i(p)\ge p-1\) by (2). This is a necessary local concentration of the support in the p-power ramification direction, not a sufficient denominator criterion. At p|c but p∤n, one has the simple tame bound \(v_p(b_i)\ge-\lfloor m_i v_p(c)/n\rfloor\).

The lemma concerns coefficient integrality only. Even when integrality follows, an arbitrary sparse support is not necessarily a low-degree polynomial in a single fixed dilation, so the existing polynomial-profile classification cannot be applied without its separate geometric degree/support hypotheses.
