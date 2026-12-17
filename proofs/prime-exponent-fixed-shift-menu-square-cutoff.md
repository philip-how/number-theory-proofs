# A fixed menu of shifts with paired prime-exponent square cutoffs

*Research note, 17 December 2026. AI-assisted derivation. This is a prime-exponent finite-menu extension of the [integer-row lattice cutoff](shifted-powers-primitive-lattice-square-cutoff.md), not a proof of fixed-shift squarefree infinitude.*

For every fixed \(A>0\) and every fixed \(K_0\), there is a fixed finite menu of distinct positive exponents \(j\) such that a positive upper relative density of prime exponents \(r\) has a single fixed \(j\) from the menu with the following property: neither \(2^r+3^j\) nor \(2^r-3^j\) is divisible by \(p^2\) for a prime \(p\le Ar\), except possibly at primes \(p>K_0\) that are Wieferich to both bases 2 and 3. Indeed on each sufficiently large dyadic block one has a positive proportion of good pairs from the product of prime rows and the menu. The menu size may be made arbitrarily large, with the same lower bound for the proportion of good pairs.

Choose a large fixed \(K\ge\max(K_0,5)\), and put \(M=\operatorname{lcm}_{p\le K}p(p-1)\), over primes. Use the \(m\) shifts \(j=M3^s\) for \(1\le s\le m\). After \(K\) and \(A\) are fixed, choose \(m\) large in terms of \(A\), and let \(J\) be the largest selected shift exponent. Every \(j\) is \(K\)-smooth, so \(\gcd(r,j)=1\) for prime \(r>K\).

## Smaller primes

At \(p=2,3\) neither expression has a square factor for large \(r\). For \(5\le p\le K\), \(3^j\equiv1\pmod{p^2}\); the order of 2 modulo \(p^2\) is greater than 2. The residues of \(r\) that could give \(2^r=\pm1\) are zero or half the order, neither a unit. For large prime \(r\) these possibilities are excluded. For \(p>K\) Wieferich to base 2 but not 3, the Fermat quotient of \(3^j\) modulo \(p\) is nonzero because \(p\nmid j\), whereas that of \(2^r\) is zero, ruling out both signs.

For a non-Wieferich \(p\) to base 2, let \(d_p=\operatorname{ord}_p(2)\). At each fixed \(j\) there are at most two residue classes modulo \(p d_p\) of hits for the two signs combined. If \(K<p\le X^{1/4}\), then \(p d_p\le X^{1/2}\), and each nonunit class supplies no prime \(r\in[X,2X]\) for large \(X\). Brun–Titchmarsh on the unit classes bounds the number of small-prime contacts by
\[
 \ll m\,\frac X{\log X}\sum_{p>K}\frac1{\varphi(p d_p)} .
\]
The tail tends to zero: \(d_p\gg\log p\), and the standard totient lower bound gives \(\varphi(p d_p)\gg p\log p/\log\log p\); sum over primes. Fix \(K\) large enough that these contacts cost less than a tenth of the available pair count asymptotically.

## Larger primes and the primitive lattice

For \(X^{1/4}<p\le2AX\) non-Wieferich to base 2, any hit for either sign lies in the same lattice of integer pairs \((r,j)\) satisfying \(2^{2r}3^{-2j}\equiv1\pmod{p^2}\). Its index is at least \(p t_p/2\), where \(t_p=|\langle2,3\bmod p\rangle|\): the unsquared image modulo \(p^2\) has at least \(p\) elements above each element of the image modulo \(p\), since 2 is ordinary, and squaring drops the image size by at most two. Primitive positive lattice points on equal rays coincide. Order the points in \([X,2X]\times[1,J]\) by slope and use the triangles from the origin between consecutive points. Their interiors are disjoint, each has area at least half the lattice determinant, and their total area is at most \(2XJ\). Thus each prime has at most \(1+8XJ/(p t_p)\) contacts even before filtering for prime exponents or the chosen \(j\)'s.

