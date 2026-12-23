# Short-interval prime ranks with modern large-factor gaps

*AI-assisted partial result, 23 December 2026. This transfers the modern nonzero-residue covering construction already established in the [prime-rank Rankin gap note](dyadic-prime-rank-rankin-gaps.md) (its modern-scale extension) to many prime ranks in every short interval. An exceptional-conductor-avoiding modification in §4 improves the short-interval exponent to the classical (7/12) length threshold. We also preserve seed valuations for all dyadic colors simultaneously by a fixed mod-8 class. The cover proof is included for completeness; no priority claim is made for its modern scale. No square owners above the cutoff are controlled.*

Write \(\log_j\) for the \(j\)-fold iterated logarithm. For every fixed reduced progression \(r\equiv b\bmod R_0\), \(0\le\delta<5/12\) and \(\varepsilon>0\), there is \(c>0\) such that every sufficiently large interval
\([J,J+J^{1-\delta}]\) contains \(\gg J^{1-\delta-\varepsilon}/\log J\) primes \(r\) in that progression satisfying
\[
 \boxed{
 2rk+1\text{ is composite for every }
 1\le k\le c\log r\,\frac{\log_2 r\,\log_4 r}{\log_3 r}.}       \tag{1}
\]
The constant may depend on the fixed progression, \(\delta,\varepsilon\). In particular infinitely many such ranks exist. The result is an initial gap for *all* prime candidates, not just the ones of exact order. Consequently every primitive prime factor of \(2^{2^s r}+1\) of rank \(2^{s+1}r\), and every prime factor of \(2^r-1\), exceeds
\[
                 2c r\log r\,\frac{\log_2 r\,\log_4 r}
                                      {\log_3 r}.             \tag{2}
\]
One may choose the fixed progression \(r\equiv3\bmod8\). For \(r>3\) in this class, \(v_2(\operatorname{ord}_r2)=1\) by the quadratic character of 2 and \(v_2(r-1)=1\), and the order is not 2 (except at \(r=3\)). Hence \(r\) is not a divisor of any Fermat seed \(2^{2^s}+1\). The lifting-the-exponent identity shows the seed valuations are unchanged for these \(r\), **simultaneously for every \(s\ge0\)**. Thus whenever a seed is squarefree, its corresponding prime-rank row has no square divisor below (2), without restricting \(s\) to a fixed finite menu. This does not assert full squarefreeness.

## 1. The nonzero cover

We recall and verify the existing covering of a block of multipliers, to make the size and progression constraints in the short-interval transfer explicit. For any fixed positive integer \(A\) divisible by 2, there is an absolute constant \(C_A\) such that, for large \(x\), a set of primes \(\ell\le C_A x\), \(\ell\nmid A\), with one nonzero residue \(b_\ell\bmod\ell\) at each chosen prime, covers
\[
 1\le k\le L:=\left\lfloor\frac{y+1}{A}\right\rfloor,\qquad
 y=c_0x\frac{\log x\log_3 x}{\log_2 x}
\]
where \(c_0>0\) is a sufficiently small absolute constant. "Covers" means that some chosen \(\ell\) satisfies \(k\equiv b_\ell\bmod\ell\). We work on \(n=Ak-1\) instead of \(k\); then \(1\le n\le y\), \(n\) is odd, and no prime dividing \(A\) divides \(n\). A covering residue \(a_\ell\) for \(n\) at any \(\ell\nmid A\) becomes \(b_\ell=(a_\ell+1)/A\) for \(k\). The only forbidden \(n\)-residue is \(a_\ell=-1\bmod\ell\), which would make \(b_\ell=0\). We will explicitly discard any such classes and repair the small number of newly exposed integers.

