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

## Polynomial phase barriers in fixed-ratio branches

At an even-sixth witness in a fixed interior ratio \(j/b=\lambda\in(0,4A)\), for every \(\eta>0\) one has \(H>p^{1/3-\eta}\) for all sufficiently large \(p\). The endpoint \(j=0\) already gives \(H\gg\sqrt p\). At \(j=4bA\), the reduced denominator is a square dividing \(v^6\), and the positive numerator \(t=-a\) has no prime factor \(3\bmod4\). For each fixed squarefree kernel of \(t\), the top branch satisfies \(t>p^{1/5-\eta}\) for sufficiently large \(p\). The cutoffs using the Subspace Theorem are not asserted effective or uniform in the fixed ratios or squareclasses.

For the interior, the exact equation gives \(jp\equiv-aB\bmod b\). Hence \(\gcd(j,b)\mid B\), since \((a,b)=1\). In a fixed reduced ratio \(\lambda=f/g\) this implies \(b/g\mid B\), so there are only finitely many denominators and we may fix one along a subsequence. Put \(P=bp,\ \kappa_0=16A-4\lambda,\ W=b|LM|,\ Y=b|L^2-27M^2|\). On \((P,a,W,Y)\) write
\[
 f=2\lambda P+aB-\sqrt{108\lambda A}\,W,\qquad
 g=\kappa_0P-2aB-\sqrt{\kappa_0 A}\,Y .
\]
The two quadratic identities give the respective norms \(B^2a^2-4\lambda b^2B\) and \(4B^2a^2+4\kappa_0 b^2B\), with \(f,g\) the small factors. A split norm already gives \(H^2\gg P\). Otherwise, for \(H=o(P)\),
\[
 f=\frac{B^2a^2-4\lambda b^2B}{4\lambda P}+O(H^3/P^2),\qquad
 g=\frac{4B^2a^2+4\kappa_0 b^2B}{2\kappa_0P}+O(H^3/P^2).
\]
The form \(8\lambda f-\kappa_0 g\) cancels the \(a^2/P\) term, and \(2f+g\) cancels the \(b^2/P\) term. The product of these two forms with \(P\) and \(a\) has absolute value
\[
 O\left(\frac{b|a|^3}{p}+\frac{H^6}{b^2p^2}+\frac{H^7}{b^3p^3}\right).
\]
If \(H\le p^{1/3-\eta}\), the product is bounded by a strictly negative power of the vector height \(\asymp P\). The four forms are independent. The [Subspace Theorem](https://link.springer.com/book/10.1007/978-3-540-38645-2) puts these vectors into finitely many proper rational subspaces. When the two quadratic fields are distinct, divide a fixed exceptional relation by \(P\). The leading slopes of \(W/P\) and \(Y/P\) are fixed irrational elements of the two distinct fields; with 1 they are linearly independent over \(\mathbb Q\). The relation would then force \(a=0\), already ruled out for large \(p\) (the reduced representative of zero has \(b=1\)). If the fields coincide, take a fixed integer combination of \(W,Y\) cancelling their leading slopes. Their next coefficients, \(B/\sqrt{108\lambda A}\) and \(-2B/\sqrt{\kappa_0 A}\), have opposite signs. The combination therefore differs from \(\xi a\), for a nonzero quadratic irrational \(\xi\), by \(O(H^2/P)\). The elementary inequality \(\|a\xi\|\gg1/|a|\) gives \(H^3\gg P\). This also suffices.

For the top branch, use \(X\) and \(\gamma\) from the previous section. Since \(Y_0=L^2-27M^2\) is even, the reduced denominator \(d>0\) of \(X=|u|^3|Y_0|/(2|v|^3)\) divides \(|v|^3\). If \(X=w/d\) in lowest terms, then \(X^2+1\) has reduced denominator \(d^2\). Since \(X^2+1=tp/b\), \(p\nmid b\), and \((t,b)=1\), this proves \(b=d^2\) and \(w^2+d^2=tp\). A prime \(3\bmod4\) dividing \(t\) would divide both \(w\) and \(d\), impossible.

Fix the squarefree kernel \(D\) of \(t\). Since \(b\) is a square, write \(bt=Dq^2\) and use \(U=q|L|,\ V=q|M|\), \(Q=bX\in\mathbb Z\). Pass to a fixed choice of \(b,\gamma\) if an infinite sequence is alleged. The linear forms
\[
 f_0=4Q+\gamma t-\sqrt{8D}\,U,\qquad
 g_0=4Q-\gamma t-\sqrt{216D}\,V
\]
have equal norm \(C=\gamma^2t^2-16b^2\ne0\). Both small forms are \(O(t^2/Q)\), and their conjugate denominators are \(8Q+2\gamma t-f_0\) and \(8Q-2\gamma t-g_0\). Their difference is \(O(t)\) in the range of interest, so \(f_0-g_0=O(t^3/Q^2)\). The four independent forms \(f_0,f_0-g_0,Q,t\) now have product \(O(t^6/Q^2)=O(t^5/p)\). If \(t\le p^{1/5-\eta}\), apply the Subspace Theorem to \((Q,t,U,V)\) of height \(\asymp Q\). The two nonsplit fields are distinct, since the radicands have ratio 27. The leading slopes of \(U/Q,V/Q\) belong to the respective distinct fields, and the same rational-relation argument forces \(t=0\), impossible. A split radicand instead gives \(Q\ll t^2\), hence \(t\gg p^{1/3}\). This proves the final claim without asserting anything about moving endpoint squareclasses.

## The possible endpoint numerators form a sparse set

Uniformly over the moving squareclasses, the number of positive integers \(t\le T\) that can occur at \(j=4bA\) in the even-sixth class, for the fixed shift \(c\) and offset \(s\), is
\[
 O_{c,s}\!\left(\frac{T}{(\log(2T))^\delta}\right),\quad
 \delta=\frac12+\sum_{\epsilon=\pm1}
 \left(1-\frac{1}{[\mathbb Q(\sqrt{\epsilon 2/\gamma},\sqrt{\epsilon 6/\gamma}):\mathbb Q]}\right).
\]
Here \(\gamma=\pm|v/u|^3\); the sum does not depend on the sign choice. In particular \(\delta\ge7/4\), and \(\delta=2\) at the exact anchor for \(c=\pm1\). This counts allowed **phase numerators**, not primes exhibiting a phase.

To see this, fix one of the finitely many possible \(b\)'s. At an endpoint the two norm representations of \(C=\gamma^2t^2-16b^2\ne0\) are over \(\mathbb Q(\sqrt{8bt})\) and \(\mathbb Q(\sqrt{216bt})\), allowing the split case as well. Away from the fixed primes needed to clear denominators, if a prime \(\ell\) is inert in either norm field then its valuation in \(C\) must be even. If \(\gamma t\equiv\epsilon 4b\bmod\ell\), the two characters of the radicands become exactly those of \(\epsilon 2/\gamma,\epsilon 6/\gamma\). Whenever either is \(-1\), the \(\ell-1\) lifts of this root modulo \(\ell^2\) having valuation exactly one in \(C\) are forbidden. The two signed roots are distinct and nonzero. At the zero root, when \(\ell\equiv3\bmod4\), all \(\ell\) lifts are forbidden by \(w^2+d^2=tp\) and coprimality of \(w,d\).

For \(\ell\) outside the fixed exceptions let \(r_\ell\) be the number of these forbidden classes modulo \(\ell^2\), and \(g_\ell=r_\ell/\ell^2\). Thus \(r_\ell\le3\ell\). The prime number theorem in fixed residue classes (equivalently Mertens' theorem in those classes) gives
\[
 \sum_{\ell\le z}g_\ell=\delta\log\log z+O_{c,s}(1).
\]
Indeed each pair of characters has simultaneous positive density the reciprocal of the corresponding field degree. The radicands have ratio 3, so each degree is 2 or 4. Degree 2 holds only when one of its radicands is already a rational square; this cannot happen for both signs, since the positive and negative radicands have opposite signs as real numbers. At \(c=\pm1,s=0\), the two degrees are both 4.

For completeness, the Selberg upper-bound sieve here requires no level-of-distribution result. For squarefree \(d\), the intersection of the forbidden sets has \(r_d=\prod_{\ell\mid d}r_\ell\) classes modulo \(d^2\), so its count in \([1,T]\) is \(Tg_d+O(r_d)\), with \(g_d=\prod g_\ell\). Omit any primes with \(g_\ell=0\). Let \(h_d=\prod_{\ell\mid d}g_\ell/(1-g_\ell)\) and \(G(Z)=\sum_{d\le Z}h_d\), over squarefree \(d\) supported on eligible primes up to \(Z\). Squaring the usual Selberg divisor sum with \(\lambda_1=1\) gives the bound \(T/G(Z)+O(\sum_{d\le Z^2}3^{\omega(d)}r_d)\). In this normalization the quadratic main form diagonalizes as \(\sum_h h_h^{-1}(\sum_{d:h\mid d}\lambda_dg_d)^2\). Taking the inner sums to be \(\mu(h)h_h/G(Z)\) attains \(1/G(Z)\); by Möbius inversion \(|\lambda_d|\le1\), using \(\sum_{k\mid d}h_k=\prod_{\ell\mid d}(1-g_\ell)^{-1}\). This also gives the stated error by grouping pairs of weights by their least common multiple.

To lower-bound \(G(Z)\), restrict to primes \(\ell\le Z^\theta\) for a small fixed \(\theta>0\). The unrestricted product of their local \(h\)-weights has size \(\asymp(\log Z)^\delta\). Under its normalized weights, \(\log d\) has expectation \(\sum_{\ell\le Z^\theta}g_\ell\log\ell\le C\theta\log Z\), so at least half the weight has \(d\le Z\) if \(\theta\) is small. The sieve error is \(O_\varepsilon(Z^{4+\varepsilon})\), since \(r_d\le 3^{\omega(d)}d\). Taking \(Z=T^{1/10}\) proves the claimed bound. Summing over the finite set of denominators concludes the count.

### An upper-bound sieve for translated phases in all even branches

A weaker sparsity result holds for every even-sixth phase, without assuming a short representative or an endpoint branch. Choose the integer representative \(a_0\in[0,p-1]\), then replace it by \(a=a_0+mp\) for a sufficiently large fixed positive integer \(m\) depending on \(c,s\). For \(p\in[X,2X]\), the resulting actual contact phases \(a\) lie in a set of \(O_{c,s}(X/\log(2X))\) integers. This claim is about their arithmetic support; it does not say that the original canonical phases are uniformly distributed.

Here \(b=1\). From the defining equation for \(j\) and \(0\le27A(LM)^2\le4Ap^2\), the possible \(j\)'s lie in a fixed width interval near \(-mB\). Choose \(m\) so that \(j<0\) and none of the possible \(\kappa=16A-4j\) is a square. This is possible because \(4A-j\) is in a bounded-width interval translated by \(mB\), and the gaps between consecutive squares grow without bound.

For each fixed \(j\) in this menu the two norms represent \(B^2a^2-4jB\) from the imaginary field \(\mathbb Q(\sqrt{3j})\), and \(4B^2a^2+4\kappa B\) from the real field \(\mathbb Q(\sqrt\kappa)\). Discard the finitely many ramified primes and those dividing the fixed coefficients. The first polynomial has two simple roots at primes with \((j/\ell)=1,\ (3j/\ell)=-1\), a set of density \(1/4\) since both negative radicands are nonsquares and their ratio is 3. The second has two simple roots at primes with \((-\kappa/\ell)=1,\ (\kappa/\ell)=-1\), again of density \(1/4\) since the positive \(\kappa\) is nonsquare and the ratio is \(-1\). At each root, the \(\ell-1\) lifts giving exact valuation one are impossible for the corresponding norm. If both tests apply at a prime, their roots are disjoint because \(4j+\kappa=16A\). Consequently the local sum has dimension \(2(1/4)+2(1/4)=1\). The same elementary Selberg argument above, now with at most \(4\ell\) forbidden classes modulo \(\ell^2\), gives the claimed \(O(X/\log(2X))\) support bound after summing over the fixed \(j\)-menu.

## Counting short rational phases by angular packing

For a fixed shift and offset, the count of actual square contacts at primes \(p\in[X,2X]\) with some phase representative \(|a|\le H,\ b\le Q\) is
\[
 O_{c,s,\varepsilon}\bigl(Q^2+HQ+H X^\varepsilon\bigr)
\]
at even sixths, and the same bound plus \(O_{c,s}(\sqrt X)\) at odd sixths. Here \(1\le H\le c_{c,s}X\) for a small enough constant, and \(1\le Q\le X\). This improves the earlier bound involving \(HQ^2\) in growing-denominator ranges; the two bounds and the original tame estimate can be combined by taking their minimum.

Write \(L=2\sqrt p\cos\phi,\ \sqrt{27}M=2\sqrt p\sin\phi\), taking absolute values to arrange \(0\le\phi\le\pi/2\). The first exact phase equation implies
\[
 \left|4A\sin^2(2\phi)-\frac jb\right|
 \le \frac{BH}{bX}+\frac{B}{X^2}
 \le \frac1{2b}
\]
for large \(X\) under the stated assumptions. Thus only \(0\le j\le4Ab\) are possible. For \(0<j<4Ab\), the allowed \(\phi\)'s lie in at most two intervals, of total length
\[
 O\left(\frac{BH/X+bB/X^2}{\sqrt{j(4Ab-j)}}\right).
\]
This follows by integrating the reciprocal derivative on either side of \(\pi/4\); the distance in the \(\theta=4A\sin^2(2\phi)\) coordinate from either endpoint stays at least half its value at \(j/b\). The corresponding two-dimensional norm angles from distinct primes are separated by \(\gg1/X\), because the wedge of \((|L|,\sqrt{27}|M|)\) and the second such vector is a nonzero multiple of \(\sqrt{27}\). A zero wedge would make the rational ratio of the lengths a square root of a ratio of distinct primes. Since \(\sum_{j=1}^{4Ab-1}[j(4Ab-j)]^{-1/2}=O(1)\), summing the interval lengths and the one-point-per-interval error bounds the number for one \(b\) by \(O_{c,s}(H+b)\). Sum this over \(b\le Q\).

For the endpoint ratios, \(b\mid B\) by the exact congruence \(jp\equiv\sigma aB\bmod b\). There are only finitely many possible \(b\)'s. For each \(a,b\) the nondegenerate norm argument of the first section gives \(O_{c,s,\varepsilon}(X^\varepsilon)\) primes; the odd-sixth exceptional branch costs \(O_{c,s}(\sqrt X)\) in total. This completes the bound for both signs \(\sigma\).
