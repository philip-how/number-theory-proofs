# A sub-one-fifth square-witness exponent on binary cubic prime families

*AI-assisted proof note. The cutoff applies to the explicitly selected sparse prime families below, not to every possible owner. No squarefree-infinitude conclusion is asserted.*

Fix \(c=3\) or \(-3\) and one residue of \(n\bmod3\). There is a positive constant \(\delta_2\) and an infinite family of represented primes \(p\equiv5\bmod24\) such that every actual square contact \(p^2\mid2^n+c\) in that residue class satisfies
\[
                    p\ll 2^{n/(5+\delta_2)}(n+1)^{6/(5+\delta_2)} .
\]
The family contains \(\gg Y^{2/3}/(\log Y)^C\) distinct primes in suitable fixed-proportional ranges \(p\asymp Y\), with \(C\) fixed. This is an arithmetic filter on a known prime-value family, not a distribution hypothesis for Fermat quotients. Its input beyond elementary estimates is the binary cubic prime theorem of Heath-Brown–Moroz and the classical upper-bound sieve. This is an abc-free structural bound; it does not improve the [checked effective abc asymptotic](effective-abc-high-square-witnesses.md) for unrestricted owners at sufficiently large exponents.

## 1. Two moduli in the exact lift

Choose \(j\in\{0,1,2\}\) with \(3\mid n+j\), put \(D=2^j c\), \(x=2^{(n+j)/3}\), and use \(p=a^3+D^2b^3\) with positive \(a,b\asymp H\). Choose fixed classes modulo 24 so that \(a\equiv2\bmod3\), \(b\) is a unit modulo 24, and \(p\equiv5\bmod8\). For \(|D|=3,6,12\) one can take \((a,b)\equiv(2,5),(17,1),(5,1)\bmod24\), respectively. The cubic is irreducible and has no fixed prime divisor on the chosen progression: for primes dividing 24 the output is \(5\bmod24\), and at every other prime one can impose \(a=1,b=0\) modulo that prime. The [Heath-Brown–Moroz positive-box theorem](https://ora.ox.ac.uk/objects/uuid%3Af9bbed32-c170-427e-b683-8fd72a426827/files/m98f5c889f0f41496bdbd5f3cfca2b711), Theorem 2, gives \(\gg N^2/\log H\) distinct primes from a square box in the progression parameters of side \(N=H/(\log H)^{C_0}\) about scale \(H\). In particular \(p\asymp H^3\).

By the [binary norm lift](shifted-power-binary-norm-square-witness-bounds.md), any actual square has a nonzero integer
\[
 J=\frac{p+3D b^2(ax-Db)}{p^2},\qquad
 J\equiv p^{-1}\equiv a^{-3}\pmod{b^2},\qquad
 J\equiv-2p^{-1}\equiv-2(D^2b^3)^{-1}\pmod a.
\]
Moreover \(|p^2J|\ll p(x+1)\). For a prime representation \((a,b)\), both coordinates are coprime, and \(D\) is invertible modulo \(b\) by its specified class.

## 2. Most prime values need not have rough coordinates

Choose constants \(0<\delta_2<\kappa_2<\delta_1/100<\delta_1<\kappa_1\), with \(\kappa_1=1/1000\). We will take each \(\delta_i/\kappa_i\) sufficiently small. Require a prime \(r\mid b\) with \(H^{\delta_1}\le r\le H^{\kappa_1}\), and another prime \(r'\mid a\) with \(H^{\delta_2}\le r'\le H^{\kappa_2}\). Also discard \(b\)'s whose squarefull part (the product of all prime powers of exponent at least two) exceeds \(H^{\delta_1/8}\).

Here is why these deletions leave \(\gg N^2/\log H\) distinct prime values. For the complement of either medium-factor condition, apply the [upper-bound sieve](https://www.cambridge.org/core/journals/journal-of-the-institute-of-mathematics-of-jussieu/article/polynomials-represented-by-norm-forms-via-the-beta-sieve/967CC74D681A1832C0AA219B4DF1A6CB#sec4-1) in the two progression parameters, sifting through \(H^{\kappa_i}\). At a prime \(\ell\) outside a fixed exceptional set, always forbid the zeroes of the cubic form, and additionally forbid the zero coordinate being sifted at \(\ell\in[H^{\delta_i},H^{\kappa_i}]\). The respective local forbidden densities are
\[
 g(\ell)=\rho(\ell)/\ell+O(\ell^{-2}),\qquad
 g(\ell)=(\rho(\ell)+1)/\ell+O(\ell^{-2}),
\]
where \(\rho(\ell)\le3\) counts the roots of the underlying cubic modulo \(\ell\). Indeed the form has \(\rho(\ell)(\ell-1)+1\) zeros and intersects either coordinate axis only at the origin at good primes. The prime-ideal Mertens estimate for its fixed cubic field gives \(\sum_{\ell\le z}\rho(\ell)/\ell=\log\log z+O(1)\). Thus the sieve product is \(O((\delta_i/\kappa_i)/\log H)\). For a squarefree modulus \(d\) of the sieve, the lattice count has error \(O(4^{\omega(d)}(N+d))\), since the local sets have size at most \(4\ell\). With level \(H^{1/4}\) and the above tiny \(\kappa_i\), the upper sieve has dimension at most four and bounded upper sieve factor. Summing the residue errors gives \(H^{5/4+o(1)}\), negligible here. Each complement therefore contributes \(O((\delta_i/\kappa_i)N^2/\log H)+o(N^2/\log H)\) integer pairs. Independently choose the two ratios small relative to the fixed Heath-Brown–Moroz constant. A discarded squarefull part \(>H^{\delta_1/8}\) forces a square divisor \(d^2\) of \(b\) with \(d>H^{\delta_1/24}\). Summing \(O(H/d^2)\) from this lower limit shows the discarded integers \(b\) contribute \(O(N H^{1-\delta_1/24})\) pairs, also negligible. In particular \(r^2\nmid b\) on the retained pairs.

## 3. Completion at the square modulus after removing one medium factor

For each retained \(b\), choose one such \(r\) and write \(b=rs\). Then \((r,s)=1\), \(s\ll H^{1-\delta_1}\), and the squarefull part \(s_2\) of \(s\) is at most \(H^{\delta_1/8}\). For a fixed eligible \(r'\nmid b\), write \(a=r'v\); the progression in \(v\) has length \(N'\asymp N/r'\) and step coprime to \(b\). CRT converts the exact residues in §1 into the normalized phase
\[
 \frac{J}{b^2r'}\equiv r'^{-4}v^{-3}/b^2
                      -2D^{-2}b^{-5}/r' \pmod1.
\]
In such a formula the numerator of each fraction is reduced modulo its own denominator: inverses in the first term are modulo \(b^2\), and in the second modulo \(r'\). This follows by multiplying each residue by the inverse of the other modulus. In particular the second term is constant in \(v\).

For completeness, the first term has a power-saving Fourier bound over the units \(v\) in this progression, for \(1\le k\le H^{\delta_1/8}\). Extend the interval weights by zero and apply van der Corput with shifts by \(h r^2\) **in the progression index**, \(1\le h\le R=\lfloor H^{\delta_1}\rfloor\). The total shift \(Rr^2\) is \(o(N')\). The phase difference cancels modulo \(r^2\), leaving inverse-cube differences modulo \(s^2\). Denote the shifted input difference by \(w\); it is a unit multiple of \(h r^2\) at primes dividing \(s\). By Fourier completion, a correlation is bounded by a logarithmic factor times the largest complete sum modulo \(s^2\) for the rational phase \(A[(v+w)^{-3}-v^{-3}]\) plus a linear twist, omitting poles, with \(A\) a unit multiple of \(k\). To impose \(r\nmid v\), subtract its one excluded progression; the new step is still invertible modulo \(s^2\), so the same bound applies.

At an exact-exponent-one prime \(\ell\mid s\), split a complete sum modulo \(\ell^2\) into lifts of points modulo \(\ell\). The sum over the lifts is zero unless the derivative, including the linear twist, vanishes modulo \(\ell\); otherwise it costs \(\ell\). For \(\ell\nmid 6kh\), the derivative has distinct poles and its numerator has bounded degree, giving \(O(\ell)\). At \(\ell\mid 6kh\) use \(\ell^2\). The primes dividing 6 are absent here by the choice of \(b\). Use the trivial \(s_2^2\) bound on the squarefull part. CRT supplies the complete bound
\[
             s\,s_2\, H^{o(1)}\gcd(kh,s).
\]
All affine changes coming from the fixed progression or from the excluded \(r\)-progression have unit slope at primes dividing \(s\), so preserve this estimate. Also
\[
 \sum_{h\le R}\gcd(kh,s)\le kR\,\tau(s).
\]
The latter follows by expanding \(\gcd(h,s)=\sum_{d\mid h,\,d\mid s}\varphi(d)\). Thus the normalized mean correlation is \(\ll H^{-\delta_1+\delta_1/8+\delta_1/8+\kappa_2+o(1)}\). The van der Corput bound, with its additional \(1/R\) term, gives a power saving, uniformly in the retained \(b,r'\) and all the indicated frequencies.

## 4. Removing small absolute representatives

By Erdős–Turán, for each retained \(b,r'\) there are \(O(N'/(\log H)^2)\) eligible \(v\) for which the normalized phase lies within \(1/(\log H)^2\) of an integer. Here the constant shift in the CRT formula does not affect Fourier magnitudes. Sum over \(b\) in its box and all medium primes \(r'\): the total is \(O(N^2/(\log H)^2)\), since \(\sum_{H^{\delta_2}\le r'\le H^{\kappa_2}}1/r'=O_{\delta_2,\kappa_2}(1)\). This is negligible compared with the supplied prime values, even if all discarded pairs generated distinct primes. Each remaining prime has a clean representation and some eligible \(r'\), hence
\[
 |J|\ge b^2r'/(\log H)^2\gg H^{2+\delta_2}/(\log H)^2.
\]
Since \(p\asymp H^3\), comparing with \(|p^2J|\ll p(x+1)\) gives \(p^{(5+\delta_2)/3}\ll(x+1)(\log p)^2\). The initial linear-in-\(x\) bound gives \(\log p=O(n+1)\), proving the displayed cutoff. No part of this sieve estimates witnesses on prime families without the stipulated representation.

## Other fixed translates, including the prime-rank Fermat rows

The same proof works for a fixed nonzero integer \(c\), in every residue class for which \(D=2^j c\) is not a rational cube. It is not necessary to require \(p\equiv5\bmod24\); only odd \(p\equiv2\bmod3\) and fixed unit conditions on the modulus variable \(b\) were used. In the form \(a^3+D^2b^3\), take \(b\equiv1\pmod{6\operatorname{rad}(|D|)}\). Take \(a\) even if \(D\) is odd, odd if \(D\) is even, with \(a\equiv2\bmod3\) if \(3\mid D\) and \(a\equiv1\bmod3\) otherwise. At primes \(\ell\ge5\) dividing \(D\) take \(a\equiv1\bmod\ell\). These choices make the form an odd unit of value \(2\bmod3\), and nonzero at the other primes of the fixed modulus. At primes outside that modulus choose \(a\equiv1,b\equiv0\) to see that there is no fixed divisor. The prime theorem and the filters then apply unchanged, with constants depending on \(D\).

In particular for \(c=1\), the two classes \(n\equiv1,2\bmod3\) have \(D=4,2\), respectively. Thus the same **unconditional sparse-family sub-one-fifth cutoff** applies to each dyadic prime-exponent slice \(n=2^s r\) with prime \(r>3\), selecting the appropriate family according to its residue class. This does not include the class \(n\equiv0\bmod3\) for \(c=1\) by this construction, nor does it control prime witnesses outside the represented families.

## A single prime family for both signs of \(2^n\pm1\), at every exponent

One can use the **same retained prime family** for both signs and both nonzero exponent residues by taking
\[
                         p=a^3+4b^3,\qquad a,b\equiv1\pmod6
\]
in the positive-square boxes. One can additionally prescribe any odd residue for \(p\bmod8\): take \(b\) odd and \(a\equiv p-4\bmod8\), and keep the two residues modulo 3. This permits, for example, \(p\equiv11\bmod24\) (exact 2-part of the order of 2 equal to \(2\)) or \(p\equiv5\bmod24\) (exact 2-part equal to \(4\)). Consequently the family need not be excluded in advance by the dyadic rank condition on the first two Fermat seed slices. In selecting the medium factors, require *each* coordinate to have a prime factor in each of the two ranges \([H^{\delta_i},H^{\kappa_i}]\), \(i=1,2\), and discard large squarefull parts of either coordinate. Apply the complement sieve separately to the four failures, shrinking \(\delta_i/\kappa_i\) to absorb the union. Also apply the inverse filter twice, once with each coordinate playing the role of the square modulus; each discard is \(O(N^2/\log^2 H)\). Heath-Brown–Moroz still supplies \(\gg N^2/\log H\) retained prime values. They are odd and \(2\bmod3\).

If \(n\equiv2\bmod3\), the cubic target has \(D=\pm2\) and the second binary norm form applies with this same \(p\). Its phase for either sign is
\[
 J\equiv p^{-1}\pmod{b^2},\qquad J\equiv-2p^{-1}\pmod a.
\]
If \(n\equiv1\bmod3\), the cubic target has \(D=\pm4\), and use \(p=a^3+D(b')^3\) with \(b'=b\) for \(D=4\) and \(b'=-b\) for \(D=-4\). The first-form lifting expansion is valid with that signed \(b'\); its nonzero multiple of \(p^2\) still has absolute size \(O(p(x+1))\). Its phase, for **either** sign, is
\[
 J\equiv p^{-1}\pmod{a^2},\qquad J\equiv-2p^{-1}\pmod b.
\]
For the latter phase interchange \(a,b\) in the filtering argument; with \(r'\mid b\), write \(b=r'v\), and the normalized phase is \((4r'^4)^{-1}v^{-3}/a^2-2a^{-5}/r'\bmod1\). The inverse-cube estimate is unchanged.

Finally write an arbitrary positive \(n\) as \(3^t m\), \(3\nmid m\). At these primes \(p\equiv2\bmod3\) the cube map modulo \(p^2\) is bijective, so \(p^2\mid2^n\pm1\) is equivalent to \(p^2\mid2^m\pm1\). Hence **one fixed sparse family** controls both signs at all exponents, with the cutoff
\[
                    p\ll 2^{m/(5+\delta_2)}(m+1)^{6/(5+\delta_2)} .
\]
No claim that all large candidate primes lie in this family is made.