Use [Ford--Green--Konyagin--Maynard--Tao, *Long gaps between primes*, arXiv:1412.5029v3](https://arxiv.org/pdf/1412.5029v3), §3 and §4, with precisely their parameters
\[
 z=x^{\log_3 x/(4\log_2 x)},\quad
 \mathcal S=\{s\text{ prime}:\log^{20}x<s\le z\},\quad
 \mathcal P=\{p\text{ prime}:x/2<p\le x\},\quad
 \mathcal Q=\{q\text{ prime}:x<q\le y\}.
\]
Their Theorem 2 supplies choices \(a_s\) for \(s\in\mathcal S\) and \(a_p\) for \(p\in\mathcal P\) which leave only \(O(x/\log x)\) primes of \(\mathcal Q\) uncovered. We require a slight strengthening already present in their proof: the vector \((a_s)\) can be chosen in any event of probability \(1-o(1)\) for independent uniform choices of its coordinates. This is exactly how Theorem 4 is used to prove Theorem 2: the proof in §6 (p. 27, paragraph preceding (6.11)) chooses the \(a_s\) independently and uniformly; the high-probability properties (4.31) and (4.32) then allow fixing any vector in their good event and applying Corollary 4 to choose the large-prime classes (proof immediately after Theorem 4, printed p. 19). Intersecting with another event of probability \(1-o(1)\) therefore does not weaken this assertion.

For the independently uniform small-prime vector, the number of integers in \([1,y]\) that might be newly uncovered by discarding classes \(a_s=-1\bmod s\) has expectation at most
\[
 \sum_{s\in\mathcal S}\frac1s\left(\frac ys+1\right)
 \ll \frac{y}{\log^{20} x}+\log_2 x=o(x/\log x).
\]
The first term uses the convergent square reciprocal tail, the second Mertens' prime reciprocal estimate. Markov's inequality shows that this number is \(o(x/\log x)\) with probability \(1-o(1)\) (take a threshold between the expectation and \(x/\log x\)). Choose a good small-prime vector in that event, and the corresponding large-prime vector by the above covering theorem. Discard all forbidden small-prime classes.

We now show that discarding every forbidden large-prime class \(a_p=-1\bmod p\) costs only \(o(x/\log x)\) additional primes of \(\mathcal Q\), regardless of the particular large-prime vector. Every potentially lost prime satisfies
\[
                         q=kp-1,\qquad
 p\in\mathcal P,\quad q\in\mathcal Q,\quad
 k\le K=2(y+1)/x.
\]
In particular \(k=O(\log x\,\log_3 x/\log_2 x)\). An elementary upper-bound sieve gives uniformly for every even \(k\le K\)
\[
 \#\{x/2<p\le x:\ p,\ kp-1\text{ both prime}\}
 \ll\frac{x}{(\log x)^2}
                \prod_{\substack{\ell\mid k\\\ell>2}}
                            \frac{\ell-1}{\ell-2}+O(x^{1/2}).
                                                               \tag{3}
\]
Odd \(k\) cannot occur with \(p,q\) odd. For completeness, one derivation of (3) uses sieve primes \(\ell\le R^\theta\), \(R=x^{1/12}\) and fixed sufficiently small \(\theta>0\). The forbidden local densities are \(\nu(\ell)/\ell\), with \(\nu(2)=1\) and at odd \(\ell\) one or two classes according as \(\ell\mid k\) or not. The standard Selberg quadratic upper-bound weights of support \(\le R\) give \(x/G(R)+O(R^6)\), where \(G(R)=\sum_{d\le R}\mu^2(d)\prod_{\ell\mid d}\nu(\ell)/(\ell-\nu(\ell))\) over the selected primes. Explicitly, each intersection count for \(d\) differs from its main term by \(O(\nu(d))\), the weights satisfy \(|\lambda_d|\le\prod_{\ell\mid d}(1-\nu(\ell)/\ell)^{-1}\le d\), and \(\nu([d,e])\le[d,e]\le R^2\), so their summed quadratic error is \(O(R^6)\). The full Euler mass of \(G\) gives a fixed positive fraction to \(d\le R\): its product measure has mean log modulus \(\sum_{\ell\le R^\theta}(\nu(\ell)/\ell)\log\ell\le O(\theta\log R)<\frac12\log R\), so Markov applies. Mertens and convergence of the correction \(\prod_{\ell>2}(1-2/\ell)/(1-1/\ell)^2\) show that the reciprocal Euler mass is
\(\ll(\log R)^{-2}\prod_{\ell\mid k,\ell>2}(\ell-1)/(\ell-2)\). This proves (3). The singular product has sum \(O(K)\): expand it as \(\sum_{d\mid k,d\text{ odd squarefree}}\prod_{\ell\mid d}1/(\ell-2)\), and use the convergent product \(\prod_{\ell>2}(1+1/(\ell(\ell-2)))\). Summing (3) therefore gives
\[
 O\!\left(\frac{xK}{(\log x)^2}+K x^{1/2}\right)
                  =o(x/\log x),
\]
since \(K/\log x=O(\log_3 x/\log_2 x)\to0\). This establishes the claimed cost of discarding large-prime forbidden classes.

Finally choose \(a_\ell=0\bmod\ell\) at all other primes \(\ell\le x\) not in the two special sets and not dividing \(A\). None is forbidden. For large \(x\) the fixed prime divisors of \(A\) lie outside \(\mathcal S,\mathcal P\); since \(n=Ak-1\) is coprime to \(A\), omitting these primes has no effect on the survivor factorization. Every remaining \(n\) has no prime factor in \([2,\log^{20}x]\) or \((z,x/2]\). Thus \(n\) is \(z\)-smooth, or a prime exceeding \(x/2\): if it has a prime factor exceeding \(x/2\), any further prime factor would be at least \(\log^{20}x\), making \(n>y\). The \(z\)-smooth count below \(y\) is \(o(x/\log x)\), by the smooth-number estimate used in the FGKMT proof of Theorem 2's covering consequence (printed p. 9: \(u=\log y/\log z\sim4\log_2x/\log_3x\) and \(\Psi(y,z)\ll y/\log^{4+o(1)}x\)). There are \(O(x/\log x)\) primes between \(x/2\) and \(x\). Among primes of \(\mathcal Q\), the original residual and the two discard costs give \(O(x/\log x)\) remaining. Hence in total \(O(x/\log x)\) values of \(k\) survive the nonzero transformed cover.

Reserve primes \(\ell\in(x,C_A x]\) with \(C_A\) sufficiently large; their number exceeds twice this residual size for large \(x\) by the prime number theorem. Each remaining \(k\le L\ll x\log x<x^2\) is divisible by at most one reserve prime. Greedily assign each such \(k\) a distinct reserve prime not dividing it and choose the nonzero class \(k\bmod\ell\) directly. (The fixed \(A\) has no factors in this range.) This repairs the cover everywhere.

Thus the established nonzero covering bound is at the modern FGKMT scale \(x\log x\log_3 x/\log_2 x\), not merely the earlier Rankin scale with a squared denominator. We have used the named deep FGKMT theorem and its explicit high-probability construction, not asserted a new proof of their hypergraph sieve.

## 2. Baseline short-interval transfer, before avoiding the exceptional conductor

Take \(A=2\operatorname{rad}(R_0)\). For every prime \(\ell\) chosen in the cover impose
\[
 r\equiv -(2b_\ell)^{-1}\pmod\ell,
\]
and impose \(r\equiv b\bmod R_0\) and odd parity if not already required. Since the chosen primes are coprime to \(A\), these give a reduced CRT class \(a\bmod q\), with modulus
\[
 \log q\le O_{R_0}(1)+\sum_{\ell\le C_Ax}\log\ell=O_A(x).
\]
For large \(J\), choose \(x=\eta_0\log J\) with \(\eta_0>0\) sufficiently small that \(q\le J^\eta\), where \(\eta\) will be chosen below in terms of \(\delta,\varepsilon\).

We recall the exact input from [Thorner--Zaman, *Refinements to the prime number theorem for arithmetic progressions*, arXiv:2108.10878v2](https://arxiv.org/pdf/2108.10878v2), Theorem 1.1 and (1.7)--(1.8). In the unconditional worst exceptional-zero case their theorem has \(\theta=32/37\); the main term in an interval of length \(H\) is \(\lambda H/\varphi(q)\), with \(\lambda\gg q^{-1/2}\) from their effective bound (1.2) and (1.7), or \(\lambda=1\) if no exceptional zero. For \(H\ge X^{1-\delta}\), \(q\le X^\eta\), condition \(\delta+\tfrac32\eta<1-\theta\) with fixed strict slack ensures the stated asymptotic is valid by (1.8), with multiplicative error
\(O(\exp(-c_1\log X/(\log q+\cdots)))\). Here the additional terms in its denominator are \(o(\log X)\) for \(H\asymp X^{1-\delta}\). Since \(q\le X^\eta\), choosing \(\eta\) sufficiently small makes this error less than \(1/2\) for large \(X\), uniformly in the reduced class. These statements are exactly the worst-case short-interval range of that theorem; no exceptional-zero exclusion assumption is used.

Apply it with right endpoint \(X=J+J^{1-\delta}\) and length \(H=J^{1-\delta}\) (adjust fixed constants harmlessly when comparing to \(X\)). The weighted prime count is \(\gg H/q^{3/2}\), hence the unweighted count is
\[
                      \gg J^{1-\delta-\frac32\eta}/\log J .
\]
Since \(\delta<5/37=1-\theta\), choose \(\eta>0\) small enough for the validity condition, error bound, and \(\tfrac32\eta<\varepsilon\). This gives the asserted \(\gg J^{1-\delta-\varepsilon}/\log J\) prime ranks; the implicit constant may depend on all fixed parameters. All these \(r\ge J\) are larger than the covering primes. For every \(k\le L\), one of the assigned primes divides \(2rk+1\) and is strictly smaller than \(2rk+1\), so it is composite. As \(x=\eta_0\log J\) and \(r\in[J,2J]\), converting the covering length proves (1) after decreasing \(c\).

## 3. Actual factors and square owners

For prime \(r>3\), all prime divisors of \(2^r-1\) have order \(r\); since they are odd they are \(1\bmod2r\). Every primitive factor of \(2^{2^s r}+1\) outside \(2^{2^s}+1\) has order exactly \(2^{s+1}r\), hence also is \(1\bmod2r\). The argument is simply that the order has 2-adic valuation \(s+1\) and odd component either 1 or \(r\). For \(r\equiv3\bmod8\), the seed prime \(r\) is impossible for every \(s\) as noted before (2); LTE then leaves every seed valuation exactly unchanged for all \(s\). Therefore (1) excludes every primitive prime factor below (2), including every actual primitive square owner below that threshold. If the seed itself is squarefree, this excludes **all** square factors below the cutoff, with no inference about larger ones. A hypothetical eventual nonsquarefree cover must still place a true Wieferich owner above (2) on each such prime row (outside any fixed seed).

The new short-interval transfer of the existing modern-scale covering remains a sparse-prime-rank statement; it does not claim the same gap for a positive relative density of prime ranks. Nor does it bound square factors in the exponentially larger range that remains open.

## 4. Avoiding an exceptional conductor: the full range \(\delta<5/12\)

The assertion (1), with its same lower count, is valid in the stronger range
\[
                             0\le\delta<5/12.
\]
No conjecture on the existence of exceptional zeros is needed. We modify the covering stage to omit a single suitably large prime. This uses the classical Landau--Page exceptional-modulus selection (see the explicit statement and largest-prime argument in [Tristan Freiberg, *Strings of congruent primes in short intervals*, arXiv:1005.4703](https://arxiv.org/pdf/1005.4703), Lemma 2.1 and (2.1)); the new point here is that the nonzero modern-scale cover survives the omission.

Fix once and for all a constant \(C\) larger than the CRT modulus logarithm bound in §2, including the harmless addition of all primes up to \(x\) and the fixed modulus \(R_0\). The reserve constant \(C_A\) is chosen sufficiently large uniformly for all the one-prime omissions below. Set \(Q=\exp(Cx)\). By Landau--Page, among primitive real Dirichlet characters of conductor \(q_0\le Q\) there is at most one character with a real zero greater than \(1-c_*/\log Q\) for an absolute effective \(c_*>0\). If it exists, the effective lower bound \(1-\beta\gg q_0^{-1/2}\) from Thorner--Zaman (1.2) implies \(q_0\gg(\log Q)^2\gg x^2\). The conductor of a primitive real character has odd part squarefree and 2-part dividing 8. Its largest prime divisor \(\ell_0\) therefore satisfies
\[
 \log q_0 \le 3\log 2+\sum_{p\le\ell_0}\log p\ll\ell_0,
 \qquad \ell_0\gg\log x.
\]
In particular, \(\ell_0\nmid A\) for sufficiently large \(x\), and \(\ell_0/(y/x)\to\infty\), since \(y/x=o(\log x)\). If the exceptional character does not exist, no omission is required.

Repeat §1, leaving out \(\ell_0\) wherever a covering prime is chosen. We can first use exactly the original good vectors and discard the omitted prime after the FGKMT construction; only the following extra losses need checking.
- If \(\ell_0\in\mathcal S\) or \(\ell_0\in\mathcal P\), the single residue at it covers at most \(y/\ell_0+1=o(x/\log x)\) integers, because then \(\ell_0>\log^{20}x\) or \(\ell_0>x/2\). The same estimate suffices whether or not its original residue was already forbidden.
- If \(\ell_0\) was a base-zero covering prime (outside those sets, up to \(x\)), a newly uncovered \(n=Ak-1\) must be divisible by \(\ell_0\). Write \(n=\ell_0^t n'\), \(t\ge1\), stripping the entire power. The integer \(n'\) has no prime factor among the original base-zero primes or divisors of \(A\). Hence, by the original elementary factorization argument, it is \(z\)-smooth or a prime greater than \(x/2\). The latter is impossible because \(\ell_0 x/2>y\) for large \(x\). There are at most \(O(\log y)\Psi(y,z)=o(x/\log x)\) possible pairs \((t,n')\). This accounts for all new base-zero survivors even without imposing any special-set residue conditions on \(n'\).
- If \(\ell_0\) is in the reserve interval, we simply forbid it during greedy assignment; losing one available reserve prime does not affect the argument. If outside the entire cover range, it is automatically absent.

Together with the original residual bound, the greedy repair still uses only \(O(x/\log x)\) reserves, giving the same nonzero covering length and upper prime-size bound. Impose the CRT constraints of §2 and also arbitrary reduced classes at every unused prime at most \(x\) not dividing \(A\) and different from \(\ell_0\). These extra constraints are compatible and do not alter any of the existing nonzero cover. The fixed \(R_0\) and all added primes also avoid \(\ell_0\); writing \(q'\) for the final modulus, we have
\[
 (1+o(1))x\le\log q'\le Cx=\log Q.
\]
Here the lower bound follows from the prime number theorem: the missing fixed primes and at most the single omitted prime \(\ell_0\le x\) cost only \(O_A(\log x)\). In particular, \(\log q'/\log Q\) is bounded below by a fixed positive constant. The choice of \(C\) is not circular: the residue-loss bounds above depend only on uniform lower estimates for \(\ell_0\) and have the same \(o(x/\log x)\) order for every sufficiently large \(x\) at any fixed \(C\ge1\); the original reserve constant can be increased once, after which the absolute logarithmic modulus bound determines \(C\).

Every primitive real character inducing a character modulo \(q'\) has conductor dividing \(q'\le Q\). The exceptional conductor, if one exists, does not divide \(q'\), because its prime factor \(\ell_0\) is absent. Thus every such primitive real zero satisfies
\[
                  \beta\le1-\frac{c_*}{\log Q}
                      \le1-\frac{c_2}{\log q'}
\]
with universal-in-\(x\) constant \(c_2>0\). Apply Thorner--Zaman Remark 1.3, which explicitly allows \(\lambda=1,\ \theta=7/12\) in their Theorem 1.1 under this hypothesis (or under absence of a real exceptional zero).

For the interval endpoint \(X=J+J^{1-\delta}\), length \(H=J^{1-\delta}\), take \(x=\eta_0\log J\) as before, with \(C\eta_0<\eta\). Choose fixed \(\eta>0\) so small that \(\delta+\eta<5/12\) with strict slack, \(\eta<\varepsilon\), and the stated multiplicative error term is less than \(1/2\) for large \(J\). The main-term threshold of Theorem 1.1 holds since \(H/\varphi(q')\gg J^{1-\delta-\eta}\) and \(1-\delta-\eta>7/12\). The resulting weighted prime count is \(\gg H/q'\), hence the count of prime ranks in the reduced CRT class is
\[
                           \gg J^{1-\delta-\varepsilon}/\log J .
\]
Converting \(L\) to the scale in (1) and applying the same exact order and LTE arguments proves all the earlier factor and square-owner consequences in this stronger short-interval range. This remains a finite-cutoff result, with no upper bound on a surviving isolated Wieferich square owner.


**Stronger cutoff for an individually prescribed color.** For a single designated color \(s\ge0\), replace every covering CRT constraint by \(r\equiv-(2^{s+1}b_\ell)^{-1}\bmod\ell\); the covering primes are odd. The reduced modulus, Page selection and prime-count bounds are unchanged and uniform in the designated \(s\), which may itself vary with \(J\). Every resulting prime rank \(r\) has no prime candidate of the form \(2^{s+1}rk+1\) for \(1\le k\le L\). Thus the primitive-factor cutoff is improved to \(2^{s+1}cr\log r\,\log_2 r\,\log_4 r/\log_3 r\) for that color. The ranks depend on the designated color; for all colors simultaneously we retain (2), not this stronger color-dependent cutoff.
