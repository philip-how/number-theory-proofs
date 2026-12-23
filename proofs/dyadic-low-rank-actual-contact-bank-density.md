# Complete low tame-rank contact bank and simultaneous ordinary-square density for four fixed odd shifts

*AI-assisted partial result, 23 December 2026. The result is about actual prime-square contacts, but still leaves large-rank Wieferich owners and very large ordinary first hits uncontrolled. It does not settle fixed-shift squarefree infinitude.*

For \(t\in\{3,-3,5,-5\}\), write \(F_t(n)=2^n-t\), and let \(d_p=\operatorname{ord}_p(2)\) for odd primes \(p\). Fix \(D=50000\). We compute **every** possible \(p^2\mid F_t(n)\) class of true tame rank \(d_p\le D\), at **every** prime height. Complete support prime factorization of the rank gcd, actual phase lift, exact primality checks, and a second primitive-gcd stripping route give a finite bank for each sign. This differs from the previous finite-cover restrictions: it supplies all actual periodic square contacts in the prescribed rank range, not just upper capacities.

For every fixed \(0\le\eta<1\), let \(A_\eta(X)\) be the count of \(1\le n\le X\) for which each of the four \(F_t(n)\) has no prime square at any rank \(d_p\le D\), and no ordinary square owner with \(p\le X(\log X)^\eta\). We give an unconditional explicit positive lower bound for \(\liminf A_\eta(X)/X\). This is a growing-height, genuine integer-row statement; the residual possible owners are high-rank Wieferich primes or ordinary primes exceeding that cutoff. The latter are not controlled merely by periodic-set measure. Any conjectural assumption removing those two tails would change the scope, so no full squarefreeness is inferred.


The exact computation has **18,675 signed first-depth contact records** on 7,718 distinct rational primes. Exactly 18,671 records have a square phase; all four other sign-prime records are known Wieferich primes with *no* actual square phase. Thus in this rank range every square contact in the four shifts is ordinary, unconditionally. The complete bank's largest supporting prime for shifts 3 is \(49,398,961\), for shifts 5 is \(85,593,331\). The maximum first square phase (canonical residue) can nevertheless exceed \(10^{12}\).

| Sequence | Supporting primes | Actual square classes | Clear exponents through \(10^6\), rank \(\le50000\) only | Upper union density numerator (denominator \(10^{12}\)) |
|---|---:|---:|---:|---:|
| \(2^n-3\) | 4,660 | 4,659 | 922,419 | 77,579,213,925 |
| \(2^n+3\) | 4,659 | 4,657 | 882,133 | 117,865,984,809 |
| \(2^n-5\) | 4,673 | 4,672 | 810,285 | 189,709,886,863 |
| \(2^n+5\) | 4,683 | 4,683 | 759,649 | 240,346,152,619 |
| All four simultaneously | — | — | 491,944 | 508,133,050,223 |

The simultaneous coverage bound accounts for actual compatible CRT anchor phases, not just the sum of the four individual bounds. The 20-anchor computations rounded upward throughout. In particular the analytic tail bound below shows
\[
 \liminf_{X\to\infty}\frac{A_\eta(X)}X
 \ge 1-\frac{508133050223}{10^{12}}-4(0.000035)
 =0.491726949777.
\]
The four individual lower bounds for the same clearance are respectively \(0.922385786075,\ 0.882099015191,\ 0.810255113137,\ 0.759618847381\). Because the true-period extension in §4 costs only another \(o(X)\) endpoint term, these constants hold with that additional clearance as well. None of the million-row counts is a full squarefree certification; they use the explicitly stated rank range.

## 1. Exact low-rank contact bank

For each \(d=2,\ldots,D\) and signed target \(t\), define
\[
 G_d(t)=\gcd(\Phi_d(2),t^d-1),
\]
and delete every factor whose prime base divides \(d\). Every prime \(p\) with actual tame rank \(d\) and a contact \(2^n=t\bmod p\) must divide this primitive part of \(G_d(t)\). Indeed \(p\nmid d\) because \(d\mid p-1\); \(p\mid 2^d-1\) but no \(2^e-1\) for a proper divisor \(e\mid d\), hence \(p\mid\Phi_d(2)\). Also \(t^d=1\bmod p\). Conversely every prime divisor of the stripped gcd has exact order \(d\) (or verify both \(2^d=1\bmod p\) and \(2^{d/q}\ne1\bmod p\) for every prime \(q\mid d\)), and \(t\) belongs to its unique order-\(d\) subgroup. Thus the complete factor lists are exactly the supporting first-depth primes. Order 1 is impossible for odd \(p\).

