# Short-interval prime ranks with modern large-factor gaps

*AI-assisted partial result, 23 December 2026. This transfers the modern nonzero-residue covering construction already established in the [prime-rank Rankin gap note](dyadic-prime-rank-rankin-gaps.md) (its modern-scale extension) to many prime ranks in every short interval. We also preserve seed valuations for all dyadic colors simultaneously by a fixed mod-8 class. The cover proof is included for completeness; no priority claim is made for its modern scale. No square owners above the cutoff are controlled.*

Write \(\log_j\) for the \(j\)-fold iterated logarithm. For every fixed reduced progression \(r\equiv b\bmod R_0\), \(0\le\delta<5/37\) and \(\varepsilon>0\), there is \(c>0\) such that every sufficiently large interval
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

## 2. Make the rank prime, including short intervals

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