An elementary relation-box bound gives \(t_p\gg(\log p)^2\): among \(\ll t_p\) monomials in a two-dimensional box of side \(\asymp\sqrt{t_p}\), choose more than \(t_p\) to get a repetition, whose nonzero binomial marker is divisible by \(p\). Therefore
\[
 \sum_{X^{1/4}<p\le2AX}\left(1+\frac{8XJ}{p t_p}\right)
 \le \pi(2AX)+O\!\left(\frac{XJ}{\log^2 X}\right).
\]
For fixed \(J\) the error is \(o(X/\log X)\), and taking \(m\) large relative to \(A\) makes the singleton cost \(\pi(2AX)\) a small fraction of the \(m(1+o(1))X/\log X\) pairs. Thus many pairs remain in every large block. Since the menu is fixed, some single \(j\) occurs with at least a fixed relative proportion of good prime rows in infinitely many blocks. Averaging also allows arbitrarily many menu shifts on a positive proportion of the same prime rows by enlarging \(m\). The larger isolated squares and the common-Wieferich tail are not covered.

## Fixed almost-prime exponents

For every fixed \(k\ge1\) the argument also applies to exponents \(n\) with exactly \(k\) prime factors counted with multiplicity, all larger than \(K\). It gives the same conclusion at the larger cutoff \(A n(\log\log n)^{k-1}\), on a positive upper relative density within these rows. The same fixed menu can be used after enlarging \(K,m\) as functions of \(k,A,K_0\).

The exact small-prime exclusion still holds because the prime factors of \(\operatorname{ord}_{p^2}(2)\) are \(\le K\) for \(p\le K\), whereas \(n\) is coprime to that order. Also \(\gcd(n,j)=1\), so the primitive triangle bound is unchanged. For ordinary \(p\) in the smaller-prime estimate, restrict to \(p\le X^{1/(4k)}\), so \(Q=p d_p\le X^{1/(2k)}\). In a residue class \(n\equiv a_0\bmod Q\), write \(n=us\) with \(s\) the largest prime factor, \(s\ge X^{1/k}>Q\), and \(u\) a product of \(k-1\) primes. For fixed \(u\), let \(g=\gcd(u,Q)\). If \(g\nmid a_0\) there is no solution. Otherwise \(s\) lies in a single class modulo \(Q/g\), necessarily a unit class for any solution because \(s>Q\). Brun–Titchmarsh applies on the interval for \(s\) of length \(X/u\ge X^{1/k}/2\), giving
\[
 \ll_k \frac{Xg}{u\,\varphi(Q)\log X}
\]
choices, using \(\varphi(Q)/\varphi(Q/g)\le g\). For each prime factor of \(u\) not dividing \(Q\), its occurrence contributes its reciprocal to \(g/u\); factors dividing \(Q\) can each be bounded by weight 1. Summing over all ordered \(k-1\) prime factors up to \(2X\) therefore costs
\[
 \sum_u g/u\le\big(\omega(Q)+O(\log\log X)\big)^{k-1}.
\]
The \(k=1\) case is interpreted as one empty product. The upper bound for small-prime contacts across the shifts is consequently
\[
 \ll_k m\,\frac{X(\log\log X)^{k-1}}{\log X}
 \sum_{p>K}\frac{(1+\omega(p d_p))^{k-1}}{\varphi(p d_p)} .
\]
This tail converges. For fixed \(k\) the summands are bounded by \(O_k((1+\log d_p)^{k-1}\log\log(3d_p)/(p d_p))\); using \(d_p\gg\log p\) and eventual decrease of the quotient in \(d_p\) gives a summable \((\log\log p)^{O_k(1)}/(p\log p)\) over primes.

The larger-prime angular error remains \(O_k(XJ/\log^2X)\). Its singleton term is \(\pi(2AX(\log\log(2X))^{k-1})\), of the same scale as the row count. Landau's fixed-almost-prime asymptotic gives \((1+o(1))X(\log\log X)^{k-1}/((k-1)!\log X)\) rows in \([X,2X]\); omitting prime factors \(\le K\) changes only a lower-order term. Choose \(K\) large and then \(m\) sufficiently large against the singleton term. The same counting and pigeonhole step proves the conclusion. This still does not handle the large-square tail for any single fixed shift.


