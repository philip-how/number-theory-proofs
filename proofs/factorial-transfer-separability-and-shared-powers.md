# Separability of factorial transfer polynomials and shared prime powers

*AI-assisted proof note, 16 December 2026. These results concern two rows sharing the **same** prime-power witness, not single-row witnesses.*

For \(h\ge1\) write \(P_h(T)=\prod_{i=1}^h(T+i)\). A nonzero rational level \(\lambda\) has the following properties.

* For odd \(h\), \(P_h-\lambda\) is always separable.
* For even \(h=2m\), a repeated central root requires exactly \(\lambda=(-1)^m((2m-1)!!)^2/4^m\). A noncentral repeated root requires \(m\) even, \(v_2(\lambda)=0\), and a rational \(z\equiv5\bmod8\) in \(\mathbb Z_2\), as described below.
* Each fixed rational \(\lambda\ne0\) has only finitely many exceptional gaps \(h\), with an effective cutoff. For \(\lambda=1\) there are none; for \(\lambda=-1\) the only exception is \(h=4\), where \(P_4+1=(T^2+5T+5)^2\).

## Locating the critical points

The \(h-1\) critical points of \(P_h\) are all simple and real, one in each gap between its simple real roots. The absolute values at these points strictly increase as the gaps move outward on either side of the center. Indeed, shifting one interval to the right multiplies the absolute value at an interior point on the central or right-hand side by
\[
 \left|\frac{x+h+1}{x+1}\right|>1
 \quad\text{when }x>-(h+2)/2.
\]
Apply this at the maximum inside the preceding interval, and use reflection for the other side. For odd \(h\) reflection reverses sign, so a rational critical value would have exactly one critical preimage and that preimage would be rational by Galois invariance. Its reduced denominator must divide \(h\), hence is odd. For \(x=a/b\) with \(b\) odd, the nonzero integers \(a+bi\), \(1\le i\le h\), have a unique largest 2-adic valuation: two tied maxima would have an intervening term with larger valuation. Thus the reciprocal sum \(\sum 1/(a+bi)\) is nonzero. This contradicts criticality and proves the odd case.

