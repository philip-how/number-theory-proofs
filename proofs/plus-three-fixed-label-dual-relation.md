# A fixed-base sieve for short dual relations at square hits of \(2^r+3\)

*AI-assisted proof note, December 2026. The base and shift are fixed here. The argument excludes a restricted dual relation, not arbitrary square divisors.*

Fix positive constants \(c<C\), \(I_0,S\), and a nonzero integer \(h\). Consider prime pairs \(r,p\in[cX,CX]\), \(p\nmid6\), such that \(p\) is ordinary to base 2, \(p^2\mid2^r+3\), and
\[
 d=\operatorname{ord}_p(2),\qquad I=(p-1)/d\le I_0 .
\]
There are \(O(X/\log^2 X)\) such pairs admitting a signed integer \(s\), \(|s|\le SX\), with \((-3)^s\equiv2^h\bmod p^2\). In particular these pairs occupy a zero proportion of the prime exponent rows. The implicit constant depends on the fixed parameters.

## Reduction to a bounded menu of forms

The exact order modulo \(p^2\) is \(pd\), so \(rs\equiv h\bmod pd\). Thus \(Irs=Ih+k p(p-1)\) for a bounded signed integer \(k\); \(k=0\) is impossible for large \(X\) because it would require \(r\mid h\). Put
\[
 U=4kI r,\qquad V=s,\qquad W=k(2p-1),\qquad c_0=k(4Ih-k).
\]
The variables have size \(O(X)\) and \(UV-W^2=c_0\). In fact the argument below applies whenever \((rs-h)/(p(p-1))\) has bounded reduced denominator: its numerator is then bounded too, and its numerator and denominator can replace \(k,I\) in the algebraic count.

If \(\Delta=-4c_0\) is a square, including zero, write \(w^2=k(k-4Ih)\). The fact that \(r\mid kp(p-1)+Ih\) gives \(r\mid 2kp-k\pm w\) for some sign. Hence \(2kp=\ell r+k\mp w\) for a bounded integer \(\ell\). The constant term is nonzero since \(kIh\ne0\), and \(\ell=0\) would bound \(p\). For nonzero \(\ell\), the two nonproportional linear forms for \(r,p\) on any eligible residue class have \(O(X/\log^2 X)\) simultaneous prime values by the elementary upper-bound sieve.

For nonsquare \(\Delta\), the integral binary forms \(Uu^2+2Wuv+Vv^2\) lie in finitely many proper classes of fixed discriminant; the possible contents divide a fixed integer. Thus each matrix of the form is \(g^\mathsf{T} S_0g\) with \(g\in\mathrm{SL}_2(\mathbb Z)\) and \(S_0\) from a fixed finite menu. One may take \(\|g\|\ll\sqrt X\). For a definite representative this follows from its values on the two columns. For an indefinite nonsplit representative, put the real form in coordinates proportional to \(xy\). If the coordinates of the two columns are \((a_i,b_i)\), their two diagonal products are \(O(X)\); the sum of the cross products is \(O(X)\) and their difference is a fixed determinant. Therefore \(\max_i|a_i|\max_j|b_j|\ll X\). A power of the fixed real quadratic unit in the integral stabilizer rescales these two maxima by reciprocal factors, making both \(O(\sqrt X)\) without changing the represented matrix.

## Counting the two prime entries

Write \(U(g)=F_0(v)\) for the value of the representative form on the first column \(v\), and \(W(g)\) for the pairing of the columns. At relevant \(g\), these satisfy \(U(g)=4kI r,\ W(g)+k=2kp\). We sieve their product for small prime factors, disregarding the finitely many exceptional primes dividing fixed coefficients or discriminants.

For a good sieve prime \(\ell\), there are \(\ell\) determinant-one completions of each nonzero first column \(v\). If \(U(v)\ne0\), exactly one such completion has \(W=-k\), since adding \(t v\) to the second column changes \(W\) by \(t U(v)\). If \(U(v)=0\), no completion has \(W=-k\): on that slice \(UV=k^2+c_0=4kIh\ne0\bmod\ell\). The number of nonzero isotropic \(v\)'s is \(2(\ell-1)\) if the discriminant is a square modulo \(\ell\) and zero otherwise. Consequently the local density of \(U(W+k)=0\) is
\[
 \nu_\ell=\frac{2+(\Delta/\ell)}{\ell}+O(\ell^{-2}).
\]
The nonprincipal quadratic character has bounded prime reciprocal sum, so the sieve dimension is 2. This explicit count is needed: the components of \(U=0\) are conjugate over a quadratic field, not individually rational.

For clarity, [Nevo–Sarnak, Theorem 3.2](https://web.math.princeton.edu/sarnak/NS-final-Oct-08.pdf) gives uniform congruence-class lattice counts in the norm ball of radius \(T\) in \(\mathrm{SL}_2(\mathbb Z)\), with error \(O(T^{2-\delta})\) per class for some \(\delta>0\). Reduction is surjective for squarefree moduli, and the Chinese remainder theorem gives product densities \(\nu_d\). Summing the lattice error over at most \(d^3\) classes gives \(O(d^3T^{2-\delta})\) for the sieve remainder at modulus \(d\). Applying the Selberg upper-bound sieve through \(z=T^\eta\) with fixed sufficiently small \(\eta>0\) yields \(O(T^2/\log^2 T)\) sifted points: the main denominator has size \(\gg(\log z)^2\), by the displayed local densities, and the weighted remainder for \(d\le z^2\) is \(O(T^{2-\delta}z^{8+\varepsilon})\). All eligible \(r,p\asymp X\) avoid the sieved primes, since the only fixed factors in the two entries have been removed from the sieve. Take \(T\asymp\sqrt X\). Different prime pairs give distinct represented matrices since \(U,W\) recover \(r,p\).

If \(\gcd(r,pd)=1\), the normalized inverse \(s_0/(pd)\), with \(s_0=r^{-1}\bmod pd\), cannot fall in any fixed menu of \(O(1/X)\)-width rational windows for more than the above number of pairs. Indeed for a fixed center \(a/q\), the integer \(s=q s_0-a pd\) has size \(O(X)\) and satisfies the dual relation with \(h=q\). No claim is made about the generic dual inverse of size comparable to \(pd\), or common Wieferich primes.