The cyclotomic values are computed by the exact divisor recursion \(\Phi_d(2)=(2^d-1)/\prod_{e\mid d,e<d}\Phi_e(2)\). For signs, \((-c)^d-1=c^d-1\) for even \(d\) and \(-(c^d+1)\) for odd \(d\). A second arithmetic route instead starts with \(\gcd(2^d-1,t^d-1)\) and removes, repeatedly to completion, every common prime factor with \(2^{d/q}-1\) for \(q\mid d\) prime. The remaining prime powers have exactly rank \(d\), since every proper divisor of \(d\) divides \(d/q\) for some such \(q\). These prime powers agree with the stripped cyclotomic gcd: when a prime is primitive it cannot divide the other cyclotomic factors, so its exponent in \(2^d-1\) is exactly its exponent in \(\Phi_d(2)\). Both algorithms use integers. All factorizations are independently checked by primality and repeated division to residual 1.

Once \(p,d,t\) are known, compute the actual unique \(0\le r<d\) such that \(2^r=t\bmod p\), using baby-step giant-step and checking the modular equality directly. If \(2^d\not\equiv1\bmod p^2\), the ordinary period is \(T=pd\); writing \(2^d=1+pu\bmod p^2,\ t2^{-r}=1+pv\bmod p^2\), the unique square phase is \(a=r+d(vu^{-1}\bmod p)\). If \(2^d=1\bmod p^2\), it is Wieferich and has square period \(T=d\) if \(t^d=1\bmod p^2\), and no square phase if that test fails. The target is then in the unique order-\(d\) subgroup modulo \(p^2\), so the phase is \(r\). Every phase is checked by direct exponentiation modulo \(p^2\). This specifies each actual class \(n=a\bmod T\) and its exact period, with no prime-height cap. The prime 2 does not divide the odd \(F_t(n)\) for \(n\ge1\).

## 2. A true-rank reciprocal-period tail, rather than prime-height tail

This argument holds for any fixed integer base \(b\ge2\), with \(d_p=\operatorname{ord}_p(b)\) and \(p\nmid b\). Uniformly as \(D\to\infty\),
\[
 \sum_{p:d_p>D}\frac1{p d_p}\le\frac{\log 2+o(1)}D. \tag{1}
\]
Indeed \(p>D\). For \(D<p\le D^2\), bound by \(D^{-1}\sum_{D<p\le D^2}1/p=(\log2+o(1))/D\) by Mertens.

For a shell \(P<p\le2P\), \(P\ge D^2\), the primes with \(d_p>\sqrt P\) have total contribution \(O(1/(\sqrt P\log P))\) by the prime upper bound. For the others split orders into dyads \(U/2\le d_p<U\) with \(U\le2\sqrt P\). Every such prime divides \(\prod_{1\le j\le U}(b^j-1)\), of log-size at most \(U(U+1)\log b/2\). Hence the weight in that range is at most \((U+1)\log b/(P\log P)\). Summing dyadic \(U\) bounds it by \(5\log b/(\sqrt P\log P)\). Sum over \(P=2^jD^2\) to get \(O_b(1/(D\log D))\). This proves (1) without any information on exceptional Fermat quotients. It bounds all primes, and in particular ordinary supporting primes for any fixed signed target.

For base 2 the explicit [Rosser–Schoenfeld inequalities (3.5),(3.6)](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-6/issue-1/Approximate-formulas-for-some-functions-of-prime-numbers/10.1215/ijm/1255631807.pdf) give \(\pi(x)<1.25506 x/\log x\) and \(\pi(x)>x/\log x\) for \(x\ge17\). In particular \(\pi(2P)-\pi(P)<1.51012 P/\log P\). Partial summation on \((D,D^2]\) gives the upper endpoint bound
\[
 \sum_{D<p\le D^2}\frac1p
 \le1.25506\left(\frac1{2\log D}+\log2\right)
\]
(dropping the negative lower endpoint). On \(P<p\le2P\) the large-order contribution is at most \(1.51012/(\sqrt P\log P)\), the other contribution at most \(5\log2/(\sqrt P\log P)\); the sum is less than \(5/(\sqrt P\log P)\). Thus
\[
 \sum_{p:d_p>D}\frac1{p d_p}
 \le\frac1D\left[1.25506\left(\frac1{2\log D}+\log2\right)
             +\frac{5}{2\log D\,(1-1/\sqrt2)}\right]
 <0.000035\quad(D=50000).                                    \tag{2}
\]
For example the last strict numerical bound follows already from \(\log50000>10.8,\ \log2<0.694,\ 1-1/\sqrt2>0.292\). This is a reciprocal-*rank* cutoff: it is much smaller than the \(O(D^{-1/2})\) estimate obtained by treating every \(p>D\) alike.

## 3. Transfer to actual integer rows

For the finite bank from §1 we compute an exact upper bound \(U_{\mathcal T}\) for its union density for each subset of targets \(\mathcal T\). Select a small set of anchor classes and compute their union and relative overlap with each remaining class by exact inclusion-exclusion and CRT. Round each contribution upward in units \(10^{-12}\). This is the exact signed-phase method of [the previous fixed-shift phase note](dyadic-fixed-shift-exact-phase-barrier.md), but uses the entire attained rank bank rather than a bounded prime range and a bound on finite covers. Since this bank is finite, its union has a natural density equal to its periodic density, at most \(U_{\mathcal T}\).

