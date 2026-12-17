# A second-digit cutoff at polynomially generated primes

*AI-assisted proof note, December 2026. This excludes prime squares for a specific family of large prime divisors, not for arbitrary primes or on every fixed-shift row.*

Let \(P(T)=T^d-\sum_{j<d}A_jT^j\in\mathbb Z[T]\) be monic, \(d\ge2\), \(A_0\ne0\), with maximum root modulus \(\rho>1\). Put \(B=2^k\). Fix a nonzero integer \(c\), omitting any exponent \(n\) with \(2^n+c=0\). Let \(p\) be any prime divisor of \(P(B)\) with \(p\gg B^{d-1+\sigma}\) for a fixed \(0<\sigma\le1\) and a fixed positive implied constant. For \(d=2\) require \(\sigma>1/2\); no extra restriction is needed for \(d\ge3\).

* If \(P\) has a unique dominant root (one of modulus \(\rho\)) and it is simple, then for each fixed \(\varepsilon>0\) and all sufficiently large \(k\),
\[
 p^2\nmid 2^n+c \qquad
 \left(1\le n\le(2\sigma-\varepsilon)\frac{k^2}{\log_2\rho}\right).
\]
* The same pointwise conclusion holds (with a possibly ineffective threshold) if the dominant roots are all simple and no ratio of two distinct dominant roots is a root of unity. A version on a density-one set of block indices uses only torus equidistribution in place of the ineffective step.

In particular when \(p=P(2^k)\) is a prime, \(\sigma=1\) works and the first assertion gives the coefficient \(2-\varepsilon\). Coefficients need not have the same sign, and the unique dominant root can be negative.

## Exact second digit and reduction modulo the block base

