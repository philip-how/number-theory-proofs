# Many exact square prime factors in both dyadic signs

*AI-assisted proof note, December 2026. This concerns nonsquarefree rows, not the open fixed-shift squarefree-infinitude question.*

For every sufficiently large \(X\), there is an integer \(m\le X\) such that **each** of \(2^m-1\) and \(2^m+1\) has at least \(c_0\log X/\log\log X\) distinct ordinary prime factors of valuation exactly two, for an absolute \(c_0>0\). Here ordinary means non-Wieferich to base 2. Moreover \(v_2(m)\) is bounded by an absolute constant and the odd part of \(m\) is squarefree. For ordinary squares the order of magnitude is optimal: an ordinary squared prime dividing either signed value must divide \(m\).

## Two rank strata in the same size window

For an odd prime \(p\), put \(\operatorname{ord}_p(2)=2^{e(p)}d(p)\), with \(d(p)\) odd. Use the [rank distribution](dyadic-squarefree-order-prime-density.md), which gives independent dyadic color and squarefreeness of the odd rank, and the [asymmetric determinant estimate](non-wieferich-density-asymmetric.md). The former gives
\[
 C=\Pr(d(p)\text{ squarefree})=\prod_{\ell>2}\left(1-\frac{1}{\ell^2-1}\right)>0.794988,
 \qquad \Pr(e(p)=e)\le1/3
\]
for all \(e\ge0\), and \(\Pr(e(p)>E)\to0\). All these probabilities are natural relative prime densities. For the determinant use its normalized nonnegative, bounded [piecewise affine weight](non-wieferich-density-tail-certificate.md) \(v\), supported on \([1/11,1]\). With \(\mu=\int v>0\) it gives
\[
 \sum_{p\ {\rm ordinary}}v(p/Y)\log p\ \ge\ (\lambda+o(1))Y,
 \qquad \lambda/\mu>0.47317.
\]
The weighted prime number theorem for sets of natural prime density evaluates a weighted sum with \(v\) as that density times \(\mu Y+o(Y)\); apply partial summation to the finitely many affine pieces.

Remove primes with nonsquarefree \(d(p)\) and remove any one color. The lost density is at most \(1-C+C/3\), so the remainder still contains ordinary weighted mass at least \((0.003162+o(1))\mu Y\). Next remove a fixed tail \(e>E\) of density less than \(0.001\). For large \(Y\), the remaining ordinary primes outside any one color still have \(\gg Y\) weighted mass, uniformly over the finitely many remaining colors. Taking out the largest color proves there are two distinct colors \(e_-<e_+\le E\), each with \(\gg Y/\log Y\) ordinary primes of squarefree odd rank in \([Y/11,Y]\).

## Making both square classes exact

Select large subsets from both colors so that no selected \(p_i\) divides any selected \(d(p_j)\). To do this, join two eligible primes if one divides the other's odd rank. The graph has bounded maximum degree: if \(p_i\mid d(p_j)\), then \(p_j=k p_i+1\) for some \(1\le k\le 11\), and for large \(Y\) any \(d(p_j)\le Y\) contains at most one prime from the eligible interval. First take a greedy independent set of a sufficiently small fixed fraction of \(Y/\log Y\) vertices from the higher color, removing at most a bounded number of neighbors for each vertex taken. Enough vertices remain in the lower color to take another independent set of the same order of magnitude.

Write \(\mathcal S\) for the union of the selected primes. Take
\[
 D=\operatorname{lcm}_{p\in\mathcal S}d(p)\cdot\prod_{p\in\mathcal S}p,
 \qquad m=2^{e_+-1}D .
\]
The odd number \(D\) is squarefree by the construction. For \(p\) of the higher color, \(2^{2^{e_+-1}d(p)}\equiv -1\bmod p\), and the initial valuation of its sum with one is exactly one, because \(p\) is ordinary. Lifting the exponent by the odd multiplier \(D/d(p)\) adds \(v_p(D/d(p))=1\). Hence \(v_p(2^m+1)=2\). For a selected lower-color \(p\), its whole order divides \(m\), and the primitive difference with one has valuation exactly one. Lifting from the order to \(m\) again adds \(v_p(m/\operatorname{ord}_p(2))=1\); thus \(v_p(2^m-1)=2\).

Both the least common multiple and the prime product have logarithm \(O(Y)\), using the Chebyshev bounds for the least common multiple of \(1,\ldots,\lfloor Y\rfloor\) and the primorial through \(Y\). So for every large \(X\) choose \(Y\) to be a sufficiently small fixed multiple of \(\log X\). This gives \(m\le X\) and the asserted count for both signs. In the other direction \(p^2\mid 2^m\pm1\) for ordinary \(p\) forces \(p\mid m\) by lifting, and \(\omega(m)\le(1+o(1))\log X/\log\log X\) uniformly for \(m\le X\), by the primorial bound. The two signs cannot share an odd prime.

More generally, fix any finite \(B\ge2\) and assign each selected \(p\) any prescribed valuation in \(\{1,\ldots,B\}\) for its designated sign. Replace its factor \(p\) in \(D\) by \(p^{v_p-1}\); the same proof gives exactness at the prescribed depth with the same order of magnitude and constants depending on \(B\). Squarefreeness of the odd exponent is claimed for prescriptions at most two. Multiplying the two signed values by a fixed power \(2^a\) gives the corresponding exact odd-prime assertions for \(2^{m+a}\pm2^a\).


## The period for holding all these depths fixed

Let \(L=\operatorname{lcm}_{p\in\mathcal S}d(p)\), \(P=\prod_{p\in\mathcal S}p\), and \(k=|\mathcal S|\), so \(D=LP\). All the exact depths two hold throughout
\[
 m\equiv 2^{e_+-1}LP \pmod{2^{e_+}LP^2}.
\]
In fact the period written here is the least positive period of an arithmetic progression containing that row and preserving all its prescribed exact depths at every term. For a selected ordinary prime the period must preserve the first congruence modulo \(\operatorname{ord}_p(2)\), and must be divisible by \(p^2\). Otherwise, after the first congruence is preserved, the quotient of the exponent step by the order either misses the square condition on some terms or sweeps all lifts above it, including a cube hit. Conversely the order times \(p^2\) preserves the full power residue modulo \(p^3\); taking the least common multiple gives the period displayed. The least common multiple includes the dyadic part \(2^{e_+}\) from the higher color. Its logarithm is \(O(k\log k)\) since \(k\asymp Y/\log Y\), and any progression forcing exact square depths at \(k\) distinct odd ordinary primes has period at least the square of their product, with logarithm at least \((2-o(1))k\log k\).

The odd part in this progression is \(D(1+2Pt)\) at parameter \(t\ge0\). It remains squarefree for a positive proportion of parameters: for primes dividing \(D\), avoid divisibility of the linear factor, and for all remaining primes avoid its divisibility by their squares. The finitely many former restrictions and summable latter restrictions have positive product, and the usual squarefree sieve for a fixed linear progression gives that density. Thus the optimal logarithmic order of the simultaneous square count is compatible with a squarefree odd part on infinitely many terms of each such progression.
