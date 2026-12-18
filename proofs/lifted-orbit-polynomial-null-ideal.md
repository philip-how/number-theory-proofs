# Exact integral-polynomial interpolation on lifted exponential orbits

*AI-assisted proof note. An algebraic limitation on certain averaging and selector arguments, not a bound on the actual single square witness of a fixed shift.*

Let \(p\) be an odd prime, \(d=\operatorname{ord}_p(2)\), \(h=v_p(2^d-1)\), and \(e\ge1\). Put \(H=\langle2\bmod p^e\rangle\). Write \(m_e=\min\{j\ge0:h j+v_p(j!)\ge e\}\). Then:

* The minimum degree of a monic integral polynomial vanishing modulo \(p^e\) on **any \(N\) consecutive exponents** \(2^a,\ldots,2^{a+N-1}\) is \(\min(N,d m_e)\).
* When \(1\le k\le e-h\), the function which takes value \(p^{e-1}\) on a specified tame fibre and one specified class of its principal coordinate modulo \(p^k\), and zero elsewhere on \(H\), is represented by a polynomial over \(\mathbb Z/p^e\mathbb Z\) if and only if
\[
                         e-1\ge h(p^k-1)+v_p((p^k-1)!).
\]
When it is representable, its exact minimum degree is \(d p^k-1\). In particular the scaled indicator of a single wild digit is not an integral polynomial function on an ordinary depth-two orbit, regardless of degree. A point may of course still be specified as a *zero* of a polynomial.

## The full null ideal

The orbit is \(\mu_d(1+p^h\mathbb Z/p^e\mathbb Z)\), with the second factor trivial if \(h\ge e\); this follows by LTE. Let \(Q=x^d-1\) and \(B_j(Q)=\prod_{0\le u<j}(Q-p^h u)\). Every polynomial over \(\mathbb Z/p^e\mathbb Z\) is expressed uniquely as a finite sum
\[
                         F(x)=\sum_{i<d}x^i\sum_j a_{ij}B_j(Q),
\]
because the basis polynomials are monic of distinct consecutive degrees. The exact null condition on \(H\) is
\[
      a_{ij}\in p^{\max(0,e-hj-v_p(j!))}
                     (\mathbb Z/p^e\mathbb Z)\quad\text{for all }i,j.
\]
Indeed, for each \(Q=p^h z\) choose the unique principal unit \(v\) with \(v^d=1+Q\). As \(x\) varies over \(v\mu_d\), the Vandermonde matrix in the distinct tame roots, and the diagonal factors \(v^i\), are invertible modulo \(p^e\). So nullity is equivalent to each separate \(Q\)-polynomial vanishing on all \(p^h z\). In that coordinate \(B_j(p^h z)=p^{hj}j!\binom z j\). Successive integer forward differences at zero give the necessity of the coefficient conditions, and the binomial expansion gives sufficiency. The smallest possible monic null polynomial thus has degree \(dm_e\).

## Consecutive arcs

In a tame fibre of a consecutive exponent arc, its \(k_i\) nodes are consecutive powers of the principal generator \(2^d\), times a fixed base point. Pairwise distances between nodes \(u,v\) have valuation \(h+v_p(u-v)\) in \(\mathbb Z_p\). A Newton product of the first \(j\) linear factors in that fibre has valuation \(h j+v_p(j!)\) at the next node, and at least this valuation at every later node, by the integer binomial coefficient. Inductively, if an integral polynomial vanishes at the first \(k_i\) nodes modulo \(p^e\), its first \(\min(k_i,m_e)\) Newton coefficients on that fibre are divisible by \(p\). Modulo \(p\), the Newton factors reduce to powers of the same linear factor \(x-\zeta\). Thus a monic null polynomial must have multiplicity at least \(\min(k_i,m_e)\) at that tame root. Sum across distinct tame roots for the lower bound. For the upper bound take the product of the first \(\min(k_i,m_e)\) node factors in each fibre. It vanishes at its specified nodes, and at any later node of a saturated fibre its valuation is at least \(e\). In the consecutive arc the \(k_i\)'s differ by at most one, so their truncated sum is \(\min(N,d m_e)\).

## A single wild selector

On one tame fibre use the principal coordinate \(z=(x^d-1)/p^h\bmod p^k\); using the equivalent coordinate from \(x=\zeta(1+p^h z')\) just permutes its \(p^k\) classes. The inverse Vandermonde calculation above says that each coefficient polynomial in \(Q\), evaluated at \(p^h z\), must be the indicated class selector times \(p^{e-1}\zeta^{-i}/d\), a nonzero unit multiple of \(p^{e-1}\). The extra factor \(v^{-i}\) is immaterial after multiplying by \(p^{e-1}\), since \(v=1\bmod p\). Put \(J=p^k-1\). The \(J\)-th forward difference of the scaled selector at zero is a unit multiple of \(p^{e-1}\binom{J}{a}\) for its residue \(a\); this binomial is a unit by Lucas's congruence. For an integral polynomial in \(Q\) the difference is divisible by \(p^{hJ}J!\). This proves necessity.

For sufficiency expand the selector's first \(p^k\) values in the binomial basis modulo \(p\). For indices \(j<p^k\) these binomial functions are periodic modulo \(p^k\) by Lucas's congruence. Multiplication by \(p^{e-1}\) lets one lift each term integrally into \(B_j(Q)\) exactly when the displayed depth inequality holds. The top coefficient is forced nonzero even for \(i=d-1\), proving the exact degree \(d(p^k-1)+(d-1)\). Allowing a rational function with unit denominator does not avoid the threshold: on the selected class its numerator would equal the same scaled selector times the constant denominator value modulo \(p\). Taking finitely many shifted powers \(2^{n+a}\) as inputs also does not help, since they are fixed multiples of the same orbit coordinate.

These statements rule out integral-polynomial selector arguments in the stated range. They do not count actual early matches of a wild digit or exclude isolated \(p^2\) divisibility.
