# Unconditional recurrence gaps for higher power-free shifted-factorial kernels

22 December 2026. AI-assisted proof note. This concerns **common canonical kernels** of actual factorial rows, not a criterion that excludes an arbitrary isolated prime-square owner.

Fix a finite menu of nonzero integer shifts \(c\). For each sufficiently large label \((n,c)\), put \(F_n=n!/|c|\), \(s=\operatorname{sgn}(c)\), and
\[
          F_n+s=D_{n,c}y_{n,c}^{\,k},\qquad
          D_{n,c}=\operatorname{sf}_k(F_n+s),
\]
for fixed \(k\ge2\), where \(\operatorname{sf}_k(v)=\prod_p p^{v_p(v)\bmod k}\) is the \(k\)-power-free kernel (not a signed squareclass). We prove the following unconditional recurrence-gap bounds when distinct sufficiently large labels at indices \(n\le m\) have the same \(D\).

1. If \(k\) is even, opposite signs cannot have the same kernel.
2. For odd \(k\), let \(\delta_k=\prod_{\ell\mid k,\ \ell\ {\rm prime}}(\ell-2)/(\ell-1)\). Then \(\log m!-\log D\ge(k\delta_k-o(1))\log n!\).
3. For even \(k=2^a t\), \(t\) odd, let \(\delta_t\) be the same product over odd prime factors (\(\delta_1=1\)). Then
\[
       \log m!-\log D\ge(B_k-o(1))\log n!,\qquad
       B_k=\begin{cases}t\delta_t,&a=1,\\
                         2^{a-2}t\delta_t,&a\ge2 .
                         \end{cases}
\]
4. For \(k=4\), repeated kernels require \(m-n\ge(\log 2-C-o(1))n/\log n\), where \(C<0\) is the explicit character-mass constant below. For \(k=8\), they require \(m>2n\) and indeed \(m-2n\ge(-2C-o(1))n/\log n\).

In particular, for every \(k\ge5\) except \(6,12\), no \(k\)-free kernel is repeated among sufficiently large labels with indices in a dyad \([N,2N]\), including across shifts in the fixed menu. For \(k=3,6,12\) any such common kernel can occur on at most two labels in a dyad; for \(k=4\) the multiplicity is \(O(\log N)\).

The argument uses only prime number theory in arithmetic progressions, local root lifting, and elementary valuation identities. The character-mass identity is already used in [the earlier factorial near-root note](factorial-near-root-character-cutoffs.md); the application here is to common canonical shifted-factorial kernels, with no coefficient or cofactor size hypothesis. The [earlier global separation theorem](factorial-untwisted-power-class-separation.md) already establishes eventual global distinctness of the untwisted power classes by checked abc; we do not claim novelty for that stronger result with its non-elementary input. Independent AI derivation and verification passed. None of these higher-power recurrence results closes the squarefree-infinitude cases of Erdős #1102.

## 1. Full local depths for a repeated kernel

Suppose \(F_n+s_n=D y_n^k,\ F_m+s_m=D y_m^k\) for two distinct labels. All primes at most \(n\) are coprime to \(D,y_n,y_m\), since both normalized shifted factorials are congruent to their signs at every such prime for large \(n\). At those primes, the depths of both normalized factorials are at least \(v_p(n!)-O(1)\), with losses only at the finite set of primes dividing the fixed normalization denominators. In particular if the signs match, then
\[
        y_m^k-y_n^k \equiv0\bmod p^{v_p(n!)-O(1)} .
\]
For odd \(k\) and opposite signs, the identical assertion holds after replacing \(y_m\) by \(-y_m\). For even \(k\) and opposite signs, reducing the ratio of the equations modulo 3 would give a unit even power congruent to \(-1\), impossible.

Fix \(d\mid k\). For \(p\nmid k\) such that \(\gcd(k,p-1)\mid d\), every unit solution of \(x^k\equiv1\bmod p^a\) satisfies \(x^d\equiv1\bmod p^a\): the kernel of reduction of the unit group modulo \(p\) is a \(p\)-group, and exponentiation by \(k\) is invertible on it. Apply this to the signed ratio of \(y_m,y_n\). Then the integer \(y_m^d-y_n^d\), or \(y_m^d+y_n^d\) in the odd opposite-sign case, is divisible by the full factorial powers at those primes (apart from the fixed denominators). These integers are nonzero: in the same-sign case, distinct sufficiently large labels have distinct normalized factorials, because factorial ratios at different indices exceed the finite normalization bound; at the same index unequal magnitudes give different quotients.

For any fixed union \(\mathcal A\) of reduced prime residue classes of proportion \(\rho\), the prime number theorem and Legendre's formula yield
\[
          \sum_{\substack{p\le n\\p\in\mathcal A}}
                         v_p(n!)\log p=(\rho+o(1))\log n!.
\]
Indeed the full weighted error in replacing \(v_p(n!)\) by \(n/(p-1)\) over primes is \(O(n)\), and Mertens in progressions gives the main weighted sum. Omitting finitely many primes costs \(O(n)\). Since
\[
 \log |\,y_m^d\mp y_n^d\,|
       \le \frac{d}{k}(\log m!-\log D)+O(1)
\]
uniformly in the fixed menu, the resulting inequality is
\[
  \log m!-\log D
       \ge\left(\frac{k}{d}\rho_{k,d}-o(1)\right)\log n!,
 \qquad \rho_{k,d}=\operatorname{dens}\{p\nmid k:\gcd(k,p-1)\mid d\}.
                                                               \tag{1}
\]
For odd \(k\) take \(d=1\). The classes must avoid \(p\equiv1\bmod\ell\) for every prime \(\ell\mid k\); CRT gives \(\rho_{k,1}=\delta_k\). For even \(k=2^a t\), take \(d=2\). The odd-prime restrictions give \(\delta_t\); if \(a\ge2\) one must also have \(p\equiv3\bmod4\), costing one half. These yield bounds 2 and 3.

