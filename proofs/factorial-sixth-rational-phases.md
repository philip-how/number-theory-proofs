# Individual square hits at factorial sixths with a rational phase

*AI-assisted proof note, December 2026. This controls actual square hits with restricted phases, not generic squarefreeness of a fixed factorial translate.*

Fix a nonzero integer \(c\) and integer offset \(s\). Let \(p=6h+1>3\) be prime and \(n=h+s\). Set \(R=H_n-W_p\bmod p\), where \(H_n=\sum_{i=1}^n1/i\bmod p\) and \(W_p=((p-1)!+1)/p\). If a rational \(a/b\), in lowest terms with \(b>0\) and \(p\nmid b\), represents \(R\), write \(H=\max(2,|a|,b)\). We prove:

1. For \(p\equiv1\bmod12\), any \(p^2\mid n!+c\) requires \(H\gg_{c,s}(\log p)^{1/25600}\) for **every** representative. In particular, each fixed rational phase allows only finitely many primes in this class.
2. For \(p\in[X,2X]\) in that class, the count with some representative \(|a|\le X^\rho,\ b\le X^\delta\) is \(O_{c,s,\epsilon}(X^{\rho+2\delta+\epsilon})\) for \(0\le\rho,\delta\le1\). For \(p\equiv7\bmod12\) the same bound holds with an additional \(O_{c,s}(\sqrt X)\) from an explicit possible exception.

## Two norm equations at an individual hit

Write \(4p=L^2+27M^2\), with the cubic Jacobi trace convention \(L\equiv1\bmod3\), and let \(\sigma=(-1)^{h+1}\). Neither \(L\) nor \(M\) is zero when \(p>3\). Let \(C_s\) be the nominal factorial transfer from \(h\) to \(h+s\), replacing \(h+i\) by \((6i-1)/6\), using reciprocal products if \(s<0\). Write \(-c/C_s=u/v\) in lowest terms with \(v>0\), and set \(A=u^6,\ B=v^6\). For all sufficiently large \(p\), no denominator or fixed nonzero numerator used here is divisible by \(p\).

The [sixth-anchor congruence](factorial-jacobi-anchor-square-gates.md) at \(h\), together with the expansion of the transfer quotient \(n!/(h!C_s)\equiv1+(p/6)(H_n-H_h)\bmod p^2\), gives at an actual hit
\[
 A L^4\equiv\sigma B(1+p(R+4/L^2))\pmod{p^2}.
\]
Indeed the sixth power of the transfer quotient contributes \(p(H_n-H_h)\); inserting \(n!\equiv-c\bmod p^2\) leaves the stated normalized digit. Put \(K=(A L^4-\sigma B)/p\), so \(K\equiv\sigma B R+4A L^2\bmod p\). For \(R\equiv a/b\) this shows that
\[
 j=(27bA(LM)^2+\sigma b B+\sigma a Bp)/p^2
\]
is integral, using \(27M^2=4p-L^2\). Equivalently,
\[
 \begin{aligned}
 27bA(LM)^2&=jp^2-\sigma aBp-\sigma bB,\\
 bA(L^2-27M^2)^2&=(16bA-4j)p^2+4\sigma aBp+4\sigma bB.
 \end{aligned}
\]
These equations involve one actual contact; no reflected companion is assumed.

For \(j\ne0\), completing the square in the first gives
\[
 (2jp-\sigma aB)^2-108jbA(LM)^2=a^2B^2+4\sigma j bB.
\]
Its right side cannot vanish at a hit. If \(\sigma=+1\), a zero requires \(j<0\) and then the left side is positive. If \(\sigma=-1\), a zero gives \(108jbA=27a^2AB\), nonsquare because \(AB\) is a sixth power, again impossible since \(LM\ne0\). For \(j=0\), completion in the second equation gives
\[
 (8bAp+\sigma aB)^2-(2bA(L^2-27M^2))^2=a^2B^2-16\sigma b^2AB .
\]
A zero on its right requires \(\sigma=+1\) and \(|a|/b=4|u/v|^3\). The definition of \(j\) forces \(a<0\). The norm factors then show \(\min(L^2,27M^2)=|u/v|^{-3}\), for large \(p\). This forces one fixed trace or ordinate and accounts for \(O_{c,s}(\sqrt X)\) primes.

All other norm equations have at most \(O_\epsilon(X^\epsilon)\) possibilities per \((a,b,j)\) when coefficients and variables are polynomially bounded. In the nonsquare case use the ideal factorization of the nonzero right side in the maximal quadratic order: the number of principal ideals is at most divisor-function size, and the unit orbit of a generator has \(O(\log X)\) possible representatives at polynomially bounded height (real quadratic fundamental units are bounded away from one). The negative-discriminant case has finitely many units uniformly, and the nonzero square-discriminant case is ordinary integer factorization. In the parameter ranges of assertion 2, the definition of \(j\) gives \(j=O_{c,s}(b+1)\). Summing over \((a,b,j)\) proves the count.

## Effective exclusion of fixed rational phases at even sixths

