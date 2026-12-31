# Prime-seed reciprocal privacy at small real norm height, via the classical gcd theorem

31 December 2026. AI-assisted follow-up to the elementary low-residue mixed incidence and affine rough-seed reciprocal-privacy theorems. The earlier rough affine block used a potentially huge step absorbing all small primes. Here the classical Bugeaud–Corvaja–Zannier gcd theorem makes the absorbed exceptions much smaller, so actual **prime seeds in a short ordinary prefix** suffice instead. Nonreciprocal c-only primes are private across the whole prime-seed/auxiliary bank at true logarithmic height \(O(L^2)\). This is a low-height actual trichotomy, not a contradiction to an unrestricted noncontact or reciprocal bank.

Fix integers \(a\ge2\), signed \(c\) with \(|c|>1,\ \gcd(a,|c|)=1\), and assume \(a,|c|\) multiplicatively independent. Let \(L\to\infty\), and take an ordinary-to-\(a\) auxiliary prime \(\ell\in[L,4L]\), \(\ell\ge5,\ \ell\nmid ac\). For large \(L\) fixed exclusions are irrelevant. Consider the true integer norms
\[
             F(n)=\Phi_{2\ell}(a^n,c),\qquad
                 n\in[L/2,L],\quad n\text{ prime}.
\]

**Theorem.** Uniformly over these available auxiliary primes, all but \(o_{a,c}(L/\log L)\) of the indicated prime seeds admit an actual mixed prime divisor \(q\) of \(F(n)\) with exact \(v_\ell(q-1)=1\) and nonzero weighted summand in the elementary low-residue norm congruence. In particular asymptotically almost every prime seed does. Such a \(q\) is either:
1. a primal contact of \(a^u+c\) (a genuine base-\(a\) Wieferich prime if the original shift is eventually squarefree, or has finite ordinary contact support for sufficiently large \(\ell\));
2. a noncontact of the primal family that truly contacts the reciprocal family \(c^u+a\);
3. a noncontact of both families, with \(n\mid\operatorname{ord}_q(a)\) and \(q>\ell n\ge L^2/2\).

Every type-3 prime is private among the entire set of distinct prime seeds in this interval for a fixed auxiliary, and private among all distinct auxiliary colors as well (indeed it cannot be reused as any primal contact). The actual height bound for every selected source is \(\log q=O_{a,c}(L^2)\). No independence assumption on the appearance of different prime factors is made.

## 1. Small absorbed inventory by the classical gcd theorem

Use the previous elementary norm-sum identity, with \(H=1,\ n=1+j\) and prefix \(0\le j<\lfloor L\rfloor\). For \(q\ne\ell\) in \(F(n)\) the ratio \(z=-a^n/c\) has exact order \(\ell\), so \(q>\ell\). Only primes of \(v_\ell(q-1)=1\) can give nonzero summands in
\[
 \sum_{q\mid F,\ q\ne\ell} v_q(F)\frac{q-1}{\ell}
  =\begin{cases}
   (n\beta_a a^n+\beta_c c)/(a^n+c),&a^n+c\not\equiv0\bmod\ell,\\
   (n\beta_a+\beta_c)/2,&a^n+c\equiv0\bmod\ell,
   \end{cases}\pmod\ell .
\]
Here \(\beta_a\ne0\); all identities are elementary normalized binomial congruences proved in the companion theorem, with actual variable norm depths.

