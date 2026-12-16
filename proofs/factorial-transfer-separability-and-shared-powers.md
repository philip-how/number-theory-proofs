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

## Eventual irreducibility and denominator constraints

Write \(\lambda=u/v\) reduced with \(v>0\). In fact \(vP_h-u\) is **irreducible** for all sufficiently large \(h\), with a cutoff depending only on \(|u|\), not on \(v\). This is a consecutive-root variant of the [classical Schur and Pólya irreducibility arguments](https://link.springer.com/content/pdf/10.1007/s00605-010-0241-9.pdf).

Suppose it factors over \(\mathbb Q\). It is primitive, so take an integer factor \(G\) of degree \(d\le h/2\) and positive leading coefficient \(\alpha\mid v\). At each \(a_i=-i\), \(G(a_i)\) is a nonzero integer divisor of \(u\). For every complex root \(\rho\) of \(G\), \(P_h(\rho)=u/v\). Therefore
\[
 \left|\prod_{i=1}^hG(a_i)\right|=\alpha^h(|u|/v)^d.
\]
The left side is coprime to \(v\), and \(\alpha\mid v\), so \(\alpha^h=v^d\) exactly. In particular a prime exponent in \(v\) coprime to \(h\) forbids reducibility at once.

Delete from \(\{a_i\}\) one nearest integer to the real part of each of the \(d\) roots. At least \(M=h-d\) integers remain (or more if deletions coincide). For each root, the first remaining distance is at least \(1/2\), and the \(j\)-th distance is at least \((j-1)/2\), since a real interval of length \(2R\) contains at most \(2R+1\) distinct integers. Thus the product of distances over the retained set is at least \(2^{-M}(M-1)!\), using the actual retained count for \(M\). Multiply this over the roots; the deleted \(G(a_i)\) are nonzero integers of absolute value at least one. The resultant identity gives
\[
 |u|\ge 2^{-M}(M-1)!,\qquad M\ge h/2.
\]
This is an explicit irreducibility criterion, and for large \(|u|\) reducibility requires \(h\le(2+o(1))\log |u|/\log\log |u|\).

For \(|u|=1\) there is an exact list. In a factorization \(vP_h-u=GH\) as above, \(G(a_i)=\pm1\), so \(G^2-1\) has all \(h\) roots and \(2d\ge h\). Thus \(2d=h\), \(G^2-1=\alpha^2P_h\), and \(H(a_i)=-uG(a_i)\) at all these points, giving \(H=-uG\). Comparing leading coefficients forces \(u=-1\) and \(v=\alpha^2\). The two groups of integers where \(G=1\) and \(G=-1\) each have size \(d\) and are the full roots of \(G-1,G+1\), respectively. For opposite-group points \(a,b\), evaluating \(G-1\) or \(G+1\) gives \(|a-b|\le2/\alpha\). If the extremes are in opposite groups, their distance is at most 2; if they are in the same group, either group-opposite point lies within 2 of both extremes. Hence \(h\le4\). The only cases are \((h,v)=(2,4)\), giving \((2T+3)^2\), and \((4,1)\), giving the known quartic square. The \(\lambda=\pm1\) classification therefore also follows from a factorization argument; the critical-point argument above gives the additional separability restrictions at general rational levels.
