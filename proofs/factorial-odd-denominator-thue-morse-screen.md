# Parity screens at all rational factorial anchors

*AI-assisted proof note. Unconditional. This excludes a selected prime at many offsets, not all prime-square divisors at any row.*

Fix a reduced fraction \(a/e\) in \((0,1)\) with odd \(e\), and a nonzero integer \(c\). There are arbitrarily large primes \(p\equiv5\bmod8\) and positive integers \(H\gg_e\log p\) with the following property. Write \(m=\lfloor ap/e\rfloor\). In every interval \(I\) of integer offsets contained in \([-H,H]\), at least \(|I|/2-O(1)\) offsets satisfy both
\[
                              p\nmid(m+h)!+c,\qquad
                              p\nmid(m+h)!-c .
\]
The absolute \(O(1)\) discrepancy is independent of the anchor, shifts, and interval. No evaluation of the factorial at the anchor is required. This gives partial windows at *all* odd rational denominators, including denominators with no known exact anchor sign.

## Prescribing only the odd prime factors

Choose \(p\equiv1\bmod e\), and write \(r=a\), so \(m=(ap-r)/e\). A step above or below the anchor is
\[
                          m+i\equiv(ei-r)/e\pmod p.
\]
For each odd prime \(q\) dividing one of the nonzero magnitudes \(|ei-r|\), \(|i|\le H\), prescribe \((q/p)=+1\). No such prime divides \(e\), and the constraints are compatible by reciprocity and CRT because \(p\equiv1\bmod4\). Also \((e/p)=1\) follows from \(p\equiv1\bmod e\) and \(p\equiv1\bmod4\). At the same time \((2/p)=-1\), so the character of each step is
\[
                           (-1)^{v_2(ei-r)}.
\]
The sign of the step does not matter, since \((-1/p)=1\). One may also prescribe quadratic-residue signs for the odd primes dividing \(c\) but not \(e\), although no condition on the resulting target sign is needed.

Choose \(2^K>eH+r\), and choose an integer \(B>H\) with \(B\equiv-r e^{-1}\bmod2^K\). For \(|i|\le H\) we have \(v_2(ei-r)<K\), hence \(v_2(ei-r)=v_2(B+i)\). The sign of the factorial ratio for any positive or negative offset therefore satisfies
\[
 \chi((m+h)!)=\chi(m!)\,(-1)^{v_2((B+h)!)-v_2(B!)}
            =\chi(m!)\,(-1)^{h-s_2(B+h)+s_2(B)},
\]
where \(s_2\) denotes binary digit sum. This is, up to an overall sign, the sequence
\[
                          (-1)^{s_2(\lfloor(B+h)/2\rfloor)}.
\]
Indeed \(s_2(t)=s_2(\lfloor t/2\rfloor)+t\bmod2\). Two consecutive values of \((-1)^{s_2(t)}\) at indices \(2v,2v+1\) cancel. The doubled sequence thus has zero sum on every aligned block of four, and bounded discrepancy on every interval. Whether or not one knows \(\chi(m!)\), at least half the offsets up to bounded error have the opposite sign to \(\chi(c)=\chi(-c)\). These offsets are excluded simultaneously for both shifts.

## Size of the prime

The logarithm of the prime-product modulus for the step prescriptions is at most
\[
                    (C_e+o(1))H,\qquad
                C_e=\frac{2e}{\varphi(e)}
                       \sum_{\substack{1\le t<e/2\\(t,e)=1}}\frac1t .
\]
For a reduced prime class \(q\bmod e\), the least positive multiplier placing \(q\) into either signed numerator class \(r,-r\) is the smaller of the two residues \(\pm r/q\bmod e\) in \([1,e-1]\). Thus the prime cutoff in that class is \(eH\) divided by this multiplier, up to a bounded change. Summing the fixed-modulus prime number theorem yields the displayed constant. Conditions on \(e,c\) themselves have fixed cost.