Write \(d_q=\operatorname{ord}_q(a)=\ell^b e\), \(b=0\) or 1, \(\ell\nmid e\). For this unspaced prefix an absorbed prime means \(e=1\). If \(b=0\) this means \(d_q=1\), so \(q\mid a-1\), impossible for sufficiently large \(\ell\) since \(q>\ell\). If \(b=1\), it means \(d_q=\ell\), and exact ratio order gives \(z^\ell=-a^{n\ell}/c^\ell=1\), hence \(q\mid c^\ell+1\). Thus all such actual absorbed primes divide
\[
                         \gcd(a^\ell-1,\ |c|^{2\ell}-1).
\]
The classical theorem of Y. Bugeaud, P. Corvaja and U. Zannier, *An upper bound for the G.C.D. of \(a^n-1\) and \(b^n-1\)*, Math. Z. 243 (2003), 79–84, [doi:10.1007/s00209-002-0449-z](https://doi.org/10.1007/s00209-002-0449-z), states that for fixed multiplicatively independent positive integers \(A,B>1\), \(\log\gcd(A^n-1,B^n-1)=o(n)\). Apply it to \(A=a,B=|c|^2\), still independent. This is a named external classical theorem, not newly proved. Consequently the number \(B_\ell\) of absorbed primes is bounded by
\[
 B_\ell\le \frac{\log\gcd(a^\ell-1,|c|^{2\ell}-1)}{\log(\ell+1)}
                     =o_{a,c}(\ell/\log\ell).                    \tag{1}
\]
This bound does not require the absorbed primes to be Wieferich, or use any upper envelope for the actual native bank. Its uniformity for \(\ell\in[L,4L]\) is immediate from the fixed-base asymptotic as \(L\to\infty\).

The companion elementary low-residue proof gives constant baseline plus at most one pole residue class mod \(\ell\) and one norm-depth exception class mod \(q\) per absorbed prime (retaining all actual valuations). Its proof applies to this \(H=1\) prefix: active positions have exact norm valuation \(v_q(z_n^\ell-1)\), and two active indices different modulo \(q\) have ratio-power difference of the same exact valuation by LTE; this yields the constant depth baseline until a single exceptional class. Here the length is at most \(\ell<q\), so each absorbed prime has at most two exceptions. For length \(L\) the actual combined absorbed contribution to the above congruence is therefore constant outside at most \(2B_\ell\) positions. The affine-exponential right target matches any constant on at most \(2+\sqrt{2\ell}\) positions (same elementary pair-difference argument, including singular affine target, since \(H=1\) and \(L\le\ell\)). Higher residue-depth primes contribute zero.

Thus among all integers \(1\le n\le\lfloor L\rfloor\), at most \(2B_\ell+2+\sqrt{2\ell}=o_{a,c}(L/\log L)\) can fail to require a mixed low-residue prime with a nonzero summand. By the prime number theorem there are \((1/2+o(1))L/\log L\) prime seeds in \([L/2,L]\); so almost all these actual prime seeds are covered, with the same uniform error. This is why the external gcd saving is relevant: the cruder fixed-norm count \(O(\ell/\log\ell)\) would not suffice to guarantee almost all prime seeds.

## 2. Exact reciprocal classification and two-way privacy

For a selected low-residue \(q\) with \(b=1\), the true ratio of order \(\ell\) lies in \(\langle a\bmod q\rangle\), hence so does \(-c\). Such a prime has a real primal tame contact. If original primal support has only finitely many ordinary primes, they are excluded for large auxiliaries by \(q>\ell\); under eventual squarefreeness every primal contact is Wieferich by ordinary lifting.

For a c-only prime \(b=0\), \(d_q\) is prime to \(\ell\) and \(q\) does not contact the primal shift. Every sufficiently large prime seed \(n\) is odd. Put \(g=-a\bmod q\), \(D=\operatorname{ord}_q(g)\), \(\ell\nmid D\). Then \(c=g^n z^{-1}\), so
\[
        \operatorname{ord}_q(c)=\ell D/\gcd(n,D).
\]
Thus \(-a\in\langle c\bmod q\rangle\) iff \(\gcd(n,D)=1\), exactly as in the audited affine rough-seed theorem. In that case the reciprocal contact phase is CRT \(nu\equiv1\bmod D,\ \ell\mid u\). Otherwise, since \(n\) is prime, \(n\mid D\). Its oddness implies \(n\mid\operatorname{ord}_q(a)=d_q\). Also \(\ell\ne n\) in this nonreciprocal case since \(\ell\nmid D\). Thus \(q-1\) is divisible by both distinct primes \(\ell,n\), and \(q>\ell n\).

Any two original norm contacts of a c-only prime with the same auxiliary must agree modulo its base order \(d_q\): the quotient of their two primitive order-\(\ell\) ratios is in both the order-\(\ell\) subgroup and the order-\(d_q\) subgroup prime to \(\ell\), hence one. If one contact is a prime seed \(n\) with \(n\mid d_q\), any second compatible prime seed \(n'\) must be divisible by \(n\), hence \(n'=n\). This is exact privacy among prime seeds; no small-period or approximate congruence is used. Across different auxiliary colors c-only primes are again intrinsically disjoint, since the coset order of \(-c\) modulo \(\langle a\rangle\) is exactly the auxiliary \(\ell\) (the ratio of that prime order lies outside the base subgroup). In particular such a prime cannot be reused as a primal contact.

All selected actual norms obey \(\log q\le\log F(n)\le\ell(n\log a+\log(|c|+1))=O_{a,c}(L^2)\), with no huge rough-step or Dirichlet-prime height involved.

For a nonreciprocal c-only source specifically, the exact quotient order of \(-a\) modulo \(\langle c\rangle\) is \(n\), since in the cyclic group generated by \(g,z\) of order \(\ell D\), the index of \(\langle c\rangle\) is exactly \(\gcd(n,D)=n\), and \(g\) generates the quotient. Likewise the quotient order of \(-c\) modulo \(\langle a\rangle\) is \(\ell\), as already used. Its two independent prime quotient indices are thus exactly the current two labels, one on each side (up to the sign convention with \(-a\)). This is genuine reciprocal-order geometry, not just a lower bound on a prime factor of a rank.

## 3. Conditional aggregate bank consequence at this small height

For base \(a=2\), the previously named Ogarko [arXiv:2612.36233v2](https://arxiv.org/pdf/2612.36233v2), Theorem 1.1, gives lower natural ordinary-prime density \(>.3367\), hence \(\gg L/\log L\) ordinary auxiliary primes in \([L,4L]\) for all sufficiently large \(L\). By §1 the same true trichotomy is available on \(\gg (L/\log L)^2\) distinct auxiliary-prime-seed incidences. If many of these selected sources are type 3, they are pairwise distinct across those incidences by the exact privacy just proved. If instead they are primal contacts or reciprocal contacts, the corresponding true banks supply the occurrences; no disjointness of those two other classes is claimed. No existence-in-every-band statement is asserted for a general base without a suitable ordinary-density input.

This is a genuine small-height refinement of the rough affine source theorem, retaining exact residue depth and eliminating the need for a huge H to force nonreciprocity privacy. It uses the classical gcd theorem as an explicit input. It does not bound the unrestricted reciprocal/primal or type-3 bank, and neither fixed-shift squarefree infinitude nor eventual squarefree exclusion without a bank assumption follows.