Write \(n=qk-s\), \(0\le s<k\). Divide \(T^q\) by \(P(T)\) with remainder \(R_q(T)\) of degree less than \(d\), and write the full division as
\[
 T^q+c2^s=P(T)Q(T)+R_q(T)+c2^s.
\]
Let \(l=P(B)/p\); this is positive for large \(B\) and \(l\ll B^{1-\sigma}\). If \(p^2\mid2^n+c\), then \(J=(R_q(B)+c2^s)/p\) is an integer and \(lQ(B)\equiv-J\bmod p\). The polynomial identity can be differentiated **before** specializing at \(B\). Define
\[
 D(T)=TP'(T)-dP(T)=\sum_{j<d}(d-j)A_jT^j,\qquad
 \Delta(R_q)(T)=(d-1)R_q(T)-TR'_q(T).
\]
Thus \(BP'(B)\equiv D(B)\pmod p\), and \(\deg\Delta(R_q)\le d-2\). Multiplying the differentiated identity by \(lB\), using \(B^q\equiv-c2^s\bmod p\), gives
\[
 D(B)J+l\Delta(R_q)(B)+l(d-1-q)c2^s\equiv0\pmod p. \tag{1}
\]
For precision, the left derivative is \(lqB^q\), while the right is congruent to \(-BP'(B)J+lBR_q'(B)\); substituting \(R_q(B)\equiv-c2^s\) produces (1).

The coefficients of \(R_q\) are \(O_P(\rho^q)\): this follows from polynomial interpolation at the simple dominant roots, and any lower-modulus multiple root costs only a polynomial in \(q\) times its smaller exponential. If \(n\) is in the stated range, \(q=O(k)\) and \(\rho^q\ll B^{2\sigma-\varepsilon}\). Using \(J=l(R_q(B)+c2^s)/P(B)\), the absolute value in (1), divided by \(p\), is
\[
 O_{P,c}\left(\frac{l^2\rho^q}{B^2}+
                     \frac{l^2(q+1)}{B^{d-1}}\right)=o(1)
\]
under the stated restrictions on \(d,\sigma\). So (1) is an equality over the integers.

Write \(r_i=[T^i]R_q(T)\). Reducing this equality modulo \(B\), and reducing the independent exact equality \(l(R_q(B)+c2^s)=J P(B)\) modulo \(B\), gives
\[
 A_0J\equiv lqc2^s\pmod B.
\]
It follows that \(2^s\mid A_0J\); if \(J\ne0\), this gives \(2^s\le |A_0J|\). No assumption about the signs of the remainders, \(c\), or \(J\) is used.

## Dominant coefficients

For a simple dominant root \(\lambda\), its interpolation contribution to \(R_q(T)\) is \(\lambda^q P(T)/((T-\lambda)P'(\lambda))\). The coefficient error after summing these contributions is \(O_P(\theta^q)\) for some fixed \(\theta<\rho\) chosen above the lower root moduli (absorbing their possible polynomial factors). In particular,
\[
 r_{d-1}=\sum_{|\lambda|=\rho}\frac{\lambda^q}{P'(\lambda)}+O_P(\theta^q),
 \quad
 r_{d-2}+A_{d-1}r_{d-1}=
       \sum_{|\lambda|=\rho}\frac{\lambda^{q+1}}{P'(\lambda)}+O_P(\theta^q).
\]
For a unique dominant root, both magnitudes are \(\gg_P\rho^q\) for all sufficiently large \(q\). For the multiple-root case, fix an arbitrarily small \(\gamma>0\). For either displayed sum use the terms \(x_i=c_i\lambda_i^q\), where the \(c_i\) are the fixed nonzero algebraic coefficients. Work in a number field containing them, and scale their coefficients to integral ones if needed. Each term is an \(S\)-unit for a fixed finite \(S\); the projective height is \(\exp(O_P(q))\). Every nonempty partial sum is nonzero for sufficiently large \(q\), by the nondegenerate case of Skolem–Mahler–Lech applied to each subset (distinct roots have non-torsion quotients). [Evertse's \(S\)-unit inequality, Theorem 2](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=5), with the single archimedean place representing these root moduli, now bounds the sum's modulus below by a constant times \(\rho^q e^{-\gamma q}\). Here the product over \(S\) for each coordinate is one and the power of the height can be chosen arbitrarily small. Taking \(\gamma\) small enough to dominate the lower-root error yields the same lower bound on both displayed coefficients. Since \(q=O(k)\), for any fixed sufficiently small \(\xi>0\) one can choose \(\gamma\) so that \(e^{-\gamma q}\ge B^{-\xi}\) throughout the range.

There is also an elementary way to replace this ineffective step if density one in \(q\) suffices. The phase vector \(((\lambda/\rho)^q)_\lambda\) is equidistributed in the closed subgroup it generates in the finite torus, by the geometric-series criterion for characters. That subgroup has finitely many connected components. On each, the characters from distinct roots remain distinct on the identity component, since their ratios are not roots of unity. Both sums are nonzero trigonometric polynomials on each component and their zero sets have Haar measure zero. Shrinking fixed neighborhoods of zero proves the lower bound \(\gg_P \rho^q/q\) on a density-one set of \(q\), which gives the same estimates below.

In either case \(J\ne0\) for large \(q,B\) on the indicated blocks: the leading term in \(R_q(B)\) has magnitude \(\gg \rho^q e^{-\gamma q} B^{d-1}\), dominating the lower coefficients' contributions and \(c2^s\) (choose \(\gamma<\log\rho\)). Furthermore,
\[
 \begin{split}
 D(B)J+l\Delta(R_q)(B)
 &=l\big(r_{d-2}+A_{d-1}r_{d-1}\big)B^{d-2}\\
 &\qquad+O_{P,c}(l\rho^q B^{d-3}+l).
 \end{split}
\]
This follows by expanding \(J=l r_{d-1}/B+O(l\rho^q/B^2+lB^{1-d})\). The main term is \(\gg l\rho^q e^{-\gamma q} B^{d-2}\) in absolute value, while the errors are smaller for small \(\xi\) and sufficiently large \(q,B\). By \(2^s\le|A_0J|\), the remaining term in the exact equality (1) is \(O(l(q+1)|J|)=O(l^2(q+1)\rho^q/B)\). Its ratio to the main term is \(O((q+1)l B^{\xi-(d-1)})=o(1)\) on choosing \(0<\xi<\min(1,\sigma)\). This contradicts (1).

For the finitely many bounded \(q\), \(J=0\) for large \(B\) because \(R_q(B)+c2^s=O(B^{d-1})\). The exact equations then imply \(BR'_q(B)=q R_q(B)\). For \(q\ge d\) this is a nonzero polynomial equation in \(B\): \(R_q\ne0\), since \(P\) has nonzero constant term and cannot divide \(T^q\); and its degree is less than \(q\). It has no arbitrarily large roots. For \(q<d\), the nonzero \(2^n+c\) is smaller in absolute value than \(p^2\) directly. Thus the pointwise conclusions have no omitted blocks. For the alternative equidistribution proof, omitting finitely many blocks does not affect density one; each block has at most \(k\) exponents, so there are only \(o(k^2)\) omitted exponents in the stated range.
