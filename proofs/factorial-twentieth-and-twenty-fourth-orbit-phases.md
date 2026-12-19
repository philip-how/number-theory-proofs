# Exact phases and paired factorial contacts at twentieths and twenty-fourths

*AI-assisted partial proof, December 2026. These are paired-contact results, not fixed-shift squarefreeness theorems.*

In the table, a contact means \(p\mid n!+c\) with \(c\in\{1,-1\}\); the two signs may be chosen independently. Each position may also be replaced by its Wilson reflection \(p-1-n\).

| Prime | Paired lower indices | Simultaneous contacts at the displayed indices |
| --- | --- | --- |
| \(p=20m+9\) | \((m,9m+4)\), \((3m+1,7m+3)\) | None |
| \(p=24m+11\) | \((m,11m+5)\), \((5m+2,7m+3)\) | Only the first pair at \(p=11\) |

There are no simultaneous square contacts at two positive indices in these matched pairs, even allowing either reflection. For independently fixed integer offsets from either member of a pair, the number of primes allowing simultaneous contacts is \(O(1)\) in each dyadic interval and \(O(\log X)\) up to \(X\). The constants can depend on the offsets. This improves the power-saving paired count from a generic orbit marker to a norm equation with boundedly many solutions per interval.

## The residue phase

Take \((d,r)=(20,9)\) or \((24,11)\), and let \(p\equiv r\bmod d\). In \(\mathbb F_{p^2}\) choose the character \(\chi=\bar\omega^{(p^2-1)/d}\), where \(\omega\) is the Teichmüller character for the distinguished \(p\)-adic embedding. Use the canonical trace additive character. Write \(g\) for the quadratic Gauss sum over \(\mathbb F_p\) and
\[
J_j=\frac{g_{p^2}(\chi^j)}{g}.
\]
Use \(j=1,3\) at \(d=20\), and \(j=1,5\) at \(d=24\). All these characters restrict to the quadratic character on \(\mathbb F_p^\times\): \((p+1)/d\) is a half-integer and \(j\) is odd. Thus the additive cyclotomic action cancels in the quotient and \(J_j\) lies in \(L=\mathbb Q(\zeta_d)\).

Let \([x]_d\) denote the least positive residue. At the place labeled by conjugation \(u\), the [Gross–Koblitz formula](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) gives valuation \(([u j]_d+[r u j]_d)/d-1/2\), with \(v(p)=1\). The two sums are \(d/2,3d/2\), and the first occurs exactly on the respective subgroup \(S\):
\[
S=\{1,3,7,9\}\quad(d=20),\qquad S=\{1,5,7,11\}\quad(d=24).
\]
This is true for both choices of \(j\) since the second \(j\) belongs to \(S\). The fixed fields are \(K=\mathbb Q(\sqrt{-5})\) and \(\mathbb Q(\sqrt{-6})\), respectively, by their quadratic characters. Both places of \(K\) above \(p\) have residue degree one. In \(L\) the ideal of \(J_j\) is the extension of the conjugate of the distinguished prime of \(K\): the valuations there are 1 and all the others are 0. There is no support away from \(p\), by the Gauss norm identities. All complex absolute values of \(J_j\) are \(\sqrt p\).

At \(d=20\), write \(p=a^2+5b^2\) and choose \(\alpha=a+b\sqrt{-5}\) to be a unit at the distinguished prime. At \(d=24\), write \(p=2a^2+3b^2\) and choose \(\alpha=2a+b\sqrt{-6}\) in the same way. For completeness, the imaginary quadratic Minkowski bounds are \((2/\pi)\sqrt{20}<3\) and \((2/\pi)\sqrt{24}<4\). In the first field the only possible nonprincipal class is the ramified prime above 2. An element of norm \(2p\) would have both coordinates odd and hence norm \(6\bmod 8\), contrary to \(p\equiv1\bmod4\). In the second field the ramified primes above 2 and 3 have product \((\sqrt{-6})\), and the prime above 2 has order two in the class group. An element of norm \(p\) would give \(p\equiv1\bmod3\), contrary to \(p\equiv11\bmod24\). Multiplication by the prime above 2 therefore gives a generator of norm \(2p\), of the form \(2a+b\sqrt{-6}\) with \(b\) odd.

