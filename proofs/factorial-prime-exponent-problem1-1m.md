# Finite classification of the factorial representation problem through one million

Problem 1 of [Bérczes–Dujella–Hajdu–Saradha–Tijdeman, *Products of factorials which are powers* (2019), p. 342](https://www.impan.pl/shop/en/publication/transaction/download/product/113136) asks, for a fixed integer \(n\), whether a representation with at most \(\ell+1\) factorial factors for sufficiently large prime \(\ell\) entails one for every prime \(\ell\). Their notation \(F_{\ell+1}^{(\ell)}\) allows multiplicities \(1,\ldots,\ell-1\) on distinct factorial arguments at least 2, with largest argument \(n\), and the product must be an \(\ell\)-th power.

**Finite theorem.** For \(2\le n\le1,000,000\), membership in \(F_{\ell+1}^{(\ell)}\) for arbitrarily large prime \(\ell\) implies membership for every prime \(\ell\). The integers in this range with that property are exactly the following 40:
\[
\begin{gathered}
4,6,8,9,10,16,24,25,32,36,64,81,120,128,216,256,512,576,720,\\
1024,1296,2048,4096,5040,7776,8192,13824,14400,16384,32768,\\
40320,46656,65536,131072,262144,279936,331776,362880,518400,524288.
\end{gathered}
\]
This is a finite exact theorem, proved below by a structural reduction and a reproducible [integer-arithmetic certificate](../checks/factorial-prime-exponent-problem1-1m.js). It does not settle the question at arbitrary \(n\), nor the fixed-shift squarefree question of Erdős #1102. The computation and reduction were checked independently within the AI research process; not human peer-reviewed.

## 1. The active suffix

Fix composite \(n\), and put \(p=\max\{q\le n:q\text{ prime}\}\). Bertrand's postulate gives \(p>n/2\). For \(\ell>n\) the known classification of total multiplicity \(\ell\) (Theorem 2.1 of Bérczes et al.) requires \(n\) to be an \(\ell\)-th power, which is impossible. Thus the assumed representation has exactly \(\ell+1\) factors counted with multiplicity. The \(p\)-valuation is the number of those factors whose arguments are at least \(p\), and must be exactly \(\ell\). Consequently the one remaining argument is some \(2\le a<p\).

Factor out \((p!)^\ell\); let \(u_k\) be the number of selected arguments at least \(k\), for \(p<k\le n\). The reduced product is
\[
 a!\prod_{k=p+1}^n k^{u_k},\qquad
 \ell\ge u_{p+1}\ge\cdots\ge u_n\ge1,\quad u_n<\ell.
\]
There is a nonempty suffix of length \(h\le n-p\) on which \(u_k<\ell\), with all previous counts equal to \(\ell\). On this suffix set \(v_k=\ell-u_k\), so \(1\le v_k\le\ell-1\), and the power condition is equivalent to
\[
 \prod_{k=n-h+1}^n k^{v_k}\equiv a!
 \quad\text{in }\mathbb Q_{>0}^{\times}/(\mathbb Q_{>0}^{\times})^\ell.
\]

We claim that necessarily
\[
 h<a,\qquad
 \operatorname{rad}\left(\prod_{k=n-h+1}^n k\right)=\operatorname{rad}(a!).
 \tag{1}
\]
If \(h\ge a\), the classical Sylvester–Schur theorem (see [Erdős, *On consecutive integers* (1955)](https://combinatorica.hu/~p_erdos/1955-04.pdf)) supplies a prime \(q>h\) dividing a label in the suffix, since all its labels exceed \(p>h\). It divides just one label and does not divide \(a!\). Its exponent in that label is positive and less than \(\ell\), so cannot cancel the nonzero \(v_k\bmod\ell\), a contradiction. Therefore \(h<a\). The same argument now excludes every \(q>a\) from the suffix. Conversely every prime \(q\le a\) has \(0<v_q(a!)<\ell\) and must divide the suffix. This proves (1), including cases \(h=1\).

## 2. Exact finite reduction

For a suffix satisfying (1), form its matrix \(A\) whose columns are the prime-valuation vectors of the consecutive labels, and let \(b\) be the valuation vector of \(a!\), indexed by the same primes. The congruences are \(Av\equiv b\pmod\ell\). If there are arbitrarily large primes allowing a representation, the same finite pair \((h,a)\) works on an infinite subsequence. Any integral left-kernel row \(wA=0\) then has \(wb\equiv0\pmod\ell\) for infinitely many primes, so \(wb=0\). The linear system \(Ax=b\) must be rationally consistent.

If \(A\) has full column rank, write \(x\) for its unique rational solution. Outside finitely many primes (those dividing a nonzero full minor and the denominators), reduction modulo \(\ell\) is legitimate and gives the unique possible residues of \(v\). In particular, every coordinate of \(x\) must be nonzero: a zero coordinate would force \(v_k=0\bmod\ell\) despite \(1\le v_k<\ell\). No claim that these rational coordinates are always positive or that full rank is automatic is needed.

To enumerate (1), maintain the union \(S\) of the prime factors of the suffix labels, with largest prime \(q_{\max}\). It is the set of all primes at most \(q_{\max}\) exactly when \(|S|=\pi(q_{\max})\). If so, the possible lower arguments are exactly
\[
 \max(q_{\max},h+1)\le a\le\min(p-1,q_{\rm next}-1)
\]
where \(q_{\rm next}\) is the next prime after \(q_{\max}\). A smallest-prime-factor sieve provides all factorizations and prime indices. Testing these finite ranges for every composite \(2\le n\le10^6\) gives 816 suffix ranges at 811 values of \(n\), and 2,220 individual \((n,h,a)\) tests. Exact rational Gaussian elimination verifies full column rank in every tested matrix; 43 systems have a rationally consistent solution with every coordinate nonzero. They involve exactly the 40 values listed above. The [certificate](../checks/factorial-prime-exponent-problem1-1m.js) checks the counts and verifies the sufficient patterns below. It has also been independently reproduced directly using the exact BigInt code.

## 3. Sufficiency for every prime exponent

All the listed integers except \(9,10,25,81\) have a consistent one-label suffix with \(a\ge2\). This means \(v(a!)=x\,v(n)\) for \(x>0\), where here \(v\) denotes the full prime-valuation vector. The gcd of the valuations of \(a!\) equals 1, by Bertrand's postulate. Writing \(v(n)=d\,v_0\) with primitive integral \(v_0\), it follows that \(n=(a!)^d\) for an integer \(d\ge1\). For a prime \(\ell\mid d\), \(n\) is an \(\ell\)-th power and the construction \(n!((n-1)!)^{\ell-1}\) suffices. Otherwise choose \(1\le r<\ell\) with \(dr+1\equiv0\pmod\ell\): then
\[
 (n!)^r((n-1)!)^{\ell-r}a!
\]
is an \(\ell\)-th power with \(\ell+1\) factors. The arguments are distinct because \(a<p\le n-1\), and the multiplicities are less than \(\ell\).

For \(n=9,25,81\), take respectively \(a=4,5,6\) and the rational suffix profile \(x=(1,1/2)\). Directly,
\[
 (n-1)\sqrt n=a!.
\]
For odd \(\ell\) use the complementary counts \(v_{n-1}=1,\ v_n=(\ell+1)/2\), with preceding \(u=\ell\); then \(u_{n-1}=\ell-1,\ u_n=(\ell-1)/2\). These are ordered and give a permissible representation. At \(\ell=2\) each \(n\) is a square. For \(n=10\), use \(a=6\) and the suffix \(8,9,10\), with \(x=(1,1,1)\), because \(8\cdot9\cdot10=6!\). Setting all three complementary counts to 1 works for every prime \(\ell\), including 2; specifically \((10!)^{\ell-1}7!6!\) is an \(\ell\)-th power. This verifies all exceptional cases and completes the finite theorem.


## 4. Unconditional structural sparsity for arbitrary \(n\)

The necessary support condition (1) is unusually restrictive even when its valuation matrix does not have full rank. We prove the following general upper bound:
\[
 \#\{2\le n\le X:n\in F_{\ell+1}^{(\ell)}
              \text{ for arbitrarily large prime }\ell\}
 \ll X\exp\!\left[-c(\log X)^{3/5}(\log\log X)^{2/5}\right] .
 \tag{2}
\]
No finite-search assumption enters this argument. It is not the universal implication of Problem 1 (a sparse set may still contain counterexamples).

Call an integer \(n\) a support candidate if it satisfies (1) for some \(h<a<p\), irrespective of rational consistency. All the integers in question are support candidates. The run of \(h\) consecutive labels bigger than \(a\) is \(a\)-smooth. By [Shorey, *On gaps between numbers with a large prime factor II* (1974)](https://doi.org/10.4064/aa-25-4-365-373), in the precise form recalled in [Shorey–Tijdeman, *Prime factors of arithmetic progressions and binomial coefficients*, §1.2](https://pub.math.leidenuniv.nl/~tijdemanr/shoretij.pdf), we have
\[
 h\ll \frac{a}{\log a}\frac{\log\log\log a}{\log\log a}.
 \tag{3}
\]
In particular \(h=o(a)\) as \(a\to\infty\). Since the product of the primes at most \(a\) divides the suffix, the PNT gives \(\theta(a)\le h\log n\), and (3) first implies \(a=n^{o(1)}\).

For the stronger pointwise bound, every prime \(q\in(a/2,a]\) divides a suffix label; hence \(\|n/q\|\le 2h/a=o(1)\). Use the quantitative one-phase reciprocal-prime comparison (4) from the [growing-interval-bank theorem](factorial-growing-interval-banks.md), for \(P=a/2\) and exponent \(j=1\). It yields a power-of-log saving of arbitrary fixed exponent, if the coefficient height is at most
\[
 Y(a)=\exp\!\left(c_1\frac{(\log a)^{3/2}}{\sqrt{\log\log a}}\right)
 \tag{4}
\]
with \(c_1>0\) sufficiently small: the error-saving parameter in that comparison is then at least a constant times \(c_1^{-2}\log\log a\). Smooth-majorize the condition \(\|n/t\|\le\xi\) for a small fixed \(\xi>0\) by a periodic Fourier polynomial with small excess mean and fixed finite cutoff (standard convolution and truncation). For \(n/a\ge1\), the real preimage of this integer-boundary neighborhood in \([a/2,a]\) has measure \(O(\xi a)\): the derivative has magnitude comparable to \(n/a^2\), and there are \(O(n/a+1)\) crossings. The prime comparison therefore gives at most \(O(\xi a/\log a)+o(a/\log a)\) primes satisfying it whenever \(n\le Y(a)\). This contradicts the full prime interval for \(\xi\) sufficiently small and large \(a\). Thus \(n>Y(a)\) and
\[
 \log a\ll (\log n)^{2/3}(\log\log n)^{1/3}. \tag{5}
\]

The same comparison yields a much stronger **pair separation** bound. Group support candidates in any dyadic lower-argument scale \(A\le a\le2A\), and take \(H=o(A)\) a uniform integer upper bound for \(h\) from (3). Every prime \(q\in(A/2,A]\) divides some label in each candidate suffix, so each \(n\bmod q\) is in \(\{0,\ldots,H-1\}\). For two candidates let \(d=|n-n'|>0\); then \(\|d/q\|\le H/q=o(1)\) for every such prime. The range \(H<d<A/3\) is impossible since each \(q>A/2\) has both \(d>H\) and \(q-d>A/6>H\). For \(A/3\le d\le Y(A)\) the same reciprocal comparison and fixed smoothing apply to \(d/t\), since \(d/A\ge1/3\) still bounds the number of crossings divided by the derivative. This range too is impossible for sufficiently large \(A\). Thus every pair of candidates in this scale has either \(d\le H\) or \(d>Y(A)\). In an interval of diameter at most \(Y(A)\), all candidate pairs are at distance at most \(H\), so there are at most \(H+1\) candidates. Covering a dyadic row interval \([X,2X]\) by such boxes gives the bound
\[
 O((H+1)(1+X/Y(A)))
\]
on candidates in each lower-argument scale, with the same conclusion if \(Y(A)>X\).

Finally write \(L=\log X\) and set \(A_0=\exp(L^{2/5}(\log L)^{3/5})\). For \(a\le A_0\), every candidate is \(A_0\)-smooth. The classical uniform smooth-integer estimate ([Hildebrand–Tenenbaum, *Integers without large prime factors*](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf)) gives
\[
 \Psi(2X,A_0)\le X\exp[-c_2 L^{3/5}(\log L)^{2/5}],
\]
since \(u=\log(2X)/\log A_0\) tends to infinity here, \(u\log u\asymp L^{3/5}(\log L)^{2/5}\), and the smoothness threshold is within the standard Dickman asymptotic range. For all larger dyadic \(a\)-scales, \(\log Y(A)\gg L^{3/5}(\log L)^{2/5}\), \(\log(H+1)=O(\log A)=o(\log Y(A))\), and \(H+1=X^{o(1)}\) by (5). Their box bound therefore sums to the same stretched-log saving (only \(O(\log X)\) scales). A dyadic sum over row intervals yields (2), with rows below \(\sqrt X\) bounded trivially. This uses the exact contiguous residue constraints in (1), not merely the fact that candidates are smooth.


## 5. Subpolynomial support-candidate count using certified classical abc

Added 22 December 2026. With classical abc as the same [externally certified input](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture) used in the [weighted factorial-tier theorem](factorial-weighted-first-power-tiers.md), the upper bound (2) improves to
\[
 \#\{(a,H,N):\,2\le a<N,\ 1\le H<a,\ N+H\le X,\
             \operatorname{rad}(\textstyle\prod_{i=1}^H(N+i))
                       =\operatorname{rad}(a!)\}
                  =O_\epsilon(X^\epsilon)\quad(\epsilon>0). \tag{6}
\]
Thus even all support-candidate triples, without imposing rational consistency or ordered residues, have subpolynomial count. In particular (6) applies to every \(n\le X\) that is in \(F_{\ell+1}^{(\ell)}\) for just one prime \(\ell>n\), and hence to every \(n\) in the set in (2). This is not the universal implication in Problem 1.

To prove (6), put \(F=\prod_{i=1}^H(N+i)\), \(M=N+H\). The support equality gives \(\log\operatorname{rad}(F)=\vartheta(a)\le H\log M\). The prime number theorem implies \(a\ll H\log M\). Since \(H<a<N\), \(M\asymp N\). For primes \(p>H\log^2 N\), we have \(p>a\) eventually, so no such prime divides \(F\). The proof of Tao's Lemma 4.2 (cited in the companion weighted-tier theorem, §1) therefore applies unchanged with even stronger forbidden-prime constraints: the interval is primeless and primes beyond \(\max(a,H)\) do not divide a term at all. It follows that \(H,a=X^{o(1)}\) uniformly in the dyadic range \(X/2<M\le X\). Alternatively, the uniform bound (5) already gives this conclusion for the support candidates.

Fix \(0<\delta<1/4\). Exactly as in §§2–3 of the companion weighted-tier theorem, apply the fixed-degree polynomial radical consequence of abc to successive disjoint blocks of a sufficiently large **fixed** length. After choosing a fixed \(H_0(\delta)\) and then \(X\) sufficiently large, the resulting logarithmic radical bound is
\[
 \log\operatorname{rad}(F)\ge(1-\delta)H\log X
                \qquad (H\ge H_0).
\]
The overcount from primes dividing more than one block is \(O(H\log(2H))=o(H\log X)\), which is absorbed in the choice of slack. Since \(\operatorname{rad}(F)=\operatorname{rad}(a!)\),
\[
 S:=\sum_{H<p\le a}\log p
   =\log\operatorname{rad}(F)-\vartheta(H)
                 \ge(1-2\delta)H\log X.
\]
Also \(S\le H\log X\). Every such prime \(p\) restricts \(N\bmod p\) to the \(H\) residues \(-1,\dots,-H\). For fixed \(a,H\), partition the starts into intervals of diameter at most \(X^{1-3\delta}\). The pairwise difference larger-sieve inequality of §3 in the companion note gives at most \(H/\delta\) permissible starts in each interval, because \(S/H-(1-3\delta)\log X\ge\delta\log X\). Thus there are \(O_\delta(HX^{3\delta})\) starts for each \(a,H\). Their number of parameter choices is \(X^{o(1)}\), proving \(X^{3\delta+o(1)}\) support-candidate triples in the large-length case.

For \(H<H_0\), we have \(a=O_{H_0}(\log X)\), so \(N+1\le X\) is \(y\)-smooth with \(y=C_{H_0}\log X\). For any fixed \(0<\sigma<1\), Rankin's elementary bound gives
\[
 \Psi(X,y)\le X^\sigma\prod_{p\le y}(1-p^{-\sigma})^{-1}
           = X^{\sigma+o(1)},
\]
since the logarithm of the Euler product is \(O_\sigma(\sum_{m\le y}m^{-\sigma})=O_\sigma(y^{1-\sigma})=o(\log X)\). There are only \(O_{H_0}(\log X)\) possible \(a,H\) for each start. Choosing \(\sigma\) and \(\delta\) sufficiently small in terms of \(\epsilon\), and summing dyadic ranges, proves (6).

Finally, the support proof in §1 applies as soon as \(\ell>n\) (not merely to arbitrarily large primes): a total weight \(\ell\) is excluded by Theorem 2.1 since \(n\) is not an \(\ell\)-th power, and all positive valuations in the active suffix labels or in \(a!\) are strictly less than \(\ell\). A unique owner of a prime above \(a\) cannot save its nonzero complementary weight modulo the prime \(\ell\). Thus every large-exponent candidate is counted by (6). This is a strengthening of the support sparsity statement, relying on the named certified theorem; an independent AI mathematical audit passed. It does not prove that any of these sparse candidates fails or satisfies membership for every smaller prime.
