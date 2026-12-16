# Exact factorial square divisors at moving quartic centres

There is an effective \(\delta_0>0\) with the following property. Fix \(0\le\gamma<\delta<\delta_0\), and let \(1\le a\le n^\gamma\) be squarefree and coprime to \(3\). Let \(b\) be any prime with \(n^\delta\le b\le 2n^\delta\). There is an absolute \(\mu>0\) such that, for all sufficiently large \(n\), no prime \(p\) satisfies all three conditions
\[
 p^2\mid n!+3,\qquad
 a\frac{n!+3}{p^2}\equiv 2a\pmod p,\qquad
 \left|p-\left(\frac{a n!}{b}\right)^{1/4}\right|\le\mu a b^2.
\]
The same conclusion holds with integer \(p\) in the window. This is an exclusion at one specified quotient digit, not an exclusion of arbitrary square divisors or a resolution of Erdős #1102. Since \(p>a\) in this window, the digit condition is equivalently \((n!+3)/p^2\equiv2\bmod p\).

## The quartic

Set \(x=bp\), \(A=3a\), \(r=2a\), \(Q=(n!+3)/p^2\), and \(B=(aQ-r)/p-bp\). The digit condition makes \(B\) integral. Then
\[
 f(X)=X^4+B X^3+brX^2-A b^3,\qquad f(x)=ab^3 n!.
\]
At the centre \(p_0=(a n!/b)^{1/4}\), the defining real function for \(B\) is \(3a/p_0^3-r/p_0=o(1)\), and its derivative is \(-4b+o(b)\) throughout the window. Thus \(|B|\le 5\mu a b^3+o(1)\). All coefficients have size at most \(O(ab^3)\). In particular, any nonzero polynomial discriminant below, and the discriminant of any of its bounded-degree splitting fields, has absolute value \(\ll (ab)^{K}\) for an absolute \(K\). For the field bound, the ramified primes divide the polynomial discriminant and their discriminant exponents are bounded in fixed degree. We take \(\delta_0\) small enough that these quantities are \(O(n^{1/4})\); the analytic step below may require a smaller \(\delta_0\).

At every prime \(\ell=O(n^{1/2})\), the factorial evaluation forces a root of \(f\) in \(\mathbb Q_\ell\) whenever \(f\) is separable. In fact \(v_\ell(f(x))\ge\lfloor n/\ell\rfloor\gg\sqrt n\), whereas \(v_\ell(\operatorname{Disc} f)=O(\log n)\). The Bezout identity for the resultant of \(f,f'\) shows \(v_\ell(f'(x))\le v_\ell(\operatorname{Disc} f)\); strong Hensel now applies.

## No linear factor

If \(f\) is irreducible, its transitive group on four roots has a fixed-point-free element by the orbit-counting lemma. Every fixed-point-free permutation on four points swaps the two blocks of some partition into pairs. Fix that partition, let \(K\) be the field fixed by its stabilizer, and let \(M/K\) be the quadratic extension given by swapping its blocks. Every swapping permutation has no fixed point. Each potentially ramified rational prime divides \(\operatorname{Disc}f\), and at each such prime the local root excludes a swapping element in any local decomposition group. The extension \(M/K\) is also unramified at real places since \(f(0)<0\) and \(f\) has a real root, so complex conjugation fixes a root. Ordinary Hilbert class reciprocity and Minkowski's bound give a prime ideal of \(K\) of nontrivial Frobenius with norm \(\ll \sqrt{|D_K|}\): choose a nonkernel ideal class with that bound and factor its representative. Its rational prime is \(O(n^{1/2})\); the nontrivial relative Frobenius forces a swapping element in a local decomposition group. This contradicts the local root.

If \(f\) is a product of two distinct irreducible quadratics, their splitting-field compositum has an element nontrivial in both factors. Use the fixed field of this order-two subgroup as \(K\), with the compositum \(M\), and repeat the argument. A simultaneous nontrivial sign fixes no root of \(f\). The real-root argument still applies. Finally a repeated irreducible quadratic would make \(f\) a square, impossible since the constant term is negative. This exhausts the no-linear-factor case.

## A linear factor and a fixed sign field

An integer root \(u\) has \(u^2\mid A b^3\) by dividing \(f\) by \(X-u\) and comparing the constant and linear coefficients. Since \(A\) is squarefree and \(b>A\) for large \(n\), \(u=\pm1\) or \(\pm b\). The identity
\[
 B=(A b^3-u^4-bru^2)/u^3
\]
excludes \(u=\pm1\) when \(\mu\) is small. If \(u=\pm b\), the remaining factor is
\[
 g_\pm(X)=X^3\pm aX^2+3abX\pm3ab^2,\qquad
 \operatorname{Disc}(g_\pm)=-3a^2b^2(9b-a)^2.
\]
Any rational root of \(g_\pm\) would be another root of \(f\), hence \(\pm b\). For \(g_+\) the values at \(b,-b\) are \(b^2(b+7a)\) and \(b^2(-b+a)\); neither is zero. For \(g_-\) use reflection. Thus the cubic has Galois group \(S_3\) with the **fixed** quadratic sign field \(\mathbb Q(\sqrt{-3})\).

