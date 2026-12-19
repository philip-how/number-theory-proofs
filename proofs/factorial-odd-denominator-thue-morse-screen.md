# A parity screen at every odd-denominator factorial anchor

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