Independently the transfer determinant gives the elementary bound \(\log m!-\log n!\ge\log D-O(1)\) for distinct labels: write \(F_m/F_n=u/v\) reduced, with \(v\) bounded by the fixed normalization constant. Then \(D\mid v s_m-u s_n\), a nonzero integer except for the identical label, and the absolute value is \(O(m!/n!)\). This bound is not needed for the dyadic distinctions below, but is sometimes stronger if \(D\) is substantial. In particular the checked-abc bound \(\log D=(1-o(1))\log n!\) on **both** rows implies global injectivity, as already subsumed by the cited global untwisted power-class separation theorem. We make no new claim for the abc case.

## 2. The critical fourth and eighth kernels

For \(k=4,8\), use all primes \(p\equiv3\bmod4\) in the preceding \(d=2\) argument. Additionally at \(p=2\), both \(y_n,y_m\) are odd in the normalized equations. Their sums \(y_m^2+y_n^2\) and \(y_m^4+y_n^4\) each have 2-adic valuation exactly 1. Factoring the difference of fourth or eighth powers thus gives
\[
           v_2(y_m^2-y_n^2)\ge v_2(n!)-O(1).
\]
Consequently the difference of squares is divisible by essentially all of the factorial powers at primes 2 and at primes \(3\bmod4\).

Let \(\chi\) be the real primitive character modulo 4, and define
\[
 C=\sum_{p\ {\rm odd}}\frac{\chi(p)\log p}{p-1}
   =-\frac{L'(1,\chi)}{L(1,\chi)}
       -\sum_{p\equiv3\ (4)}\frac{2\log p}{p^2-1}<0.            \tag{2}
\]
The series converges by the prime number theorem in progressions, and the equality follows from the logarithmic derivative of the Euler product. The sign is strict: \(L(s,\chi)\) is Dirichlet's beta function, \(L(1,\chi)>0\), and its derivative at 1 is a positive alternating series starting with \((\log3)/3\) whose positive term magnitudes decrease thereafter.

The signed full valuation mass is \(Cn+o(n)\). Indeed the \(p^j\) contributions for \(j\ge2\) have total floor and truncation error \(o(n)\). For the first-power contribution, the fractional-part error weighted by \(\chi(p)\log p\) is \(o(n)\): primes \(p\le\epsilon n\) cost \(O(\epsilon n)\); on \([\epsilon n,n]\) the fractional-part weight is bounded with a fixed number of jumps, so partial summation and the prime number theorem in progressions give \(o(n)\) for fixed \(\epsilon>0\), then let \(\epsilon\downarrow0\). Thus compare the split and inert primes, using \(v_2(n!)\log2=(\log2)n+O(\log n)\). Their union of interest has total log mass
\[
 W_n=\sum_{p=2\ {\rm or}\ p\equiv3\ (4)}v_p(n!)\log p
       =\tfrac12\log n!+\tfrac12(\log2-C)n+o(n).                \tag{3}
\]
This includes the 2-adic mass, rather than treating it as a full \(O(n)\) error.

For both exponents, the difference of squares therefore gives
\[
          \log m!-\log D\ge (k/2)W_n-O(1).
\]
At \(k=4\) this is
\(\log m!-\log n!\ge\log D+(\log2-C)n+o(n)\).
If \(m\le2n\), bound each intervening logarithm by \(\log(2n)=\log n+O(1)\) to get the asserted gap; if \(m>2n\) the gap is automatic. In particular distinct sufficiently large labels at the same index cannot have the same fourth-free kernel.

At \(k=8\), subtract the Stirling relation
\(\log(2n)!=2\log n!+2n\log2+O(\log n)\) to get
\[
               \log m!-\log(2n)!\ge\log D-2Cn+o(n)>0.
\]
Hence \(m>2n\), and if \(m\le3n\) the displayed inequality gives \(m-2n\ge(-2C-o(1))n/\log n\). The same gap bound is automatic for \(m>3n\).

## 3. Consequences for dyadic multiplicity

For odd \(k\ge5\), the product \(k\delta_k\) exceeds 2: for an odd prime divisor \(\ell\ge5\), its factor \(\ell(\ell-2)/(\ell-1)\ge15/4\), while powers of 3 beyond the first give at least \(9/2\); additional factors only increase it. For \(k=3\) it is \(3/2\).

For even \(k=2^a t\), the identity above for \(B_k\) shows that it exceeds 2 for all \(k\ge5\) except \(6,8,12\), which have respective coefficients \(3/2,2,3/2\). The octic case is settled by §2. Thus all \(k\ge5\) other than 6 and 12 admit no recurrence in a dyad. For \(k=3,6,12\), every repeated kernel at late indices forces \(m/n\ge3/2-o(1)\) by (1) and Stirling (if \(m/n\) is unbounded the ratio bound is immediate); two successive such gaps exceed the ratio across a dyad, so at most two occurrences are possible. The fourth-power additive gap yields \(O(\log N)\) occurrences in \([N,2N]\).

These unconditional results use neither a polynomial cap on the common power-free kernel nor any hypothesis on square- or higher-power owners. The \(k=2\) root-map coefficient remains critical, and the separate square-kernel local multiplicity bounds already obtained in the repository do not imply an exclusion of single isolated owners.