## An explicit cutoff for the single fixed shift \(+3\)

Fix \(k\ge1\). Among integers with \(\Omega(n)=k\), the lower relative density of those for which no ordinary prime square \(p^2\) divides \(2^n+3\) for
\[
 p\le \frac{27}{10(k-1)!}\,n(\log\log n)^{k-1}
\]
is greater than \(1\%\). Here ordinary means that \(p\) is not Wieferich to base 2, i.e. \(2^{p-1}\not\equiv1\bmod p^2\). The omitted nonordinary square factors and larger ordinary squares remain unrestricted by this bound. No unrestricted squarefree statement follows.

Use the finite local survival bound \(\rho>0.79239\) for unit classes and the candidate prime density bound \(\kappa<0.288858\) established in [the fixed-shift prime-exponent sieve, Sections 2–3](ordinary-square-sieve-prime-exponents.md). For any fixed modulus, \(\Omega(n)=k\) rows are asymptotically uniform on unit classes. One can see this directly on a proportional interval \([\eta X,X]\): up to a lower-order error, all but the largest prime factor are at most \(X^{1/(2k)}\); the excluded cases have two large factors and their count is bounded by the preceding largest-prime sum with one reciprocal prime sum restricted to \([X^{1/(2k)},X]\), which is \(O_k(1)\) instead of \(O(\log\log X)\). Nonunit classes involve one of finitely many prime factors and are lower order, by Landau's asymptotic with \(k-1\) factors (or trivial for \(k=1\)). The fixed-modulus prime number theorem in progressions now gives the same main count for each unit class of the largest prime, with uniform relative error since the relevant endpoints are \(\gg_\eta X^{1/2}\). Each admissible cofactor is invertible and permutes those classes.

Thus the finite density bound \(\rho\) applies unchanged for any fixed finite cutoff on these exponent rows. For medium ordinary primes through \(X^{1/(4k)}\), the previous convergent-tail almost-prime estimate lets us pass from any finite cutoff to the growing one with arbitrarily small additional loss, just as on prime rows.

For larger ordinary primes, the \(X/(p d_p)\) part of the class count costs \(O_k(X/\log^2X)\), using \(d_p=|\langle2,-3\bmod p\rangle|\gg\log^2p\) at a hitting prime. For the \(+1\) part, only primes passing the finite Kummer membership tests defining \(\kappa\) need be counted. Indeed, if \(2^n=-3\bmod p\) and \(n\) is coprime to the fixed primes used in those tests, membership of 2 and \(-3\) in each tested power subgroup must agree: raising to \(n\) is invertible on the corresponding finite cyclic quotient. The excluded exponents that have one of those fixed prime factors are lower order. Coprimality with the whole of \(p-1\) is not needed.

Let \(T=X(\log\log X)^{k-1}/((k-1)!\log X)\), take \(\eta=10^{-3}\), and use \(Y=2.7T\log X\) as the prime cutoff. Then \(\pi(Y)=(2.7+o(1))T\), and the lower bound on the good rows is \(((1-\eta)\rho-2.7\kappa-o(1))T>0.0116T\) for sufficiently large \(X\) (with strict room in the constants). The fixed block cutoff \(Y\) dominates the displayed moving cutoff for every row under consideration.


## Refinement of the finite Kummer tests

The coefficient \(2.70\) in the fixed \(+3\) cutoff can be raised to **\(2.76\)**, still for more than one percent of every fixed almost-prime layer. This only improves the explicit constant; the exponents of the cutoff and the omitted classes of squares are unchanged.

