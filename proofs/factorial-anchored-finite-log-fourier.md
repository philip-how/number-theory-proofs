# The anchored factorial digit: a finite-log identity and a Fourier obstruction

For an odd prime \(p\ge5\), put \(q_p(j)=(j^{p-1}-1)/p\bmod p\) when \(p\nmid j\). If \(p\nmid c\), a row \(0\le n<p\) satisfies \(p^2\mid n!+c\) exactly when
\[
 n!\equiv-c\bmod p,\qquad
 Q_p(n):=\sum_{j=1}^n q_p(j)=q_p(-c)\quad\text{in }\mathbb F_p.
\]
The first digit is an ordinary factorial residue; the second condition is the **normalized prefix sum**, not an increment or a free random phase. Below are an explicit algebraic description of the two functions and a reason that purely absolute Fourier estimates cannot settle the high-prime second-digit question.

## 1. Exact finite-log system

Write \(Q_p,A_p,H_p\) also for the degree-\(<p\) interpolants on the representatives \(0,\ldots,p-1\) of the prefix sum above, of \(j q_p(j)\) (zero at \(j=0\)), and of \(\sum_{j=1}^n j^{-1}\), respectively. Let \(W_p=((p-1)!+1)/p\bmod p\) and \(L_p(X)=\sum_{j=1}^{p-1}X^j/j\). Polynomial identities in \(\mathbb F_p[X]\) are
\[
\begin{aligned}
 A_p(X+1)-A_p(X)&=-L_p(-X)+1-(X+1)^{p-1},\\
 A'_p(X)&=H_p(X)+X^{p-1}-W_p,\\
 A_p(X)&=X\big(Q_p(X)-Q_p(X-1)\big).
\end{aligned}
\tag{1}
\]
For the first, use \(j q_p(j)=(j^p-j)/p\) on integer representatives and expand the difference. Since \(\binom pj/p\equiv(-1)^{j-1}/j\), the difference away from the wrap at \(p-1\) is \(-L_p(-X)\). The correction at the wrap is \(+1\), supplied by \(1-(X+1)^{p-1}\). Both sides have degree below \(p\).

Differentiate the first identity. At \(x\ne0,-1\) the derivative of the right side takes the value \(1/(x+1)\), using \(L'_p(Y)=(1-Y^{p-1})/(1-Y)\); its values at \(x=0,-1\) are \(2,-1\). These are exactly the differences of \(H_p(X)+X^{p-1}\). Their difference from \(A'_p\) is consequently constant on the field. The Lagrange interpolant formula at 0 gives \(A'_p(0)=-\sum_{j=1}^{p-1}q_p(j)=-W_p\) (by additivity of the Fermat quotient and Wilson's theorem). This proves the second identity. The third holds at each representative by the prefix recurrence and at zero by the factor \(X\); both sides again have degree below \(p\).

This prefix polynomial has maximal degree: \(q_p(p-j)=q_p(j)+1/j\bmod p\), so \(S=\sum_{j=1}^{p-1}j q_p(j)\) satisfies \(S=-S+1\). Therefore \(\sum_{n=0}^{p-1}Q_p(n)=-S=-1/2\), and the leading coefficient of its interpolation polynomial is \(1/2\) in degree \(p-1\). In particular one cannot treat it as a bounded-degree trace polynomial via a direct application of Weil to the canonical interpolant.

For the first digit, let \(D_k\) be the number of derangements of \(k\) objects. The integer-valued polynomial
\[
                G_p(X)=\sum_{k=0}^{p-1}D_k\binom Xk
\]
satisfies \(G_p(n)=n!\) for \(0\le n<p\), by counting permutations by their nonfixed set. Its reduction \(F_p\) has leading coefficient in degree \(p-1\) equal to \(-\sum_{j=0}^{p-1}j!\) (expand \(D_{p-1}/(p-1)!\) and use Wilson). Thus the per-prime square-hit count is precisely the degree of the gcd in \(\mathbb F_p[X]\) of
\[
             F_p+c,\quad Q_p-q_p(-c),\quad X^p-X ,
\]
or the analogous gcd restricted by an interval's root polynomial. The identity is exact, but it supplies no useful generic bound on that degree.