Accordingly \(J_j=\epsilon\alpha\) at \(d=20\), and \(J_j=\epsilon\alpha/\sqrt2\) at \(d=24\). Indeed \((\sqrt2)\) in \(L\) is the extension of the ramified prime above 2 of \(K\) in the second case (square both ideals). The quotient in either case is a unit of absolute value 1 at every complex embedding, hence a root of unity.

Reduction at a prime above 2 shows that \(\epsilon\) has order dividing 4 at \(d=20\) and dividing 8 at \(d=24\). To see this, the reduction of \(\chi^j\) is a nontrivial character of odd order 5 or 3, trivial on \(\mathbb F_p^\times\). On the nonzero points of the trace-zero line its value is 1, since the square of any point on that line lies in \(\mathbb F_p^\times\). Each nonzero trace fibre has the same character sum, necessarily \(-1\) since the total character sum is zero. Thus its Gauss sum is \(p\). The quadratic Gauss sum over \(\mathbb F_p\) reduces to \(-1\), by summing the nontrivial additive character over the nonzero elements. The two normalizers also reduce to 1: at \(d=20\) this is \(a+b\bmod2\), and at \(d=24\) use \(\alpha/\sqrt2=a\sqrt2+b\sqrt{-3}\) and odd \(b\). Reduction is injective on the odd-order part of the roots of unity.

The Gauss formula at the distinguished place also gives
\[
\Gamma_p(j/d)\Gamma_p([rj]_d/d)=\Gamma_p(1/2)J_j.
\]
Here \(\Gamma_p(1/2)^2=-1\) at \(d=20\), and \(+1\) at \(d=24\), by the reflection identity (or the residue of the middle factorial). At \(d=24\), \(J_j\) has residue in \(\mathbb F_p\) by this formula. The residue of \(\alpha\) is fixed by Frobenius, and \(\sqrt2\) changes sign since \(p\equiv3\bmod8\). Thus \(\epsilon^p=-\epsilon\) in the residue field and \(\epsilon^2=-1\). Finally the residue of \(\alpha\) is \(2a\) or \(4a\), since its conjugate vanishes. For any rational target \(R\) for the product of the two gamma values modulo \(p\), these calculations prove
\[
R^2\equiv \pm4a^2\pmod p\quad(d=20),\qquad
R^2\equiv-8a^2\pmod p\quad(d=24).
\tag{1}
\]

## From the phase to actual contacts

For \(s=j,[rj]_d\), take \(k\in[1,d-1]\) with \(kp+s\equiv0\bmod d\), and put \(N_s=(kp+s)/d-1\). Morita's integer formula and reduction modulo \(p\) give \(\Gamma_p(s/d)\equiv(-1)^{N_s+1}N_s!\). Offsetting by \(t\) multiplies the factorial by
\[
D_{s,t}=
\begin{cases}
\prod_{\ell=1}^{t}(s/d-1+\ell),&t\ge0,\\
\bigl(\prod_{\ell=t+1}^{0}(s/d-1+\ell)\bigr)^{-1},&t<0 .
\end{cases}
\]
Consequently the target in (1), up to a sign irrelevant to its square, is the product of the two rational values \(-c_s/D_{s,t_s}\). The upper anchor pairs are \((11m+4,19m+8),(13m+5,17m+7)\) at \(d=20\), and \((13m+5,23m+10),(17m+7,19m+8)\) at \(d=24\). Wilson reflection transfers an ordinary signed-unit contact in either direction.

With zero offsets and unit shifts, \(R^2=1\). At \(d=20\), an integer \(\kappa=(1\pm4a^2)/p\) has \(|\kappa|\le4\) and \(\kappa\equiv1\bmod4\). It is \(0\) or \(3\bmod5\), since \(p\equiv a^2\equiv4\bmod5\). No such \(\kappa\) exists.

