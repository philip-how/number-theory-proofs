# Excess prime multiplicity in actual shifted-factorial divisors

*AI-assisted proof note. This strengthens the repeated-factor estimates in the [composite-divisor bound](factorial-composite-divisor-count.md) for Erdős #1073, and applies to normalized factorial shifts as well. It counts distinct actual divisors, not rows with an isolated square-divisor witness, and does not solve either #1073 or the fixed-translate part of #1102.*

For a positive integer \(u\), let \(E(u)=\Omega(u)-\omega(u)\), so each odd or even prime of exponent \(a\ge1\) contributes \(a-1\). Let \(\mathcal C_n\) be finite integer shift menus with \(|c|\le n^B\) for some fixed \(B\), and assume
\[
 \left|\bigcup_{n\le Y}\mathcal C_n\right|\le Y^{\eta+o(1)}\qquad(\eta\ge0\text{ fixed}).
\]
Omit zero shifted values. Let \(R_r(x)\) count the integers \(u\le x\) with \(E(u)\ge r\) that divide some actual \(n!+c\), \(c\in\mathcal C_n\), with every prime divisor of \(u\) exceeding the witnessing row \(n\). The case of a single fixed unit shift \(+1\) needs no extra roughness assumption, since all its prime divisors exceed \(n\).

Put \(L=\log x\), \(S=\sqrt{L\log L}\), \(A=3/5+\eta\), \(e=r+1\). For each fixed integer \(r\ge1\),
\[
 \boxed{\displaystyle R_r(x)\le
 x\exp[-(\Gamma_{e,\eta}-o(1))S],\qquad
 \Gamma_{e,\eta}=
 \begin{cases}
 e/\sqrt{2(1+A)}, & e\le2+2A,\\[2pt]
 \sqrt{2(e-1-A)}, & e\ge2+2A .
 \end{cases}} \tag{1}
\]
In particular for fixed or subpower-size cumulative menus (\(\eta=0\)), the first two constants are
\[
 \Gamma_{2,0}=\sqrt5/2=1.1180\ldots,\qquad
 \Gamma_{3,0}=3\sqrt5/4=1.6770\ldots .
\]
For \(e\ge4\), \(\Gamma_{e,0}=\sqrt{2(e-8/5)}\). Even when only counting divisors divisible by a single \(q^e\), these sharpen the earlier \(e=2,3\) exponents \(\sqrt{5/6}\) and \(\sqrt{14/5}\). Unlike that earlier estimate, (1) also counts all patterns distributing the repeated factors over several different primes.

There are two additional uniform high-excess estimates:
* If \(r=r(x)\to\infty\) with \(r=o(L/\log L)\), then
\[
 R_r(x)\le x\exp[-(\sqrt2-o(1))\sqrt{rL\log(rL)}]. \tag{2}
\]
* For fixed \(0<\alpha<1\), with \(r=\lceil\alpha L/\log L\rceil\),
\[
 R_r(x)\le x^{(1-\sqrt\alpha)^2+o(1)}. \tag{3}
\]
At \(\alpha=1\), in fact
\[
 R_{\lceil L/\log L\rceil}(x)
 \le \exp\left[(2+o(1))\frac{L(\log\log L)^2}{(\log L)^2}\right]. \tag{4}
\]
For \(\alpha>1\) the family is empty for sufficiently large \(x\).

## 1. Prime-support compression

Except for finitely many rows, \(|n!+c|\le(n+1)^n\) uniformly in the labels; its prime-factor occurrences above \(n\) therefore number at most \(n\). The finite initial rows contribute only finitely many divisors, and for the growing \(r\) statements eventually none. In what follows we may omit them.

Choose the smallest repeated prime \(q\) of a counted divisor \(u\). Every witness has \(n<q\) and \(q^2\mid n!+c\). Write \(u=q^2 v\). Define the excess remaining above the designated prime by
\[
 E_q(v)=v_q(v)+\sum_{p>q}\max(v_p(v)-1,0).
\]
Every prime below \(q\) occurs in \(v\) to exponent at most one, and \(E(u)=1+E_q(v)\). Thus \(E_q(v)\ge r-1\). The extra power of \(q\) is deliberately counted in full in this definition, not just its ordinary excess.