For uniform residues in a cyclic group of prime-power order \(\ell^e\), the probability that two residues agree in all their membership tests for power subgroups is
\[
 f_\ell(e)=\frac{\ell-1}{\ell+1}+\frac{2}{(\ell+1)\ell^{2e}}.
\]
This follows by squaring and summing their truncated valuation probabilities. Use tests through \(2^8\) in the class \(p\equiv1\bmod24\), comparing square roots of \(2,-3\); leave classes \(5,7,11\bmod24\) as before. For \(p\equiv1\bmod3\) use tests through \(3^6\), and use tests through \(\ell^2\) for every prime \(5\le\ell\le1000\). The refined density bound is
\[
 \kappa'=\left(\frac14+\frac{(1+A)B_0}{8}\right)
 \prod_{5\le\ell\le1000\atop\ell\ {\rm prime}}
 \left(\frac{\ell-2}{\ell-1}+\frac{f_\ell(1)}{\ell}
              +\frac{f_\ell(2)}{\ell(\ell-1)}\right)
 <0.283026 ,
\]
where
\[
 A=\sum_{e=3}^7 2^{2-e} f_2(e-1)+2^{-5}f_2(7),\qquad
 B_0=\sum_{e=1}^5 (2/3^e) f_3(e)+3^{-5}f_3(6).
\]
These averages use the cyclotomic strata of \(p-1\). Conditional on \(p\equiv1\bmod24\), \(v_2(p-1)=e\) has weight \(2^{2-e}\) for \(e\ge3\), and the square-root tests run one step lower. Conditional on \(p\equiv1\bmod3\), the weights are \(2/3^e\). The cubic test is active in the classes \(1,7\bmod24\) only, and the 2- and 3-adic strata within those classes are independent by CRT. The displayed rational expression can be multiplied directly (\(A\) is about \(0.357143402100\), \(B_0\) about \(0.538461539653\), and the odd-prime product about \(0.829143807979\)).

The requisite Kummer classes are independent over the cyclotomic field containing all roots of unity used. For the two square roots, valuation at 3 detects \(\sqrt{-3}\), since its order at a prime above 3 is \(3^5\) there. The other root \(\sqrt 2\) cannot be a square in an abelian field over \(\mathbf Q\), since a real fourth root of 2 generates a non-Galois field. For odd \(\ell\), a nontrivial rational combination \(2^u(-3)^v\) with at least one exponent not a multiple of \(\ell\) has a real \(\ell\)-th root generating a non-Galois field of degree \(\ell\); no root lies in the cyclotomic field. Independence lifts from powers \(\ell\) to the tested higher powers by reducing exponents modulo \(\ell\), then dividing them by \(\ell\) and absorbing the root-of-unity factor. The tested radicals at different prime powers have extensions of coprime degrees over the cyclotomic field, so are linearly disjoint. On cyclotomic strata where a test is active, each lifted Kummer value is uniform for the two bases; this is the same Chebotarev calculation as in the original tests. The larger finite set of testing primes can still be discarded from the exponent factorizations at lower-order cost. The same subtraction now gives \(.999\rho-2.76\kappa'>0.0104\).

## A separate first-power exclusion on prime rows

For almost every prime exponent \(r\), the rows have no prime divisor \(p\le r^{5/3}/g(r)\) satisfying \(r\mid p-1\) but \(r\nmid\operatorname{ord}_p(2)\), for any fixed positive function \(g(r)\to\infty\). For \(X\le r\le2X\), write \(p-1=br\). The joint tame order of \(2,-3\) at a hitting prime is \(\operatorname{ord}_p(2)\), and by the stated hypotheses this order divides \(b=o(X^{2/3})\). The [two-base relation-box estimate](large-exact-once-prime-divisors-fixed-shifts.md) bounds the total log weight of primes here by \(O(B^{3/2})\) when \(b\le B\). Also \(p<X^2\) for large \(X\), so at most one prime \(r\in[X,2X]\) divides \(p-1\). Dividing by \(\log X\) proves the claim on dyadic blocks and hence in relative natural density. This concerns only the order subclass with \(r\mid p-1\); the generic class \(r\nmid p-1\) is not covered.
