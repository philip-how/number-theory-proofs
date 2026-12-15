# Averaging stationary factorial congruences

*December 2026. AI-assisted proof note; no priority claim.*

For \(n<p\), write \(H_n=\sum_{j=1}^n j^{-1}\pmod p\), including \(H_0=0\). For each prime \(p\in(P,2P]\) choose arbitrary residues \(a_p\in\mathbb F_p^\times\) and \(b_p\in\mathbb F_p\). For an interval \(I\) of length \(L\le P\), count pairs \((p,n)\) with \(n\in I\cap[0,p-1]\) satisfying
\[
 n!\equiv a_p,\qquad H_n\equiv b_p\pmod p .
\]
For any integer \(H\ge1\), the number of such pairs is
\[
 \ll \frac{P}{\log P}\left(1+\frac LH\right)
             +\frac{H^3\log(2H)}{\log P}. \tag{1}
\]
In particular for \(L\asymp P\), the count is \(O(P^{3/2}/(\log P)^{3/4})\). The targets need not bear any relation to one another across primes.

## A short-gap resultant bound

Set \(F_h(X)=\prod_{j=1}^h(X+j)\). Two solutions \(n,n+h\) for the same prime give
\[
 F_h(n)=1,\qquad F_h'(n)=0\pmod p,
\]
by multiplying the intervening factorial factors and subtracting the harmonic values. The product \(F_h(n)\) is a unit: \(n+h<p\).

For \(h\ge5\), \(F_h-1\) is squarefree over \(\mathbb C\). To see this directly, at a midpoint between consecutive roots of \(F_h\), the absolute value of \(F_h\) is \(A_\ell A_{h-\ell}\), where \(A_j=\prod_{i=0}^{j-1}(i+1/2)\) and \(1\le\ell<h\). This is minimized at the most balanced split, by comparing successive ratios; at \(h=5\) the minimum is \(45/32>1\), and it increases with \(h\). Thus each positive bounded gap gives two distinct crossings of \(F_h=1\). Together with the appropriate unbounded intervals this gives all \(h\) roots: for even \(h\), there are \(h/2-1\) positive bounded gaps and two positive unbounded tails, and for odd \(h\), \((h-1)/2\) positive bounded gaps and one positive unbounded tail. For \(h=1,2,3,4\), separability follows directly: in the centered variable \(U=X+(h+1)/2\), the four polynomials are \(U-1\), \(U^2-5/4\), \(U^3-U-1\), and \(U^4-(5/2)U^2-7/16\), respectively, each coprime to its derivative.

Write \(\Delta_h\ne0\) for the integer discriminant of \(F_h-1\). All roots of \(F_h-1\) have modulus at most \(h+2\), since outside that disk every factor of \(F_h\) has modulus greater than 2. Therefore
\[
 \log|\Delta_h|\ll h^2\log(2h).
\]
The number of distinct common roots of \(F_h-1,F_h'\) modulo \(p\) is at most \(v_p(\Delta_h)\). Indeed the degree of their gcd modulo \(p\) is the nullity of their Sylvester matrix (the leading coefficients are units when \(h<p\)), and the matrix has determinant \(\pm\Delta_h\). Nullity modulo \(p\) is at most the determinant valuation by the Smith normal form. Only gaps \(h<p\) occur here. Summing over \(p\in(P,2P]\) gives at most \(O(h^2\log(2h)/\log P)\) available root incidences for that gap.

Split the interval into blocks of length at most \(H\). For a fixed prime, count at most one first hit per block. Every other hit gives a pair of consecutive hits in that block, of gap \(1\le h\le H\). A residue of the preceding hit modulo \(p\) can occur at most once in the relevant interval \(0\le n<p\). Summing the preceding root incidence bound over the gaps and using the prime-count bound for the first hits proves (1). Taking \(H\asymp P^{1/2}(\log P)^{-1/4}\) proves the stated special case.

## What this says about squared prime divisors

Write \(W_p=((p-1)!+1)/p\pmod p\). For odd \(p\), \(0\le n<p\), and integer \(k\ge0\), the \(p\)-depleted factorial satisfies
\[
 (-1)^k\!\!\prod_{\substack{1\le j\le n+kp\\p\nmid j}}\!j
       \ \equiv\ n!\bigl(1+kp(H_n-W_p)\bigr)\pmod {p^2}.
\]
For each full block expand \(\prod_{j=1}^{p-1}(j+ip)\) to first degree in \(p\); its linear harmonic sum vanishes modulo \(p\). Then use \((p-1)!\equiv-1+pW_p\pmod{p^2}\) for the full blocks and expand the last partial one. This is the elementary first derivative of [Morita's \(p\)-adic gamma function](https://www.math.lsu.edu/~llong/EHMM1.pdf) in this residue class.

The derivative vanishes exactly when \(H_n\equiv W_p\pmod p\). Taking \(a_p=-1,b_p=W_p\) in (1) bounds all square-witness pairs \(p^2\mid n!+1\) **in this stationary subfamily**, even after dropping the square condition at the actual row. When the derivative is nonzero, the displayed congruence has one lift \(k\bmod p\) for each compatible target, but it gives no control of whether the lift is \(k=0\). Hence (1) does not exclude generic individual square witnesses or prove fixed-shift squarefree infinitude.