Let \(m_q\) count all actual witness labels \((n,c)\) with \(n<q,\ q^2\mid n!+c\ne0\). The union of the rough prime supports of these labels has at most \(q m_q\) primes. In a fixed row label, the support has at most \(q\) primes. Use either support set \(S_q\) and perform an increasing-prime injection: partition its primes into those below \(q\), the designated \(q\), and those above \(q\). Map the first and last lists onto the earliest primes in their respective ranges and fix \(q\) itself. Each mapped prime is no larger than the original, all images are distinct, and the three ranges stay disjoint. This induces an injection on possible cofactors \(v\) which decreases their magnitude but preserves all exponent data and \(E_q\). If the support size is \(K\), the mapped primes are at most \(O(q+K\log(2q+2K))\) by the prime number theorem's elementary order bound. In particular the per-label support and the per-owner union support give, respectively,
\[
 y_{\rm row}\ll q\log(2q),\qquad
 y_{\rm union}\ll q m_q\log(2q m_q). \tag{5}
\]
No assertion about overlapping supports being independent is needed: for each \(q\) the union is taken over the genuine witness labels only.

The [prime-averaged factorial-fibre estimate](factorial-average-residue-multiplicity-resultants.md) applies to the fixed residue target \(-c\bmod q\) at each prime where a hit occurs (then \(q\nmid c\)). Using its ordinary-depth upper bound for the square-depth labels, then summing over the cumulative shift menu, gives
\[
 \sum_{Y\le q<2Y}m_q\ll Y^{8/5+\eta+o(1)},\qquad
 m_q\le q^{1+\eta+o(1)}. \tag{6}
\]
The second estimate just counts row labels, and the first is the only nontrivial factorial-distribution input in (1).

## 2. A weighted smooth-number bound preserving excess

Take any mapped support with primes at most \(y\), \(y\ge q\), and write \(X=x/q^2\). For \(0<\sigma<1\), choose \(z=(q/2)^\sigma\ge1\). Rankin's inequality with both weights gives an upper bound for the number of mapped \(v\le X\) with \(E_q(v)\ge r-1\), and with primes below \(q\) squarefree:
\[
 X^\sigma z^{-(r-1)}
 \prod_{p<q,\ p\le y}(1+p^{-\sigma})
 (1-zq^{-\sigma})^{-1}
 \prod_{q<p\le y}\left(1+\frac{p^{-\sigma}}{1-zp^{-\sigma}}\right).
\]
Indeed a prime above \(q\) of positive exponent \(a\) has weight \(p^{-a\sigma}z^{a-1}\), and the prime \(q\) has weight \(q^{-a\sigma}z^a\). This construction includes every way of distributing excess among different primes, without a partition factor. Since \(zp^{-\sigma}\le2^{-\sigma}\) above or at \(q\), the upper bound is
\[
 x^\sigma q^{-(r+1)\sigma}2^{(r-1)\sigma}
 \exp\left(O_\sigma\left(1+\sum_{p\le y}p^{-\sigma}\right)\right). \tag{7}
\]
The constants in the final exponential are bounded uniformly for \(\sigma\) in any closed subinterval of \((0,1]\), including \(\sigma\to1\).

For clarity we record the elementary uniform smooth-number estimate needed. If \(\log y=a S+o(S)\) with \(a\) in a compact positive interval, set \(U=L/\log y\), and choose \(\sigma=1-(\log U)/\log y\). Then \(\sigma\to1\). By Mertens and the upper prime-counting bound,
\[
 \sum_{p\le y}p^{-\sigma}
 \ll \log\log y+\int_0^{\log U}\frac{e^v-1}{v}\,dv+1
 \ll \log\log y+U/\log U+1=o(S).
\]
For instance, split primes into intervals \((e^{j-1},e^j]\), where the sum of reciprocals is \(O(1/j)\), to bound the sum of \((p^{1-\sigma}-1)/p\) by the integral plus its last interval. Split the integral at half its upper endpoint for the last bound. Consequently
\[
 x^\sigma=x\exp[-(1/(2a)-o(1))S],\qquad
 q^{-(r+1)\sigma}=q^{-(r+1)}\exp(o(S)) \tag{8}
\]
for fixed \(r\) and \(\log q=O(S)\). These estimates are uniform on compact positive intervals of \(a\).

## 3. Fixed excess: optimize per-row versus per-owner support

Fix \(0<\epsilon<a_0\). For the range \(\epsilon S\le\log q\le a_0 S\), split into dyadic prime intervals \(q\asymp Y\), \(\log Y=t S\). Use a fixed small mesh for the exponents of \(m_q\): in one subfamily \(Y^\beta\le m_q\le Y^{\beta+\delta}\) (include \(1\le m_q\le Y^\delta\) in the first bin). By (6) there are at most \(Y^{\kappa+o(1)}\) primes in the subfamily, where
\[
 \kappa=\min(1,\,1+A-\beta).
\]
Here \(0\le\beta\le1+\eta+o(1)\), and \(\delta>0\) is fixed before letting \(x\to\infty\).