At \(d=24\), \(\kappa=(1+8a^2)/p\) is at most 4 and is \(3\bmod8\), hence equals 3. Thus \((3b)^2-2a^2=1\). Set \(x=3|b|\) and \(h=(x-1)/2\). Here \(b\) is odd, \(a\) is even, and \(h(h+1)=2(a/2)^2\). The two factors are coprime, so one is a square and the other twice a square. Since \(h\equiv1\bmod3\), \(h\) cannot be twice a square. Hence \(h+1=2B^2\), \(x=4B^2-1\), and
\[
3p=4x^2-3=(8B^2-1-4B)(8B^2-1+4B).
\]
Both factors exceed 3 for \(B\ge2\), which is impossible for prime \(p\). Thus \(B=1\) and \(p=11\). At \(p=11\), the first upper pair is \((5,10)\), both signed-unit contacts modulo 11, and the only positive reflections are again 5 and 10. But \(10!\equiv10\bmod121\). The lower pair \((0,5)\) has a degenerate zero index, not two positive shifted-factorial rows. The second upper pair \((7,8)\) and its lower pair \((2,3)\) do not give paired contacts even modulo 11.

## A single contact with a small complementary target

Equation (1) also restricts one actual contact without assuming a second unit contact. At \(d=20\), suppose the complementary gamma factor at the other exact anchor is congruent, up to sign, to an odd integer \(R\), and one exact anchor is a signed-unit contact. If \(p>R^2\), the positive marker \((R^2+4a^2)/p\), when integral, would have to equal 1 by its size and residue modulo 4. This would force \(R^2\equiv3\bmod5\), which is impossible. The other marker \((R^2-4a^2)/p\), if integral, must equal \(-3\); hence \(R^2\equiv4\bmod5\). In particular an odd complementary integer representative \(R\not\equiv\pm2\bmod5\), including any odd integer square up to sign, excludes the contact. For an even integer representative in the same size range, \(\kappa\equiv0\bmod4\); the possibilities \(\kappa=\pm4\) would require \(R^2=20b^2\) or a negative square. Thus only the zero marker remains, with \(R=\pm2a\), in particular \(R\equiv\pm1\bmod5\).

For \(d=24\), suppose one exact anchor is a signed-unit contact and the complementary gamma factor, up to sign, reduces to an integer \(R\ne0\). Then the same squared gate holds with this \(R\). If \(p>R^2\), the integer \(\kappa=(R^2+8a^2)/p\) belongs to \([1,4]\) and satisfies \(\kappa\equiv3R^2\bmod8\). If \(R\) is even it is either impossible or equals 4, and the latter gives \(R^2=12b^2\). If \(R\) is odd, \(\kappa=3\); then \(9b^2-2a^2=R^2\), which for \(3\mid R\) would imply \(3\mid a\) and thus \(3\mid p\).

There is also no such contact when \(|R|=S^2\) is an odd integer square and \(p>11R^2\). The case \(3\mid S\) was just excluded. Put \(x=3|b|\). Then \(x^2-2a^2=R^2\), so \(a\) is even. Also \(\gcd(x,|R|)=1\): otherwise a prime divisor of both, necessarily not 3, divides \(3p=4x^2-3R^2\), which is impossible since \(|R|<p\). The coprime integers \((x-|R|)/2,(x+|R|)/2\) have product \(2(a/2)^2\), and the first is \(1\bmod3\), hence a square. Thus \(x=4B^2-|R|\) and
\[
3p=(8B^2-|R|-4BS)(8B^2-|R|+4BS).
\]
The size hypothesis gives \(x>3|R|\) and \(B>S\), so both factors exceed 3, a contradiction. These are restrictions on a small complementary residue, not a bound for an unrestricted lone contact.


