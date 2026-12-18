# Companion cones in the prime-exponent order-drop branch

*AI-assisted note for the fixed +3 case of Erdős #1102. No claim of priority. The covering results below apply to actual first-power factors in the indicated branches, but not to unrestricted square witnesses or fixed-shift squarefree infinitude.*

## Reduction and a uniform counting bound

For a prime exponent \(n\) and a prime \(p>3\) dividing \(2^n+3\), put \(d=\operatorname{ord}_p(2)\) and \(e=\operatorname{ord}_p(-3)\). The actual first-power equality \(2^n=-3\) in \(\mathbb F_p^\times\) gives
\[
 e=\frac d{\gcd(d,n)}.
\]
Consequently either \(e=d\), or \(d=ne\) and \(n\mid p-1\). In the latter branch write
\[
 p=1+nv,\qquad v=(p-1)/n=e(p-1)/d.
\]
In fact any actual pair with \(p=1+nv\), even if \(n\nmid d\), satisfies \(p\mid(-3)^v-1\) by Fermat’s little theorem. Thus all exclusions below for a companion \(v=(p-1)/n\) cover genuine order drop, but some cover more. They apply equally to actual factors, ordinary squares, and common-Wieferich squares; no square-period hypothesis is used.

Fix an integer \(b\ge1\) and a prime \(\ell\). For prime rows \(X<n\le2X\), consider \(v=b\ell^j\) with \(j\ge0\). With \(Y\ge X\), the number of rows with such an actual factor \(p\le Y\) is
\[
 O_{b,\ell}\left(\frac{X}{\log^2 X}
       \left[1+\log_+\!\left(\frac{Y\log X}{X^2}\right)\right]\right),
 \qquad \log_+(z)=\max(0,\log z).
\]
For \(v\le X/\log X\), each \(p>X\) divides the fixed nonzero integer \((-3)^v-1\) of log size \(O(v)\), and determines at most one row through \(n=(p-1)/v\). The geometric sum over these \(v\) costs \(O_{b,\ell}(X/\log^2 X)\). For any remaining \(v\), count prime pairs \(n,vn+1\) without imposing the divisibility condition. The standard two-linear-form Selberg upper sieve gives
\[
 \#\{X<n\le2X:n,\ vn+1\ {\rm prime}\}
 \ll \frac{v}{\varphi(v)}\frac{X}{\log^2 X}
 \ll_{b,\ell}\frac{X}{\log^2 X}.
\]
The uniformity in the coefficient \(v\) comes from sieving the integer parameter \(n\) on an interval of length \(X\). At each prime \(q>2\) there are two forbidden classes unless \(q\mid v\), in which case just one; the corresponding adjustment is \(O(v/\varphi(v))\). Odd \(v\) admits no pair above the trivial even-prime cases. Summation over the geometric companions between \(X/\log X\) and \(Y/X\) proves the bound. For the same sieve in a closely related setting, see Ford, [The distribution of integers with a divisor in a given interval](https://ford126.web.illinois.edu/wwwpapers/hxyz.pdf), or the two-linear-form upper sieve cited in [Actual square hits with large smooth divisors or large tame phase gcd](plus-three-smooth-order-and-phase-gcd.md).

In particular any \(Y=X^2\exp(o(\log X))\) gives relative-density-one clearance on prime rows, and \(Y=X^{2+\delta}\) gives positive lower relative clearance for sufficiently small fixed \(\delta>0\) depending on \(b,\ell\). These statements concern an individual prescribed geometric companion family; a fixed finite union follows from the same estimates. A previous marker-only companion bound appears in [Two structured prime ranges beyond the ordinary square cutoff](plus-three-companion-and-divisor-windows.md).

## Explicit all-height progression

Selfridge’s classical Sierpiński cover for \(k=78557\) uses primes
\[
 q=3,5,7,13,19,37,73
\]
with \((\operatorname{ord}_q(2),a_q)\) respectively
\[
 (2,0),(4,1),(3,1),(12,11),(18,15),(36,27),(9,3).
\]
The seven classes \(a\equiv a_q\bmod \operatorname{ord}_q(2)\) cover all residues modulo 36, and \(78557\cdot2^{a_q}+1\equiv0\bmod q\). Both claims are checked by testing the displayed integers and 36 residues. For attribution see Filaseta, Groth and Luckner, [Generalized Sierpiński Numbers](https://arxiv.org/pdf/2305.09219), introduction (Selfridge’s coefficient is recorded there).

Let \(M=70050435\) be the product of the seven primes. For any fixed \(b\) with \(\gcd(b,M)=1\), take
\[
 n\equiv 78557\,b^{-1}\pmod M.
\]
This is a reduced progression, since \(78557\) and \(b\) are units modulo \(M\), so it contains a positive relative proportion of primes. For any \(v\equiv b\,2^a\bmod M\) with \(a\ge0\), the integer \(1+nv\) is divisible by a prime from the cover. For \(n>73\) it is strictly greater than each covering prime, hence composite. Thus there is no prime companion even at first power in this whole residue cone, with no upper bounds on \(v,p\), or the exponent \(a\). In particular this covers \(v=b\,2^a\). The same progression also covers \(v=b\,A^a\) for each \(A\) satisfying \(A\in\langle2\rangle\bmod q\) and \(A^{a_q}=2^{a_q}\bmod q\) at the seven \(q\); then the same exponent classes force the same divisibility. These are \(2\cdot1\cdot1\cdot1\cdot3\cdot9\cdot3=162\) base classes modulo \(M\), since the number of local choices is \(\gcd(a_q,\operatorname{ord}_q2)\). The resulting prime progression can also handle any fixed \(A\) with \(\operatorname{ord}_q(A)\mid \operatorname{ord}_q(2)\) after choosing the CRT values \(n\equiv -b^{-1}A^{-a_q}\bmod q\) anew.

## Simultaneous bounded bases, and a growing version

For each fixed \(A\ge2\), Theorem 1.1 of Filaseta–Groth–Luckner directly gives a reduced progression on which \(n a^j+1\) is composite for every \(2\le a\le A\), \(j\ge1\), and all sufficiently large \(n\). In their proof the fixed divisibility primes are the factors of the progression modulus and the CRT residue is a unit (see their explicit coprimality observation before Corollary 4.4). Once \(n\) exceeds those primes, divisibility always proves compositeness. Consequently this one positive-relative-density prime progression clears every actual order-drop companion \(v=a^j\) in all those families simultaneously, at every height. For \(v=1\), use that \(n+1\) is even. With the same progression their Corollary 4.1 also makes \(p=n+a^j\) impossible for all these bases and powers. That is a thin additive cone, but applies to actual witnesses regardless of whether the tame order drops.

Their final extension replaces \(n a^j+1\) by \(n^i a^j+1\) on a single reduced progression for any fixed finite range \(1\le i\le R\). Thus if the original *exponent* is \(n^r\) with \(n\) prime, and its actual order drop satisfies \(\gcd(d,n^r)=n^i\) for \(1\le i\le\min(r,R)\), the necessary \(p=1+n^i v\) is impossible in those same pure-power companion cones. This uses the drop premise; it does not constrain witnesses with \(\gcd(d,n^r)=1\).

One can let the base ceiling grow on prime rows, using the independently checked Dedekind RH for the final progression count. Here are quantitative details of the existing covering construction. In Section 3 of their paper take \(T=\lceil\exp(C A\log(2A))\rceil\), \(Q=\lfloor\log T\rfloor\), with \(C\) a large absolute constant. The noncollision count in their proof only needs
\[
 (T-Q)\pi_{\rm odd}(Q)>A(T+Q).
\]
This holds for large \(A\) by the prime number theorem (and \(C\) may be enlarged for bounded \(A\)). Indeed their first blocks use at most \(AT\) primes and previously chosen auxiliary blocks at most \(AQ\); if every odd \(q\le Q\) failed to supply its \(q\) fresh primes, the disjoint sets associated to \(q\) would consume at least \(T-Q\) old primes each. The first-block primes are selected from \(a^{2^{i-1}}+1\), \(i\le T\), with total log size \(O(A2^T\log(2A))\). The remaining at most \(AQ\) primes divide \(\Phi_{2^i q}(a)\), \(i\le T,\ q\le Q\), hence each has log size \(O(2^T Q\log(2A))\). Thus their modulus satisfies
\[
 \log M_A\ll A Q^2 2^T\log(2A).
\]
For \(A=\lfloor c\log_3 X/\log_4 X\rfloor\) with small absolute \(c>0\), we have \(T\le(\log_2 X)^{1/2}\) for large \(X\) and consequently \(M_A=X^{o(1)}\). Here logs with subscripts mean iteration. Dedekind RH for the cyclotomic field \(\mathbb Q(\zeta_{M_A})\) implies Dirichlet RH for characters modulo \(M_A\) through its factorization into Dirichlet \(L\)-functions. The usual RH prime-number theorem in the reduced progression gives \((1+o(1))X/(\varphi(M_A)\log X)=X^{1-o(1)}\) primes \(n\in(X,2X]\); its square-root error with polylogarithmic factors is negligible. All covering primes are less than \(X\), since each divides \(M_A\). Hence the all-height companion and additive conclusions hold for this growing base ceiling on that selected family. Unlike the fixed-\(A\) progression, this family need not have a fixed positive relative density.

The explicit and generalized covers leave arbitrary \(v=(p-1)/n\) uncontrolled. They do not address generic equal-order lifted phases, nor generic common-Wieferich square witnesses, and do not establish squarefree infinitude.


## Compatibility with a small-square anchor

The covering progression can be chosen to exclude all small square factors of \(2^n+3\) simultaneously, without assuming they naturally avoid its CRT class. Fix \(B\) and impose
\[
 n\equiv1\bmod M_0,\qquad M_0=2\,\operatorname{lcm}_{5\le p\le B,\ p\ {\rm prime}} p(p-1).
\]
Then \(2^n+3\equiv5\bmod p^2\) for every such \(p\); the primes 2 and 3 never divide \(2^n+3\) for positive \(n\). In the generalized cover, all first-block constraints are \(n\equiv1\bmod q\), so they are compatible with \(M_0\). The second-block fresh-prime count can avoid every prime at most \(B\): add these \(\pi(B)\) forbidden primes to the used set, choose \(T\) so that
\[
 (T-Q)\pi_{\rm odd}(Q)>A(T+Q)+\pi(B),
\]
and retain the same proof. This gives the companion and additive cones as before, with the exact small-square cleanup, on one reduced progression. For growing \(A\) as above one may also take \(B=T\); enlarging the absolute \(C\) preserves the displayed inequality and \(\log M_0=O(B)=o(\log X)\). Hence the checked-RH abundant-prime-row conclusion still holds in the combined progression.

The exact exclusion of all squares at primes at most \(B\) is independent of any estimate for larger-prime square periods. In particular, the additional cover congruences need not be \(1\) modulo the full progression modulus, so the usual uniform reciprocal-tail argument with a single fixed target \(-3/2\) does not directly apply to the combined progression.