Apply (7)–(8) with the two support choices in (5). For the per-label count one must additionally multiply by the number of labels \(m_q\); for the per-owner union count this multiplication is unnecessary. Dividing logarithms by \(S\), the two resulting saving exponents, up to \(O(\delta)+o(1)\) uniformly on the compact range of \(t\), are
\[
 P=(e-\kappa-\beta)t+\frac1{2t},\qquad
 U_*=(e-\kappa)t+\frac1{2(1+\beta)t}. \tag{9}
\]
Use the stronger saving \(\max(P,U_*)\) for each subfamily. To minimize it for \(\beta>0\), the crossing occurs at \(t_\beta=1/\sqrt{2(1+\beta)}\). Below the crossing \(P\) dominates, and above it \(U_*\) dominates. The latter is nondecreasing above the crossing since \(e-\kappa\ge1\). The former has its minimum before the crossing if \(e\ge\kappa+1+2\beta\), and otherwise decreases to the crossing. Thus if \(\beta\le A\), the optimized value is
\[
 \begin{cases}
 e/\sqrt{2(1+\beta)},&e\le2+2\beta,\\
 \sqrt{2(e-1-\beta)},&e\ge2+2\beta.
 \end{cases}
\]
It decreases with \(\beta\); the \(\beta=0\) case is also immediate directly from (9). For \(\beta\ge A\), the optimized value is
\[
 \begin{cases}
 (e-A+\beta)/\sqrt{2(1+\beta)},&e\le2+A+\beta,\\
 \sqrt{2(e-1-A)},&e\ge2+A+\beta.
 \end{cases}
\]
The first expression here increases with \(\beta\) on its stated range (the derivative has the sign of \(2+A+\beta-e\)). Hence the minimum over all \(\beta\) is achieved at \(A\), or on a plateau beginning there. This gives exactly the constant in (1). The \(O(S)\) dyadic bands and finitely many mesh cells cost \(o(S)\) in the logarithm; take \(\delta\) sufficiently small for any desired strict slack.

To handle tiny owner primes \(q\le \exp(\epsilon S)\), use (5)–(6) to map the union into a common \(y\le\exp((2+\eta+o(1))\epsilon S)\), increasing this cutoff slightly if needed. Apply (7) with that single \(y\) and sum over \(q\): the factor \(q^{-e\sigma}\) is summable uniformly because \(\sigma\to1\) and \(e\ge2\). The saving is at least \((1/[2(2+\eta)\epsilon]-o(1))S\), arbitrarily strong for small enough \(\epsilon\). Finally \(q>\exp(a_0S)\) gives only multiples of \(q^2\), at most \(x\sum_{j>\exp(a_0S)}j^{-2}=O(x e^{-a_0 S})\); choose \(a_0>\Gamma_{e,\eta}\). This completes (1).

## 4. Growing submaximal excess by direct support counting

There is a simpler argument for growing \(r\), and no prime-averaged input is needed. For a witness row \(n\), write \(K=\lfloor L/\log(n+1)\rfloor\). Any rough divisor \(u\le x\) has at most \(K\) prime-factor occurrences; if its excess is at least \(r\), its distinct support size \(j\) is at most \(K-r\). Since the actual row support has at most \(n\) primes, the count per label is bounded by
\[
 \sum_{j=1}^{K-r}\binom n j\binom K j. \tag{10}
\]
The second binomial counts all positive exponent vectors on \(j\) chosen primes with sum at most \(K\). Overcounting exponents exceeding those of the original factorial value is harmless.

For \(n\le L\) the entire divisor count is at most \(2^n\), so with the number of labels this contributes at most \(x^{\log 2+o(1)}\). For \(n>L\), \(K<n/2\), and (10) is at most \(2^K\binom n{K-r}\) when \(K-r\ge1\); otherwise there is no such divisor. Its log is bounded by
\[
 L-r\log n-(K-r)\log(K-r)+O(K). \tag{11}
\]

