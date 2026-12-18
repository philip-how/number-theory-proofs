# Rotated angle exclusions for actual prime-power divisors of fixed dyadic shifts

*AI-assisted proof note. These are deterministic exclusions in prescribed coefficient sectors, not bounds on all squared prime divisors. The sector prime count itself does not supply an incidence bound on exponent rows.*

Fix \(c>0\), an exponent parity \(j\in\{0,1\}\), and a depth \(e\ge2\). Write \(n=2h+j,\ a=2^j,\ z=2^h\) and \(ac=Dt^2\) with \(D>0\) squarefree. In the imaginary quadratic field with \(\omega^2=-D\), the target is the norm of \(az+t\omega\), divided by \(a\). If a split prime \(p\nmid 2c\) is an actual \(p^e\)-divisor, exactly one prime ideal above \(p\) divides \(az+t\omega\), with valuation at least \(e\). Principalize that ideal by a fixed representative of its inverse class, choose a generator \(\pi\), and write a fixed integer multiple of \(\pi^e\) as \(U+V\omega\) with integer coordinates. Away from the representatives' fixed prime support, both this element and \(az+t\omega\) vanish at the chosen \(p\)-adic place modulo \(p^e\). Hence
\[
                    p^e\mid azV-tU.                                      \tag{1}
\]
With the other conjugate orientation one changes the sign of \(U\) in (1). Moreover \(p\nmid V\): if \(p\mid V\), the ideal divisibility forces \(p\mid U\), which is impossible at the opposite prime ideal. At infinity \(|U+V\omega|\asymp_{c,e}p^{e/2}\).

## Rational rotations after the prime has been powered

For any primitive integer vector \((i,\ell)\), put \(\alpha=i+\ell\omega\) and \(U'+V'\omega=\alpha(U+V\omega)\). The congruence (1) still applies to the rotated pair \(U',V'\); no inverse of the new second coordinate is needed. Divide \(U,V\) first by their common 2-power so at least one is odd, without changing (1); this division is by a bounded constant because the norm is a fixed constant times \(p^e\).

We can impose fixed parity conditions on \(i,\ell\) ensuring \(v_2(U')\le1\):
- if \(U\) is odd, use \(i\) odd and \(\ell\) even;
- if \(U\) is even, \(V\) odd, and \(D\) odd, use \(i,\ell\) odd;
- if \(U\) is even, \(V\) odd, and \(D\) even, take \(i\) odd and choose the parity of \(\ell\) so that \(U'/2=i(U/2)-(D/2)\ell V\) is odd.

Because \(az\) is divisible by arbitrarily high powers of 2 as \(h\) grows, \(azV'\mp tU'\) is then nonzero for every sufficiently large \(h\), uniformly in the rotation. Thus
\[
                 az\,|V'|+t|U'|<p^e                                     \tag{2}
\]
is an exact exclusion of ownership, independently of the cofactor. In fact if (2) holds with \(az\) replaced by an upper bound \(X\), it excludes **every sufficiently large exponent of this parity with \(az\le X\)**.

For \(P\le p\le2P\), put \(R=X/P^{e/2}\) and suppose \(R\) is large and \(R\le P^{e/2}\). Take \(|\alpha|\) in a fixed small annulus \([bR,2bR]\) in an interior angular quadrant, in the indicated parity class. If the angle of \(U+V\omega\) differs from \(-\arg\alpha\bmod\pi\) by at most \(b/R^2\), then \(|U'|\ll b R P^{e/2}\) and \(X|V'|\ll b^2 P^e\), so (2) holds for sufficiently small fixed \(b=b(c,e)\). There are \(\gg_{c,e}R^2\) such primitive directions by the usual Möbius count in a fixed annular lattice region (the specified parity classes admit primitive vectors). Their distinct angles are separated by \(\gg_{c,e}R^{-2}\) since the determinants of distinct primitive vectors are nonzero integers. With smaller fixed apertures one obtains disjoint sectors of positive total angular measure. This rotation acts **after** taking the \(e\)th power, rather than rotating the prime generator before powering as in the [earlier coefficient-cone note](dyadic-quadratic-field-prime-power-angles.md).

## A narrower real-axis envelope at every fixed depth

Restrict now to principal split primes with a generator \(\pi\) whose argument is \(O(p^{-0.235})\) near the real axis. There are such primes arbitrarily large, by [Harman–Kumchev–Lewis, Theorem 2](https://tigerweb.towson.edu/akumchev/a13.pdf) applied in the principal class with norm interval \([P,2P]\), and discarding degree-two ideals. The Hecke-character angle differs by a fixed multiplier from the generator angle after a choice of unit. Use \(U+V\omega=2\pi^e\) (the factor 2 clears the possible half-integral coefficients), so \(U^2+D V^2=4p^e\) and \(|V|\ll_e p^{e/2-0.235}\).

Except for finitely many witnesses, the integer in (1) cannot vanish. If it did, \(t^2\,4p^e=V^2((az)^2+Dt^2)\) and \(p\nmid V\) would bound the nonzero integer \(V\) by a constant depending only on \(t\). For \(e=2\) the equation would make \((az)^2+Dt^2\) a rational square and hence an integer square, impossible between consecutive squares for large \(z\). For every fixed \(e\ge3\), fixing one of the bounded \(V\)'s gives
\[
                     (azV)^2=4t^2p^e-Dt^2V^2;
\]
the polynomial on the right has distinct roots and degree at least three. Siegel's theorem on integral points gives finitely many solutions, with no effectiveness asserted here. Thus any sufficiently large actual witness in this cone has
\[
 p^e\le az\,|V|+t|U|\ll_{c,e}2^{n/2}p^{e/2-0.235}+p^{e/2},
 \qquad
                         p\ll_{c,e}2^{n/(e+0.47)} .
\]
At \(c=3,e=2\) the exponent is \(100/247\), improving \(100/241\) from the earlier coefficient-cone argument on precisely this narrow moving-angle family. For \(c=3\) the direct integer norm-\(p^2\) formulas use \(U=Aa_0^2-Bb_0^2,\ V=2a_0b_0\), where \(p=Aa_0^2+Bb_0^2\), \(AB=3\) or \(6\), after setting the norm coordinate to \(2^{n/2}\) or \(2^{(n+1)/2}\) according to parity. This also gives the elementary bound \(x\ge\sqrt D(p-1)/|\sin(2\theta)|\) in those forms for \(x^2+D\).

The angular formula bounds actual witnesses of all lifted-order types in those sectors. It does not address primes at unrestricted angles, and no count of prime-divisor incidences across general exponent rows follows from sector populations.