A quantitative version for \(d=24\) also allows nonintegral complementary residues. Fix the offset of the one actual contact and its nonzero shift. If the complementary gamma residue is represented by a rational with numerator and denominator at most \(U\ge2\) in absolute value, the number of these genuine single-contact incidences in \(X\le p\le2X\) is
\[
                                  O_\epsilon(U^{4+\epsilon}).
\]
For an integral representative of absolute value at most \(U\), it is \(O_\epsilon(U^{1+\epsilon}(1+U^2/X))\). Constants can depend on the fixed offset and shift. Indeed there are \(O(U^2)\) rational representatives (or \(O(U)\) integral ones). After multiplying by the fixed rational target of the actual contact, the combined target \(A/B\) has height \(O(U)\), with \(B=O(1)\) in the integral case. Use the nondegenerate \(d=24\) conic below, with \(O(1+B^2+A^2/X)\) choices of \(\kappa\). After multiplying by the first coefficient, the fixed norm for each conic has absolute value \(O(U^4)\), and there are at most \(\tau(|\mathrm{norm}|)^2=O_\epsilon(U^\epsilon)\) quadratic ideals of that norm. In the real case the relevant logarithmic shell in one embedding has width \(O(\log(2U))\), since the original coordinates have maximum comparable to \(\sqrt X\) and their rescalings have integer or square-root scale factors between 1 and \(O(U^2)\). The positive logarithmic spacing between units is bounded below uniformly over real quadratic fields (the smallest possible absolute value greater than 1 is at least the golden ratio). Imaginary fields have bounded unit groups, and split conics use integer divisors instead. Absorb the logarithm and divisor bounds into \(U^\epsilon\). This does not prove that the complement of a typical lone contact has such a small representative.

## Fixed nonzero offsets

Write the rational target \(R=A/B\) in lowest terms, with \(A\ne0\). At \(d=20\), equation (1) gives one of
\[
A^2=(\kappa\pm4B^2)a^2+5\kappa b^2,\qquad |\kappa|\ll 1+B^2+A^2/X
\]
for \(X\le p\le2X\). When \(\kappa=0\) is possible over the reals this would give \(R=\pm2a\). For unit shifts, every integer factor \(s+d(\ell-1)\) of the offset product is prime to 10. Hence \(v_2(R)=2(t_1+t_2)\) and \(v_5(R)=t_1+t_2\). An even integer \(R\) would be divisible by 5, forcing \(5\mid a\), impossible. The other potential zero coefficient would give \(R^2=\pm20b^2\), which is impossible for nonzero rational \(R\). At \(d=24\) the equation instead is
\[
A^2=(2\kappa-8B^2)a^2+3\kappa b^2,\qquad 0<\kappa\ll1+B^2+A^2/X .
\]
The only other possible zero coefficient would give \(R^2=12b^2\).

For fixed offsets these are finitely many fixed nondegenerate diagonal forms representing a fixed nonzero integer. Definite and split forms have finitely many solutions. For an indefinite nonsplit form, after multiplying by its first coefficient the solutions are fixed-norm elements in a real quadratic order. There are only finitely many ideals of the fixed absolute norm. For each principal ideal the generators differ by units; since \(p\asymp X\), the maximum coordinate is \(\asymp\sqrt X\), so the absolute value at one embedding lies in a fixed-factor shell of size \(\sqrt X\), or of size \(1/\sqrt X\). The unit lattice gives \(O(1)\) points per shell. This proves the dyadic and cumulative counts.

The [exact arithmetic check](../computations/factorial-orbit-phases-20-24.js) verified the phase for both pairs on all 520 and 525 primes in the respective classes through 40,000. The proof does not depend on these finite checks. Previous [general orbit bounds](factorial-superlogarithmic-rational-orbit-corridors.md) and the related [valuation-stabilizer improvement](factorial-orbit-valuation-stabilizers.md) do not exclude unrestricted unpaired prime squares.

The arithmetic implications of the phase congruences also have a [Lean check](../formal/FactorialOrbitPhases/BUILDING.md). The Gauss-sum phases are hypotheses of the formal arithmetic, not formalized in that file.