Now let \(r\to\infty,\ r=o(L/\log L)\). Put \(V=\log(rL)\), \(T=\sqrt{LV/r}\), \(W=rT=\sqrt{rLV}\). On dyadic row bands with \(\log n\sim vT\), \(v\) in a compact positive interval, \(K/r\to\infty\), \(\log K=(1/2+o(1))V\), and (11) is
\[
 L-(v+1/(2v)-o(1))W.
\]
The count of row labels on such a band has log \(O(T)=o(W)\), uniformly for bounded \(v\). Minimize \(v+1/(2v)\) to obtain \(\sqrt2\). On the tiny-row range \(L<n\le\exp(\epsilon T)\) the lower bound on \(K\) makes \((K-r)\log(K-r)-O(K)\ge(1/(2\epsilon)-o(1))W\), using monotonicity for sufficiently large \(K\). On bands with \(\log n\ge a_0T\), dropping the nonnegative \((K-r)\log(K-r)\) still gives net saving \((r-1-\eta-o(1))\log n-O(K)\ge(a_0-o(1))W\) after multiplying by the row-label count, since \(K=O(W/V)\). Choose \(\epsilon\) small and \(a_0>\sqrt2\). Only \(O(L)\) dyadic bands can occur, since \(n+1\le x^{1/(r+1)}\). This proves (2).

## 5. Near-maximal excess

For \(r=\lceil\alpha L/\log L\rceil\), every sufficiently large witnessing row satisfies
\[
 r+1\le\Omega(u)\le n,\qquad (n+1)^{r+1}\le u\le x.
\]
Thus \(n\le L^{1/\alpha+o(1)}\). In particular for fixed \(\alpha>1\) no such large row exists, and the finitely many small-row divisors have bounded excess. The exact large-witness restriction is \((r+1)\log(r+2)\le L\).

For \(0<\alpha\le1\) write \(\ell=\log L\), \(a=\log(n+1)/\ell\). The possible \(a\) lie in \([1-o(1),1/\alpha+o(1)]\). All row labels together number only polynomially many in \(L\). In (10), \(j=w L/\ell\) satisfies \(0\le w\le1/a-\alpha+o(1)\). The exponent-composition factor has log \(O(K)=o(L)\). Uniformly for bounded \(w\ge0\) (interpret \(w\log w=0\) at zero),
\[
 \log\binom n j\le w(a-1)L+o(L).
\]
Hence the leading log coefficient is at most \(\max(0,(a-1)(1/a-\alpha))+o(1)\); by \(1/a+\alpha a\ge2\sqrt{\alpha}\) this is at most \((1-\sqrt\alpha)^2+o(1)\). This proves (3).

At \(\alpha=1\) one can keep the lower-order counting terms. Put \(m=\log\ell\); \(r\le n\le L\), so \(n=L/\ell^s\) with \(0\le s\le1+o(1)\). Uniformly
\[
 K-r\le(s+o(1)) Lm/\ell^2.
\]
For \(j=w Lm/\ell^2\), \(0\le w\le s+o(1)\), the two binomials in (10) satisfy
\[
 \log\binom n j \le (w(2-s)+o(1)) Lm^2/\ell^2,\qquad
 \log\binom K j\le(w+o(1)) Lm^2/\ell^2 .
\]
These are direct applications of \(\binom{b}{j}\le (eb/j)^j\), using \(\log n=\ell-sm\), \(\log K\le\ell-m+o(1)\), \(\log j=\ell-2m+\log m+\log w\), and boundedness of \(w\log w\). The sum of the coefficients is at most \(s(3-s)+o(1)\le 2+o(1)\), since \(s\le1+o(1)\). The polynomial number of choices of \(n,c,j\) is negligible on this log scale. This proves (4).

## Scope and normalized factorials

For any fixed positive integer \(c\) (in particular the squarefree shifts pertinent to #1102), all sufficiently large \(n\) have \(c\mid n!\) and every prime of \(n!/c+1\) exceeds \(n\), since each prime of \(c\) still divides \(n!/c\). The statements therefore count arbitrary repeated-excess divisors of \(n!/c+1\) across any fixed finite menu, rather than only divisors containing a single prescribed repeated power. As before the estimates imply convergence of
\[
 \sum_{\substack{u\ge3\ \text{counted by }R_r}}\frac{\exp(\theta\sqrt{\log u\log\log u})}{u},
 \quad 0\le\theta<\Gamma_{r+1,\eta},
\]
for each fixed \(r\), by summing over intervals \(e^j\le u<e^{j+1}\).

This measures the global supply of composite divisors with repeated factors, including larger excess, but gives no contradiction to a single distinct square-prime owner per factorial row. The fixed positive translates in Erdős #1102 remain open.