For all additional ordinary primes of rank \(d_p>D\) restricted to \(p\le X(\log X)^\eta\) there is at most one square-contact class per prime and target, of period \(p d_p\). Each class has at most \(X/(p d_p)+1\) elements in \([1,X]\). The union upper bound divided by \(X\) is therefore
\[
 |\mathcal T|\sum_{p:d_p>D}\frac1{p d_p}
       +O_\mathcal T\left(\frac{\pi(X(\log X)^\eta)}X\right)
 \le0.000035|\mathcal T|+o(1).
\]
The endpoint error is \(o(1)\) precisely because \(\eta<1\), irrespective of whether phases happen near the start of their periods. This proves a lower natural-density bound \(1-U_{\mathcal T}-0.000035|\mathcal T|\) for simultaneous low-rank and restricted ordinary-height clearance.

The construction and analytic estimate never assume a squarefree conjecture or a Wieferich classification. The exact rank bank tests the actual nonordinary primes as well as ordinary ones in rank ≤50000. At higher rank, arbitrary common-Wieferich contacts and large ordinary first hits may still cover more exponents. This is a rigorous partial density result, not a claim of full squarefree density.

## 4. Simultaneous true-period cutoff for these independent shifts

One may strengthen the ordinary-height cutoff by simultaneously eliminating all ordinary square owners of true period
\[
           T=p d_p\le W(X),\qquad W(X)=o((X\log X)^{5/3}).
\tag{3}
\]
The same lower-bound constant \(1-U_{\mathcal T}-0.000035|\mathcal T|\) remains valid. In fact a support count of \(O_{\mathcal T}(Y^{3/5}/\log Y)\) holds for ordinary periods \(T\le Y\), even if one counts all supporting primes regardless of their actual square phase.

To recall the elementary rank argument, for \(c=3,5\) the numbers 2 and \(c^2\) are multiplicatively independent. At any signed support prime (\(2^n=\pm c\bmod p\)), \(c^2\) lies in the order-\(d_p\) subgroup of 2. For ranks \(d_p\le Z\), take the \((\lfloor\sqrt Z\rfloor+1)^2>Z\) monomials \(2^i c^{2j}\) with \(0\le i,j\le\lfloor\sqrt Z\rfloor\). Some pair coincides modulo \(p\); its difference after canceling common factors is one of \(O(Z)\) nonzero signed rational numerators of log-size \(O_c(\sqrt Z)\). Their absolute product therefore has log-size \(O_c(Z^{3/2})\), divisible by every supporting prime of rank at most \(Z\) at least once. Split supporting \(p d_p\le Y\) at \(p=Y^{3/5}\). Smaller primes give \(O(Y^{3/5}/\log Y)\) by the prime upper bound; larger ones have \(d_p<Y^{2/5}\), so each contributes at least \((3/5)\log Y\) to a product of log-size \(O(Y^{3/5})\). Sum the two fixed choices \(c=3,5\). This yields the endpoint count.

The ordinary owners of (3) with rank \(d_p>D\), together with those of the height cutoff in §3, have their multiplicity term bounded by the same true-rank reciprocal-period sum (2). Their combined added endpoint count is bounded by
\[
 O\bigl(\pi(X(\log X)^\eta)+W(X)^{3/5}/\log(2W(X))\bigr)=o(X).
\]
This proves (3) without changing the density constant. It allows, for example, \(W(X)=X^{5/3}\), and fixed powers of \(X\) strictly smaller than \(5/3\). The larger-than-row-period singleton tail remains outside (3), not eliminated.


## Reproduction and exact certificates

Run the [Python cyclotomic contact-bank constructor](../code/dyadic-low-rank-contact-bank.py) (using SymPy for candidate factorizations), the independent [GMP raw primitive-gcd checker](../code/dyadic-low-rank-contact-gcd.cpp), and the [independent factor/phase verification](../code/dyadic-low-rank-contact-verify.py) with PARI/GP installed. Compile the C++ program with **g++ -O3 -std=c++17 ... -lgmpxx -lgmp** and run it, directing stderr to **rank-bank-output/raw_gcd.log**, as the verifier checks its completion marker. The latter verifier independently checks that each gcd strips completely into the recorded prime factors, proves each of the 7,718 distinct primes using PARI's rigorous isprime, verifies orders by the prime-factor tests on d, and checks every exact tame and square phase. Both full methods completed at d=50000 with exactly 18,675 records; maximum primitive gcds were 4,348,114,583,017 at d=3516 for either sign of 3, and 2,213,360,772,835,549 at d=47236 for either sign of 5. The [union checker](../code/dyadic-low-rank-contact-union.py) verifies the tabulated integer coverage bounds using 12, 16 and 20 anchor classes and records the strongest. Candidate bank JSON SHA-256 was 50b2dedd34cfdf07372b1ecb6f5ec4d5374d54c323fd65193a64cc64dd472e12 and the independent GMP raw-gcd TSV SHA-256 was 421df89668f8d606a09de12a9890adbffe3a341794602434bc1ccc15a17a5dbd. These reproducible files contain only mathematical prime-contact records. No external Wieferich-search completeness assumption enters this result.
