# Complete factorial prime-exclusion intervals at rational anchors

*AI-assisted proof note. The exclusions below are unconditional for the indicated prime. Other primes may still divide the shifted factorial, and the fixed-shift squarefree question in [Erdős #1102](https://www.erdosproblems.com/1102) remains open.*

**Theorem.** Fix \(0<\delta<1\). For every sufficiently large \(X\) and every integer \(2\le D\le(\log X)^{1-\delta}\), there are \(X^{1-o(1)}\) primes \(p\in(X,2X]\) with the following simultaneous property. Around every interior reduced rational anchor
\[
 n_0=\lfloor ap/e\rfloor,\qquad 0<a<e,\quad (a,e)=1,\quad e\le D,
\]
there is a full interval of consecutive integer rows on **each** side of \(n_0\), both of length \(\gg_\delta \log X/D\) and at distance \(O_\delta(\log X/D)\) from \(n_0\), in which
\[
                         p\nmid n!+c
 \qquad\text{for every integer }0<|c|<\kappa_\delta\log X/D.
\]
The prime can also be required to lie in any fixed reduced residue class modulo a fixed integer; the constants may then depend on the modulus. The clean intervals need not contain the anchor itself.

The earlier [digit-distribution tests](factorial-simultaneous-digital-residue-corridors.md) exclude a large fraction of offsets in their windows. Here the choice of a large distinguished prime creates *contiguous* full intervals, without knowing the factorial character at the anchor. The [quarter and twelfth character corridors](factorial-inert-quarter-corridors.md) give full exclusions at particular anchors by different sign arguments.

## 1. Select primes with several independent character patterns

Choose a fixed integer \(k\) with \(k\delta>1-\delta\), distinct fixed odd primes \(\ell_1,\ldots,\ell_k\), and set \(K=\mathbb Q(\zeta_{\ell_1\cdots\ell_k})\). When prescribing a separate progression of modulus \(M\), choose all \(\ell_i\) coprime to \(M\). Put \(R=\kappa\log X/D\) for a sufficiently small positive constant \(\kappa\). Choose distinct primes \(r_i\in[R,2R]\), possible by the prime number theorem because \(R\to\infty\) uniformly. They satisfy \(\prod_i r_i>D\) by the strict inequality on \(k\). Put \(B=20DR\), rounding up.

For each \(i\) adjoin to \(K\) the \(\ell_i\)-th roots of the rational primes \(q\le B\). Their classes are independent modulo \(\ell_i\)-th powers in \(K^\times\). In fact, if a positive rational product \(u\) of the \(q\)'s has one prime valuation not divisible by \(\ell_i\), then a real \(\ell_i\)-th root of \(u\) generates a field of degree \(\ell_i\): any ramification index at that prime in the root field must be a multiple of \(\ell_i\). This real field is not normal over \(\mathbb Q\), so it cannot be a subfield of the abelian field \(K\). As \(K\) contains the roots of unity, it cannot contain any other branch either. Thus each primary Galois group over \(K\) is \(C_{\ell_i}^{\pi(B)}\). The extensions of distinct prime-power degrees are linearly disjoint over \(K\).

In the compositum \(L\), prescribe one automorphism over \(K\) that is trivial on every \(q^{1/\ell_i}\) except \(r_i^{1/\ell_i}\), on which it acts nontrivially, for each \(i\). A degree-one prime ideal of \(K\) with this Frobenius gives a rational prime \(p\) and characters \(\chi_i\) of order \(\ell_i\) on \(\mathbb F_p^\times\) such that
\[
 \chi_i(q)=1\ (q\le B,\ q\ne r_i),\qquad
 \chi_i(r_i)\text{ is primitive},\qquad \chi_i(-1)=1.
\]
If a fixed progression \(p\bmod M\) is requested, adjoin \(\zeta_M\). The maximal abelian subextension of the original \(L/\mathbb Q\) is \(K\): conjugation acts on each primary kernel by the cyclotomic scalar, and a scalar different from one makes the corresponding commutators cover that whole primary kernel. Thus the original \(L\) and \(K(\zeta_M)\) intersect in \(K\). Since the moduli are coprime, the requested reduced residue class is compatible with the chosen Frobenius.

For the prime count use [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823) over the fixed field \(K\), with the whole abelian group over \(K\). At primes outside the fixed set above the \(\ell_i\), the conductor has exponent at most one by tameness. At a prime over an \(\ell_i\), the local conductor exponent is bounded uniformly: sufficiently deep units in the fixed local field are powers for each of the fixed prime orders, by the local logarithm, so bounded-exponent characters are trivial on those units. The conductor norms \(Q\) in the theorem therefore satisfy \(\log Q=O_{K,M}(B)\); the fixed progression adds only a fixed factor. Also \(\log[L:K]=O_{K,M}(B/\log B)=o(\log X)\). All real characters factor through the fixed cyclotomic part (or are trivial in the absence of a progression), since the Kummer groups have odd order. Their possible exceptional-zero contribution is negligible for large \(X\). With \(\kappa\) small enough the relative errors in the theorem at \(X\) and \(2X\) are each less than \(1/20\), so subtraction gives \(\gg X/([L:K]\log X)\) prime ideals in the required dyad. Removing higher-degree ideals costs \(O_K(\sqrt X)\); any rational prime is counted at most \([K:\mathbb Q]\) times. This gives \(X^{1-o(1)}\) rational primes, since \(K\) is fixed.

## 2. Consecutive clean intervals

Fix one of these primes and one reduced anchor. Some \(r=r_i\) does not divide \(e\), because \(\prod_i r_i>D\). Put \(\rho=ap-en_0\), so \(1\le\rho<e\). The step at offset \(j\) contributes
\[
                   n_0+j\equiv(ej-\rho)/e\pmod p.
\]
Throughout \(|j|\le 8r\) these are physical steps with nonzero numerators of absolute value at most \(B\). Since \(r\nmid e\), the denominator and all factors except \(r\) have character one. Let \(j_0\in[0,r-1]\) solve \(ej_0\equiv\rho\bmod r\). At all other steps the character does not change. Hence on every aligned block
\[
 I_t=\{j_0+tr,\ldots,j_0+(t+1)r-1\}
\]
the factorial character is constant.

Use the seven blocks \(t=-8,\ldots,-2\) on the left of the anchor, and the seven \(t=0,\ldots,6\) on the right. At the six internal boundaries of each group, the numbers \((ej-\rho)/r\) form a progression of difference \(e\). At most one is divisible by \(r\), since \(r>6\). Thus at least three consecutive boundaries have numerator valuation exactly one at \(r\). Across those boundaries the four block colors advance by the same nontrivial \(\ell_i\)-th root. From four consecutive colors of a cycle of odd length at least three, there are always two adjacent blocks avoiding the color \(1\). They form a full clean interval of length \(2r\). Every signed nonzero integer \(|c|<R\) has \(\chi_i(-c)=1\): none of its prime factors is the active radix and all are within the prescribed range. Therefore neither clean interval can contain \(p\mid(n_0+j)!+c\) for any such shift.

All arguments are simultaneous for every reduced anchor, because the prime-factor prescriptions depend only on \(B\), not on \(a/e\) or its remainder. In particular the denominators need not split in their own cyclotomic field.

## Fixed polynomial shifts

A variant covers any fixed finite menu of nonzero integer polynomials of degrees at most \(d\ge1\). For any \(0<\delta<1/d\), the same conclusion about a full clean interval on each side holds for every reduced denominator \(e\le D\le(\log X)^{1/d-\delta}\), with length and distance on the scale \((\log X)^{1/d}/D\), simultaneously for the shifts \(+P(n)\) and \(-P(n)\) in the menu.

Indeed take \(R=\kappa(\log X)^{1/d}/D\), select \(k\delta>1/d-\delta\), and enlarge the radicand cutoff to \(B\asymp_{\mathrm{menu}}(DR)^d\) with a large enough fixed multiplier. The integer \(e^{\deg P}P(j-\rho/e)\), representing the cleared target at the actual row, lies within this cutoff in absolute value. At the active radix \(r\) its leading coefficient is a unit for sufficiently large \(X\), so it has at most \(\deg P\) zero classes modulo \(r\). A clean \(2r\)-band encounters at most \(2\sum_P\deg P\) punctures from these classes over the menu. The remaining portion has a consecutive subinterval of length \(\gg_{\mathrm{menu}}r\); there all nonzero target numerators are radix-free and have character \(1\). If the target vanishes modulo \(p\), divisibility is already impossible because the factorial is a unit. The conductor and prime-count argument is unchanged with this \(B\).

## A chosen moving anchor of subpolynomial denominator

The simultaneous theorem above reaches all denominators below a power of \(\log X\). For **one chosen anchor** the denominator can be much larger. Let \(e=e(X)\ge2\) with \(\log e=o(\log X)\); allow any reduced \(a/e\) and any reduced residue \(b\bmod e\) compatible with \(p\equiv1\bmod\ell\), for one fixed prime \(\ell\ge5\). Fix a finite menu of integer polynomials, allowing both signs. Put
\[
 H=\left\lfloor\frac{\kappa\log X}{\log(e\log X)}\right\rfloor .
\]
There are \(X^{1-o(1)}\) primes \(p\in(X,2X]\), \(p\equiv b\bmod e\), for which the two sides of \(n_0=\lfloor ap/e\rfloor\) each contain a clean interval of length \(\gg H\) within \(O(H)\) of \(n_0\), simultaneously for the menu. A clean interval here again means exclusion of the **selected** prime. No condition on the factorization of \(e\) is required.

Fix the remainder \(\rho=ab\bmod e\) in \(\{1,\dots,e-1\}\) and write \(A_j=e j-\rho\). We prescribe character values at the primes dividing \(e\), the nonzero \(|A_j|\) for \(|j|\le10H\), and the nonzero cleared target polynomials in the same offsets. Their total log product is
\(O(H\log(eH)+\log e)\), with a constant depending on the menu. Hence the log conductor norm over the fixed field \(K=\mathbb Q(\zeta_\ell)\) is \(O(\kappa\log X+o(\log X))\); the number of distinct listed primes is \(O(\log X/\log\log X)\), by the lower bound for the product of the first \(k\) primes. The Kummer independence and cyclotomic intersection checks in §1 are unchanged. The extra cyclotomic field for \(p\bmod e\) has degree \(X^{o(1)}\), and all real Hecke characters factor through it. A possible exceptional real zero has \(1-\beta=X^{-o(1)}\) as a lower bound by the fixed-base-field Siegel bound (its conductor norm is \(e^{O_\ell(1)}\)). In the suppressing case the derivative of the corrected main term \(\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\) is \((1-x^{\beta-1})/\log x\). Its dyadic increment is a fixed positive fraction of the cumulative corrected term at \(2X\); the factor \(1-X^{\beta-1}\) is \(X^{-o(1)}\). Thus taking a sufficiently small fixed relative error in Thorner–Zaman at both endpoints still gives the stated \(X^{1-o(1)}\) primes, after removing the higher-degree prime ideals.

It remains to arrange jumps at well-separated places. If \(e\le \exp(c_0\sqrt{\log X})\) with \(c_0>0\) sufficiently small in terms of \(\kappa\), the prime product in \([H,2H]\) has logarithm \((1+o(1))H>\log e\). Pick a radix prime there not dividing \(e\), prescribe its character nontrivially and all other listed primes trivially. The seven-block argument above, with \(\ell\) in place of \(3\), gives clean intervals after removing a bounded number of roots of the target polynomials modulo the radix.

For larger \(e\), use four switching zones of length \(H\), separated by at least \(2H\), two on each side, for instance beginning at \(-8H,-4H,3H,7H\). In each zone almost every step \(A_j\) has some prime \(r>30H\) with \(v_r(A_j)\not\equiv0\pmod\ell\). Here is the reason. Since \((e,\rho)=1\), each prime \(q\nmid e\) divides at most \(H/q+1\) of the terms in a zone, and a prime dividing \(e\) divides none. Thus the summed log radical from \(q\le30H\) is \(O(H\log H)\), so on all but \(o(H)\) terms its contribution is \(o(\log e)\). If three of these terms did not have the claimed large prime, then their absolute values, each of size \(\asymp eH\), would have radicals at most \(e^{1/\ell+o(1)}\). For their distinct indices \(j_1<j_2<j_3\), write the positive interpolation relation
\[
 (j_3-j_2)|A_{j_1}|+(j_2-j_1)|A_{j_3}|=(j_3-j_1)|A_{j_2}|.
\]
The absolute values are affine within each zone, and any two share gcd at most \(H\) since their gcd divides the index difference. The common gcd of the displayed summands is at most \(H^3\); the primitive triple has largest entry \(e^{1+o(1)}\) and radical at most \(e^{3/\ell+o(1)}\). This violates the checked classical abc inequality with, for example, exponent \(1+1/4\), since \(\ell\ge5\). The argument uses \(\log H=o(\log e)\), which holds in this larger-denominator case.

Choose such a step in each zone and one large prime \(r_i>30H\) at that step. Each \(r_i\) occurs at only one step of the entire offset range, since \(r_i\nmid e\) and the range has length less than \(r_i\); in particular these primes are distinct. Give \(\chi(r_i)\) the inverse-exponent value that makes the corresponding jump \(\zeta_\ell\), and let every other prescribed prime have character one. There are three consecutive plateaus of length at least \(H\) on each side, with three different colors, so at least two avoid color \(1\). Each target polynomial can acquire a nontrivial color only at a root of its cleared numerator modulo one of the four \(r_i\)'s. These primes exceed the length of the offset range and are coprime to \(e\) and to the fixed leading coefficients for large \(X\), so there are only boundedly many punctures in total. Removing them leaves a full clean subinterval of length \(\gg H\) on each side. This last construction is why a nondividing small radix need not be assumed for a large composite denominator or a prescribed compatible residue class.