Now let \(\sigma=-1\). If \(p\) is at most a fixed multiple of \(H+1\), the desired logarithmic lower bound is immediate. Otherwise \(0\le j\le4bA\); this follows from \(0\le27(LM)^2\le4p^2\) and \((|a|Bp+bB)/p^2<1\). Define
\[
 Q_1(P)=jP^2+aBP+bB,\qquad Q_2(P)=(16bA-4j)P^2-4aBP-4bB .
\]
Then \(3Q_1(p)Q_2(p)=[9bA\, LM(L^2-27M^2)]^2\). The polynomials are coprime because \(4Q_1+Q_2=16bAP^2\) and neither vanishes at zero. The completed norm excludes any double root of \(Q_1\) when quadratic, and the discriminant of a quadratic \(Q_2\) is positive. The product has degree 3 or 4: at an endpoint \(j=0\) or \(4bA\), the only possible degree drop would have \(a=0\). Then \(j=0\) would force \(27A(LM)^2=B\), impossible since \(B/A\) is a square, and \(j=4bA\) gives \(Q_2(p)<0\).

Thus \(p\) is an integral coordinate on a squarefree cubic or quartic with coefficient size \(O_{c,s}(H^2)\). Over \(\mathbb Q\) with integral coordinates, [Bérczes–Evertse–Győry, Theorem 2.2](https://arxiv.org/pdf/1301.7168) gives \(\log p\ll_{c,s}H^{25600}\) (the coefficient-height exponent is at most \(50\cdot4^4\) before substituting \(O_{c,s}(H^2)\)). This proves assertion 1, without a conjecture on how actual phases are distributed.

## Stronger effective height from simultaneous quadratic norms

In the even-sixth class the following sharper estimates hold:
\[
 H\gg_{c,s}\frac{(\log p)^{1/3}}{(\log\log p)^{4/3}},
 \qquad
 H\gg_{c,s}\frac{(\log p)^{2/3}}{(\log\log p)^{8/3}}\quad\text{if } b=1.
\]
It suffices to treat \(H\le\log p\). As before \(0\le j\le4bA\), and at \(j=0\) the split norm gives \(H^2\gg p\) because one of its nonzero factors has size \(\gg p\). Suppose first \(0<j<4bA\) and put \(\kappa=16bA-4j\). The quadratic numbers
\[
 \alpha=2jp+aB+\sqrt{108jbA}|LM|,\qquad
 \beta=\kappa p-2aB+\sqrt{\kappa bA}|L^2-27M^2|
\]
have nonzero norms \(a^2B^2-4jbB\) and \(4a^2B^2+4\kappa bB\), of size \(O_{c,s}(H^2)\). A split radicand gives \(H^2\gg p\) as before. Otherwise
\[
 0<\left|\frac{2j\beta}{\kappa\alpha}-1\right|\ll_{c,s}H/p.
\]
The upper estimate follows by subtracting the conjugates, which have size \(O(H^2/p)\), or directly by expanding the two square roots. Equality is impossible for distinct real quadratic fields because their intersection is rational. In the same field the difference of the normalized rational parts is proportional to \(-16bAaB\); for \(a=0\) the norms have opposite signs, which also excludes equality.

The discriminants of the two quadratic fields are \(O_{c,s}(H^2)\). For a real quadratic field of discriminant \(\Delta\), the class-number formula and the elementary bound \(L(1,\chi_\Delta)\ll\log(2\Delta)\) give a norm-one unit generating the positive norm-one units with logarithm \(O(\sqrt\Delta\log(2\Delta))\). The \(L\)-bound follows by cutting off at \(\Delta\) and summing the remaining periodic character by parts. Balance each generator by a power of its unit so that its logarithmic height is \(O_{c,s}(H\log(2H))\), using its nonzero norm of polynomial size in \(H\). The two unit exponents are \(O_{c,s}(\log p)\). Apply [Matveev’s logarithmic-form bound](https://www.mathnet.ru/eng/im314) to the quotient, in the compositum of degree at most four. Its three factors are the two units and the quotient of the balanced generators times \(2j/\kappa\). Thus \(\log p\ll_{c,s}H^3(\log(2H))^3\log\log(3p)\), proving the first estimate in the interior. When \(b=1\), the discriminants are fixed within a finite menu, so the same bound gives \(\log p\ll_{c,s}\log(2H)\log\log(3p)\), stronger than either estimate here.

At \(j=4bA\), necessarily \(t=-a>0\). Put \(X=|u|^3|L^2-27M^2|/(2|v|^3)\), and choose \(\gamma=\pm|v/u|^3\) to recover the signed trace. The second equation and the trace identity now give
\[
 X^2+1=tp/b,\qquad
 tL^2=2bX^2+\gamma tX+2b,\qquad
 27tM^2=2bX^2-\gamma tX+2b .
\]
Consequently \(4bX+\gamma t+\sqrt{8bt}|L|\) and \(4bX-\gamma t+\sqrt{216bt}|M|\) have equal norms \(\gamma^2 t^2-16b^2\). This common norm is nonzero: if it vanished, \(tL^2\) and \(27tM^2\) would be \(2b(X+1)^2\) and \(2b(X-1)^2\) in some order, whose ratio cannot be 27 times a nonzero rational square. Fixed denominators can be cleared in both generators. A split field again gives a polynomial height bound by factoring the norm and noting \(X^2+1\ge p/H\). Otherwise the fields are distinct, since the radicands have ratio 27, and the quotient differs from 1 by a nonzero \(O_{c,s}(t/(bX))\). With \(H\le\log p\) one has \(\log X\asymp\log p\). Both discriminants are \(O_{c,s}(bt)\), so the same balancing and Matveev estimate gives the first claimed bound, or \(\log p\ll_{c,s}H^{3/2}(\log(2H))^3\log\log(3p)\) when \(b=1\). Rearrangement proves the second estimate.

## Polynomial phase barriers at fixed denominator

Fix the denominator \(b\) of the rational phase. For any \(\eta>0\), all sufficiently large even-sixth witnesses in a branch \(0\le j<4bA\) satisfy
\[
 |a|>p^{1/5-\eta}.
\]
At the upper endpoint \(j=4bA\), the phase is negative. For \(b=1\), the positive integer \(t=-a\) has no prime factor \(3\bmod4\), and for every fixed squarefree kernel \(D\) of \(t\) one has \(t>p^{1/9-\eta}\) for all sufficiently large such witnesses. The cutoff is not asserted effective in the cases using the Subspace Theorem, or uniform in \(D\).

To prove the first assertion fix \(j\), which lies in the finitely many indicated branches whenever \(|a|\le p^{1/5-\eta}\). The split case \(j=0\) is immediate from its norm equation. For \(0<j<4bA\), write \(W=|LM|\), \(Y=|L^2-27M^2|\), and \(\kappa=16bA-4j\). The four independent linear forms on \((p,a,W,Y)\)
\[
 2jp+aB-\sqrt{108jbA}\,W,\quad
 \kappa p-2aB-\sqrt{\kappa bA}\,Y,\quad p,\quad a
\]
have product in absolute value \(O((1+|a|)^5/p)\), by the two norms. The integer phase numerator \(a=0\) is already excluded for large \(p\) by the fixed phase theorem, and split radicands give \(|a|\gg\sqrt p\) by the same norm argument. For the remaining cases the [Subspace Theorem](https://link.springer.com/book/10.1007/978-3-540-38645-2), applied to these fixed forms and integral vectors of height \(\asymp p\), places any putative infinite sequence with \(|a|\le p^{1/5-\eta}\) in finitely many proper rational subspaces.

If the two real quadratic fields are distinct, divide a nonzero rational relation by \(p\) along a subsequence in one subspace. The leading slopes of \(W\) and \(Y\) belong to the two fields respectively and are irrational; together with 1 they are linearly independent over \(\mathbb Q\). The relation must therefore be supported on \(a\), which is nonzero. In the same-field case the two leading slopes have rational ratio. Choose nonzero integers \(m_1,m_2\) of opposite signs cancelling them in \(m_1 W+m_2 Y\). The expansions yield \(m_1W+m_2Y=\xi a+O((1+a^2)/p)\), with \(\xi\) a nonzero quadratic irrational: the slopes of \(a\) in the two expansions are \(B/\sqrt{108jbA}\) and \(-2B/\sqrt{\kappa bA}\). The elementary quadratic irrational approximation bound \(\|a\xi\|\gg 1/|a|\) thus gives \(|a|\gg p^{1/3}\). This proves the claim in all interior branches.

For the upper endpoint with \(b=1\), the quantity \(X\) in the previous section is an integer: \(X\) is rational with \(X^2=tp-1\in\mathbb Z\). The identity \(X^2+1=tp\) immediately excludes a prime \(3\bmod4\) dividing \(t\). Fix \(D\) and write \(t=Dq^2\), \(U=q|L|\), \(V=q|M|\), fixing the sign of \(\gamma\) on a subsequence if needed. On the integral vector \((X,t,U,V)\) use the independent forms
\[
 X+\gamma t/4-\sqrt{D/2}\,U,\qquad
 X-\gamma t/4-\sqrt{27D/2}\,V,\qquad X,\qquad t.
\]
Their product has size \(O(t^5/X)\), by the same two completed norms. If \(t\le p^{1/9-\eta}\), then \(X\asymp\sqrt{tp}\), \(t^5/X\ll p^{-9\eta/2}\), and the vector has height \(\asymp X\). For nonsplit radicals the Subspace Theorem applies, with the two quadratic fields distinct since their radicands have ratio 27. Dividing a fixed exceptional rational relation by \(X\) gives coefficients zero on \(X,U,V\) from independence of \(1,\sqrt{2/D},\sqrt{2/(27D)}\), leaving the impossible relation \(t=0\). If either radical is split, its completed norm gives \(X\ll_{c,s,D} t^2\), hence \(t\gg_{c,s,D}p^{1/3}\). This proves the squareclass-specific endpoint barrier. A phase with a changing squareclass is not covered by this last polynomial bound.