For even \(h=2m\), a noncentral pair of critical preimages must be interchanged or fixed by Galois. Thus \(z=(2x+2m+1)^2\) is rational. Put
\[
 Q_m(z)=\prod_{i=1}^m(z-(2i-1)^2).
\]
We have \(Q_m(z)=4^m\lambda\) and \(Q_m'(z)=0\). The center \(z=0\) gives the value stated above, in lowest terms with denominator exactly \(4^m\).

## The 2-adic restriction and finite cutoff

Write \(t=v_2(z-1)\) for a rational critical point of \(Q_m\) not at a root. If \(t\ge3\), take a 2-adic square root \(\alpha\equiv1\bmod4\) of \(z\). Choose the sign of each odd \(2i-1\) to make it \(1\bmod4\); the signed values form a consecutive progression with difference 4. For such a signed \(a\), \(v_2(\alpha+a)=1\). The valuations of \(z-a^2\) therefore have a unique maximum by the consecutive-index argument applied to \((\alpha-a)/4\). The reciprocal derivative sum cannot vanish.

If \(t\le1\), write \(u=(z-1)/2^t\), an odd 2-adic unit. Up to a common power of 2 the reciprocal sum is
\[
 \sum_{i=1}^m\bigl(u-2^{3-t}{i\choose2}\bigr)^{-1}.
\]
Its geometric series has leading term \(m/u\). For \(\ell\ge1\), expand the integer-valued polynomial \({i\choose2}^{\ell}\) in the basis \({i-1\choose j}\), with integer coefficients and \(j\le2\ell\). Summation over \(i=1,\ldots,m\) gives terms \({m\choose j+1}\), of valuation at least \(v_2(m)-\lfloor\log_2(2\ell+1)\rfloor\), by \({m\choose k}=(m/k){m-1\choose k-1}\). The multiplier \(2^{(3-t)\ell}\) raises each such valuation strictly above \(v_2(m)\). Thus the sum again cannot vanish. The only remaining case \(t=2\) forces \(z\equiv5\bmod8\), every factor of \(Q_m\) to have valuation two, and \(\lambda\) to have valuation zero. The normalized reciprocal sum is odd if \(m\) is odd, so \(m\) must be even.

For \(z=a/b\) reduced with \(b>0\), the reduced denominator of \(Q_m(z)=4^m\lambda\) is exactly \(b^m\). Consequently \(b=1\) as soon as \(m>\log_2\operatorname{den}(\lambda)\). In those cases \(\lambda\) must be an odd integer. List the positive normalized distances \(|z-(2i-1)^2|/4\) in increasing order \(R_j\). They are at least one. An interval of length \(8R_j\) containing \(j\) odd squares must have \(8R_j\ge4(j-1)^2\). Hence
\[
 |\lambda|=\prod_{j=1}^m R_j\ \ge\ 2^{1-m}((m-1)!)^2.
\]
This grows without bound and gives the effective cutoff for fixed \(\lambda\). For \(\lambda=\pm1\) each normalized distance is exactly one; the only noncentral possibility is \(m=2,z=5\), giving \(\lambda=-1\). Every repeated root has multiplicity exactly two because \(P_h'\) has simple roots.

## Application to actual common prime powers

For fixed nonzero shifts \(c_1,c_2\), if \(p>n+h\) and \(p^k\) divides both \(n!+c_1\) and \((n+h)!+c_2\), then
\[
 p^k\mid c_1P_h(n)-c_2.
\]
This exact cancellation is only a necessary condition for a shared witness, not for an isolated one. Apply the separability result with \(\lambda=c_2/c_1\).

* The number of starts \(n\in[X,2X]\) sharing a square witness across any fixed separable gap is \(o(X)\) under the rational abc input, by the [Granville squarefree-value tail in Poonen, Lemma 6.1](https://math.mit.edu/~poonen/papers/sqfree.pdf), applied to the integer marker polynomial. Its large-prime exceptional density tends to zero as the threshold tends to infinity, and the prime here exceeds \(X\). Thus any finite collection of fixed gaps and ratios has this property away from the explicitly testable repeated-level exceptions. In particular the same sign \(c_1=c_2\) has no repeated-level exception, and the signed menu \(\{-1,1\}\) has only the opposite-sign gap four.
* For common \(p^k\) with \(k\ge3\), the same conclusion holds even at repeated levels: outside fixed resultants and scalar primes, \(p\) divides just one irreducible factor, whose multiplicity is at most two. This forces \(p^2\) into the squarefree polynomial part, where the same tail applies.
* At gap three, the common-square count is unconditionally \(O(X^{1-\epsilon})\) for some \(\epsilon>0\). For an irreducible cubic use the large-prime-square estimate in [Reuss, Lemma 3 and §§3–6](https://arxiv.org/abs/1307.2802). Otherwise the distinct factors have degree at most two; a square at \(p>X\) in a quadratic factor fixes a bounded nonzero cofactor, giving a fixed Pell-type equation after completing the square. It has \(O(\log X)\) solutions or finitely many by factorization. A linear factor is too small.
* More generally at fixed \(h\ge3\), common \(p^k\) with \(k\ge h-1\) have a power-saving count unconditionally. A simple factor of degree \(h\) at exponent \(h-1\) is the Reuss range. When degree equals exponent \(\ge3\), the cofactor is bounded and \(F(n)=b p^{\deg F}\) gives finitely many integer solutions for each fixed \(b\) by Siegel on the corresponding smooth positive-genus curve. Smaller degrees are too small; the degree-two boundary is the preceding Pell argument. A repeated factor has degree at most two by the critical-value analysis. It reduces to that Pell case or is too small, since \(k\ge h-1\) and the odd gap three is separable.

These estimates do not show that either shifted factorial in a pair is itself squarefree.