Choose one resulting reduced residue class, and, if necessary, an extra prime modulus \(O_e(H)\) with least residue larger than a fixed multiple of \(eH\) to ensure the rows are physical. Then [Linnik's theorem](https://arxiv.org/abs/0906.2749) gives a prime with \(\log p\le(L C_e+o(1))H\), while the extra condition or the avoidance of all sufficiently small step primes ensures an unbounded sequence. This gives the logarithmic width asserted above. The construction is a complement to the full but more anchor-specific [sixth and twelfth windows](factorial-sixth-and-twelfth-character-windows.md) and [forward tenth windows](factorial-inert-tenth-forward-corridors.md).

## Even denominators

The same half-offset conclusion, for both signs simultaneously, holds at **every** fixed reduced rational anchor, not only odd denominators. For even \(e\) use \(p\equiv1\bmod4\), fix its reduced residue modulo \(e\) after the selections below, and put \(r=ap\bmod e\). Now every signed step numerator \(ei-r\) is odd and coprime to \(e\).

* If \(e\) is not a square, choose the class of \(p\) with \(\chi(e)=-1\), and prescribe \(\chi(q)=+1\) on all odd step primes. This choice is possible even with \(p\equiv1\bmod4\): the nontrivial even quadratic character of the positive squarefree part of \(e\) cannot factor through the classes modulo 4. Every step has sign \(-1\), so factorial signs alternate.
* If \(e>4\) is an even square, choose an even quadratic character \(\psi\bmod e\) which is nontrivial on the primes \(p\equiv1\bmod4\). If \(8\mid e\), the character \(\chi_8\) works. Otherwise \(e\) has an odd prime factor \(q\), and the positive quadratic character of \(\mathbb Q(\sqrt q)\) works: its conductor divides \(e\), and, again, a nontrivial even character is not made trivial by restricting to \(1\bmod4\). Select the class of \(p\) with \(\psi(ap)=-1\), and prescribe \(\chi(q)=\psi(q)\) on the step primes. Then each numerator has sign \(\psi(-r)=-1\), while \(\chi(e)=1\); factorial signs again alternate.
* For \(e=4\), prescribe \(\chi(q)=\chi_8(q)\) on the step primes. Since \(\chi_8(t+4)=-\chi_8(t)\) for odd \(t\), the signed step signs alternate, so the factorial signs have period four with two occurrences of each sign. The argument works across the anchor, not merely on each side.

All the above prescriptions are compatible because step primes are coprime to \(e\) and the fixed two-adic modulus, and reciprocity gives reduced residue classes at the step primes. Same-sign targets are automatic for opposite shifts, since \(p\equiv1\bmod4\). Thus in all cases at least half the offsets in each interval, up to bounded discrepancy, exclude both shifts. The same modulus cost \(C_e\) and Linnik step apply; the extra conditions on \(p\bmod e\) and its two-adic class have fixed cost.

## Simultaneous odd anchors and growing denominators

Any fixed finite collection of odd-denominator anchors works on the same sequence of primes: require \(p\equiv1\) modulo the least common multiple of their denominators, and prescribe quadratic-residue signs for the union of their odd step primes. A step prime dividing a different denominator already has the required sign because \(p\equiv1\bmod4\) and \(p\equiv1\) modulo that prime. The modulus cost is at most the sum of the individual \(C_e\)'s times \(H+o(H)\). Each interval has its own half-offset exclusion; the excluded offset sets need not agree between anchors.

There is also a uniform moving-denominator version for an individual anchor. Given \(X\), choose any reduced \(0<a/e<1\) with \(e=o(\log X)\), and put \(H=\lfloor\kappa\log X/e\rfloor\), where \(\kappa>0\) is a sufficiently small absolute constant. One can find \(p\le X\) with an entire physical window of this width and the same half-offset conclusion. In fact the base class modulus is \(O(e)\), and the log of the step-prime product is \(O(eH+e)\) by Chebyshev's bound, uniformly without any prime number theorem in growing moduli. Include an unused auxiliary prime of size \(X^\theta\), with fixed \(0<\theta<1/L\), and prescribe a nonzero residue larger than half this prime. This forces \(p\gg X^\theta\), ensuring that the factorial rows are physical; the total combined modulus has log size at most \((\theta+O(\kappa)+o(1))\log X\). Taking \(\kappa\) small enough, Linnik gives \(p\le X\). The character and discrepancy arguments do not depend on \(e\), and \(H\to\infty\) under the stated restriction.

## Polynomial shifts at odd denominators

At an odd denominator there is a polynomial-shift version. Fix a nonzero integer polynomial \(P\) of degree \(d\ge1\), and the reduced odd-denominator anchor \(a/e\). There are arbitrarily large selected primes with window radius \(H\gg_{a,e,P}\log p/\log\log p\), such that in every interval \(I\subset[-H,H]\) at least
\[
                            |I|/2-O_{P,a,e}\big(\log(2+|I|)\big)
\]
offsets exclude both \(p\mid(m+h)!+P(m+h)\) and \(p\mid(m+h)!-P(m+h)\). The constant may also depend on the fixed anchor.

Keep the odd-denominator prime conditions, and put
\[
                          Q(h)=e^d P(h-a/e)\in\mathbb Z[h].
\]
Since \(m\equiv-a/e\bmod p\), we have \(Q(h)\equiv e^d P(m+h)\bmod p\). In addition to the step-prime prescriptions, impose character \(+1\) on the odd prime divisors of the nonzero values \(Q(h)\) for \(|h|\le H\); divisors of \(e\) already have character \(+1\). The log of this extra modulus is \(O_{P,e}(H\log(2H))\) by multiplying the nonzero polynomial values. The same Linnik construction therefore gives the claimed width. With this prescription the target sign for either shift is \(g(h)=(-1)^{v_2(Q(h))}\) when \(Q(h)\ne0\). Put \(g(h)=0\) at an actual zero: then \(p\) cannot divide the shifted factorial because the shift is zero modulo \(p\) and the factorial is a unit.

The factorial sign is the doubled Thue–Morse sequence from above, up to an overall sign. On each fixed residue class modulo \(2^K\), \(K\ge1\), its restriction is a constant sign times an ordinary Thue–Morse sequence of consecutive high quotient indices. This follows by splitting \(\lfloor(B+h)/2\rfloor\) into its fixed low \(K-1\) digits and its consecutive high part. Its sum over that class in any interval is thus bounded by two.

It remains to decompose the target sign into such classes efficiently. The fixed polynomial \(Q\) has finitely many roots \(\alpha\) in \(\mathbb Z_2\). Choose disjoint balls \(\alpha+2^J\mathbb Z_2\) small enough that, writing \(Q(T)=(T-\alpha)^m R_\alpha(T)\) in a root ball, \(v_2(R_\alpha(T))\) is constant there. This follows from \(R_\alpha(\alpha)\ne0\) and continuity. On their compact complement \(Q\) never vanishes, so its valuation is constant on a fixed finite partition into residue classes: valuation is locally constant off the roots, and compactness gives a common finite precision.

Inside each root ball, the shell \(v_2(h-\alpha)=i\ge J\) is a single integer residue class modulo \(2^{i+1}\), and the target sign is constant on that shell. Each shell thus contributes at most two to the correlation. Up to \(i=\lceil\log_2(2+|I|)\rceil\), this costs \(O_{P,a,e}(\log(2+|I|))\), while the deeper ball contains at most one integer of \(I\) for each root. A root of even multiplicity has a constant valuation parity throughout its punctured ball, so if \(Q\) has no root of odd multiplicity in \(\mathbb Z_2\) the correlation error is only \(O_{P,a,e}(1)\). Exact roots themselves are excluded as noted above. Sign disagreement then excludes both shifts, yielding the claimed count without any condition on the anchor factorial residue.