We use [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) for the class of 3-cycles, choosing the abelian subgroup \(A_3\). Its only real character is the trivial one, whose Hecke \(L\)-function is the zeta function of the fixed quadratic sign field. That fixed function has no zero in a sufficiently small fixed left-neighbourhood of 1. Thus on \(n^{1/8}\le t\le n\) the exceptional-zero term is negligible uniformly (or absent), and the relative error in the theorem can be made smaller than a fixed sufficiently small constant by reducing \(\delta_0\). Indeed the degree is bounded and the logarithm of every conductor is \(O(\delta\log n+1)\) by the conductor–discriminant formula. Consequently the 3-cycle count satisfies \(\pi_3(t)\ge 0.32\operatorname{Li}(t)\) uniformly there.

At an unramified 3-cycle prime, \(g_\pm\) has no root modulo the prime, so \(\ell^{v_\ell(n!)}\) divides \(x-u\). Removing any primes dividing the polynomial discriminant or \(ab\) costs \(o(n)\) in the weighted sum over primes above \(n^{1/8}\), since their total log weight is \(O(\log n)\). Partial summation with weight \((\log \ell)/\ell\), and \(v_\ell(n!)\ge n/\ell-1\), gives
\[
 \log |x-u|\ \ge\ (0.32\cdot 7/8+o(1))n\log n.
\]
The two boundary terms in the prime partial summation are bounded and \(\sum_{\ell\le n}\log \ell=O(n)\), so neither affects the main coefficient. But \(x=bp\) is within a polynomial distance of \(bp_0\), giving \(\log |x-u|=(1/4+o(1))n\log n\). The two bounds are incompatible. This proves the claimed uniform exclusion.

## An annulus with a genuinely growing quotient digit

There is also an effective \(\kappa_0>0\) for the following fixed numerator and shift. For any fixed \(0<\kappa<\kappa_0\), every prime \(q\) with \(n^\kappa\le q\le2n^\kappa\) has this property: no integer \(p\) with
\[
 \frac{q^3}{8}\le \left|p-\left(\frac{n!}{q^3}\right)^{1/4}\right|\le\frac{q^3}{2}
\]
satisfies \(p^2\mid n!+3\) and \((n!+3)/p^2\equiv 2q^4\bmod p\). Here both the denominator \(q^3\) and the signed digit \(2q^4\) grow as powers of \(n\).

Use \(a=1,\ b=q^3,\ r=2q^4\) in the quartic. Its coefficients are small powers of \(n\), \(f(0)<0\), and \(|B|\) lies between \((1/2+o(1))q^6\) and \((2+o(1))q^6\). Thus the no-linear-factor argument still applies for small enough \(\kappa\). A linear root has \(u^2\mid 3q^9\); for large \(q\) this gives \(u=\pm q^j\) with \(0\le j\le4\). Its necessary line is
\[
 B=3q^9/u^3-2q^7/u-u .
\]
The magnitude is of order \(q^9\) at \(j=0\) and at most \(O(q^5)\) for \(j\ge2\). Hence only \(u=\pm q\) remains. Its cubic cofactor is \(X^3\pm q^6X^2+3q^7X\pm3q^8\); the plus version at \(q,-q\) takes values \(q^3+7q^8,q^8-q^3\), checking irreducibility by the same root menu. Direct substitution gives discriminant \(-3q^{16}(9-q^5)^2\), again with fixed sign field \(\mathbb Q(\sqrt{-3})\). The uniform three-cycle argument on the same interval applies with \(\kappa_0\) small, and gives the identical contradiction.

## A whole interval of digits on the same annulus

In the last annulus, one may instead allow **every** integer \(r\) with \(q^{9/2}\le |r|\le2q^{9/2}\), imposing \((n!+3)/p^2\equiv r\bmod p\). Keep \(b=q^3\) and \(a=1\). Again \(|B|\) is of order \(q^6\) and the coefficients have sufficiently small polynomial height. The only possible integer roots are \(u=\pm q^j\) with \(0\le j\le4\). In
\[
 B=3q^9/u^3-q^3r/u-u
\]
the largest term has a unique exponent, respectively \(9,13/2,11/2,9/2,4\) as \(j=0,1,2,3,4\). Its coefficient is bounded away from zero uniformly on either signed digit interval. None has exponent \(6\), so no integer root can occur. The no-linear-factor proof alone gives the exclusion, without using a prime-distribution estimate for the cubic.