## 2. An obstruction to controlling just Fourier absolute values

Fix \(c\ne0\) and let \(I_p\) consist of ordinary first-digit rows \(N\le n<2N\), \(n<p\), for that shift. Define
\[
       S_p(t)=\sum_{n\in I_p}e^{2\pi i t(Q_p(n)-q_p(-c))/p}
\]
for \(p>|c|\). Put \(Y=N\log N/\log\log N\). Then
\[
        \sum_{p>Y}\frac1p\sum_{t\ne0}|S_p(t)|
                              \ \ge\ (1-o(1))N .
\tag{2}
\]
This involves only the actual ordinary-factor incidence sets and the actual normalized digits.

Indeed the [factorial prime matching theorem](sublinear-factorial-shift-largest-primes.md) matches all but \(o(N)\) of the rows in this interval to distinct ordinary prime factors \(p>2N\), upon restriction of its matching up to \(2N\). Removing prime labels up to \(Y\) costs \(o(N)\) more by the prime number theorem. For each matched prime still present, choose any occupied atom of \(Q_p(n)-q_p(-c)\). Fourier inversion at that atom and the triangle inequality give
\[
                     \frac1p\sum_{t\ne0}|S_p(t)|\ge1-|I_p|/p.
\]
Sum over the matched primes and use the [deterministic reciprocal incidence bound](factorial-profinite-squarefree-comparators.md#1-a-bound-on-weighted-actual-ordinary-incidences), which is \(O((N/\log N)^{2/3})\). This proves (2).

By contrast, to prove \(o(N)\) square-witness incidences in this high-prime range by Fourier inversion one needs the **signed** aggregate \(\sum_{p>Y}p^{-1}\sum_{t\ne0}S_p(t)=o(N)\); the reciprocal main term is already \(o(N)\). This is a restriction on proof strategies, not a statement that the signed cancellation fails. In particular neither the exact functional system (1) nor absolute Fourier magnitude bounds presently prove squarefreeness of the normalized factorial shifts.

*AI-assisted proof note. See also the [profinite comparison models](factorial-profinite-squarefree-comparators.md), which change the normalized phase rather than estimate it.*


## 3. Sharp degree and support of universal integer-valued polynomial filters

This is a separate obstruction to extracting a directed square contact by polynomial moments of the factorial value itself. It is the classical Cartesian-grid leading-monomial (footprint) bound, applied to base-\(p\) digits with their integer-valued polynomial degree weights; compare [López, Rentería and Villarreal, *Affine Cartesian codes*](https://arxiv.org/abs/1202.0085) and [López, Matthews and Soprunov, *Monomial-Cartesian codes*](https://personal.math.vt.edu/gmatthews/Monomial_Cartesian.pdf). No priority claim is made.

Let \(e\ge1\), let \(D_i\) be nonempty subsets of \(\mathbb F_p\), \(0\le i<e\), and put \(m_i=|D_i|\). Consider integers \(z\) whose \(e\) low base-\(p\) digits \(z_i\) belong to \(D_i\). For a rational polynomial \(P\) integer-valued on \(\mathbb Z\), of degree at most \(d<p^e\), count the digit tuples on this grid where \(P(z)\not\equiv0\pmod p\). Among such polynomials taking value \(1\bmod p\) at any one specified target tuple, the exact minimum support is
\[
 \boxed{\ \min_{\substack{0\le j_i<m_i\\ \sum_i p^i j_i\le d}}
                      \prod_i(m_i-j_i)\ }. \tag{3}
\]
This gives a sharp degree/support tradeoff, not just an obstruction for the exact singleton.

For the proof, the Newton expansion is \(P(z)=\sum_{j\le d}b_j\binom zj\), \(b_j\in\mathbb Z\). By Lucas's congruence, reduction modulo \(p\) equals the digit polynomial \(\sum_{j\le d}b_j\prod_i\binom{z_i}{j_i}\), where \(j=\sum_i p^i j_i\). These evaluations are well-defined on residue classes for negative integers too: Vandermonde's identity gives \(\binom{z+p^e}{j}\equiv\binom zj\bmod p\) for \(0\le j<p^e\). Reduce each digit variable by \(\prod_{b\in D_i}(Z_i-b)\); this preserves grid values and cannot increase the weighted monomial degree \(\sum_i p^i j_i\). The reduced digit polynomial has each individual degree below \(m_i\).

Its lexicographic leading monomial (most significant digit first) has exponents \(j_i\) satisfying the budget in (3). By induction on the grid dimension its support is at least \(\prod_i(m_i-j_i)\): the leading coefficient in the highest digit is nonzero at at least \(\prod_{i<e-1}(m_i-j_i)\) lower-digit tuples, and at each such tuple a univariate polynomial of degree \(j_{e-1}\) is nonzero at at least \(m_{e-1}-j_{e-1}\) points. For equality at any chosen exponent vector, select \(j_i\) distinct elements \(B_i\subseteq D_i\) excluding the target digit. The integer-valued polynomial
\[
             \prod_i\prod_{b\in B_i}\big(\binom z{p^i}-b\big)
\]
has degree \(\sum_i p^i j_i\), and Lucas gives precisely the asserted support on the grid. Multiplying by an integral representative of the inverse target value makes that value \(1\bmod p\). This proves (3).

The minimum may also be evaluated greedily by spending the degree budget on low digits first. If a higher digit exponent \(j_v>0\) and a lower digit \(j_u<m_u-1\) coexist (\(u<v\)), decrease \(j_v\) by one and saturate \(j_u\) to \(m_u-1\). The degree cost cannot rise because \((p-1)p^u<p^v\). With \(a=m_v-j_v\ge1\), \(b=m_u-j_u\ge2\), the two support factors change from \(ab\) to \(a+1\), which cannot increase their product. Iterate, and fill any affordable remaining degree in the first unsaturated digit.

In particular the exact minimum singleton-selector degrees are
\[
\begin{array}{c|c}
\text{domain}&\text{minimum degree}\\ \hline
\text{all residues modulo }p^e&p^e-1\\
\text{units modulo }p^e&p^e-2\\
\text{a specified residue class modulo }p^k,\ 0\le k\le e&p^e-p^k.
\end{array}
\]
Even when the tame contact \(n!\equiv-c\bmod p\) has already been established, a polynomial in its **value** \(z=n!\), reducing modulo \(p\), cannot universally retain only \(s\) of the \(p\) possible second digits unless its degree is at least \(p(p-s)\). This is (3) with \(D_0\) the singleton tame digit and \(D_1=\mathbb F_p\). A still sharper restriction for Boolean filtering on this cylinder is that any nonempty proper acceptance set of second digits requires degree at least \(p(p-1)\): the sum of a Boolean function on the \(p\) digits is its number of accepted digits, nonzero modulo \(p\) for every such set. A polynomial of degree below \(p-1\) in that digit has sum zero on \(\mathbb F_p\), and Lucas shows that an integer-valued polynomial of degree below \(p(p-1)\) has just such a reduction on the cylinder.

Thus neither exact nor highly selective universal digit filters can be extracted from bounded polynomial moments of actual factorial values in this way. This does **not** prohibit zero tests (for example a degree-\(p\) binomial polynomial can have a prescribed second digit as its zero on a tame cylinder), row-dependent filters, or special identities of the true factorial sequence. In particular it is not a lower or upper count of actual square owners.
