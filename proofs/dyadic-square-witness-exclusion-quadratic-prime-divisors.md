# A prime-divisor family excluding near-root dyadic squares

*AI-assisted proof note. The exclusion applies to actual prime-square witnesses, but only to a constructed infinite set of primes and to exponents below the stated threshold.*

Fix a nonzero integer \(c\) and parity \(j\in\{0,1\}\). For \(c>0\) there are infinitely many distinct primes \(p\) with the following property:
\[
    n\equiv j\pmod2,\quad p^2\mid 2^n+c
       \quad\Longrightarrow\quad
    n\ \ge\ \frac{203}{82}\log_2 p-O_c(1).
\]
For \(c<0\) the analogous bound with constant \(24/11\) holds in every parity for which \(-2^jc\) is not a square, hence in at least one parity. Both are actual exclusions stronger than the immediate size limit \(n\ge2\log_2p-O_c(1)\). No condition of ordinariness or on Fermat quotients is used.

## The quadratic lift

Put \(a=2^j\) and \(y=2^{(n-j)/2}\). Let \(p\) be an odd prime divisor of \(x^2+ac\), with \(x\) a positive integer larger than \(|ac|\); assume \(p\nmid 2ac\). Write \(pK=x^2+ac\). If \(p^2\mid a y^2+c\), then
\[
 (2axy)^2\equiv4a^2c^2-4acpK\equiv(2ac-pK)^2\pmod{p^2},
 \qquad
 2axy\equiv\pm(2ac-pK)\pmod{p^2}.
\]
The last implication holds because \(2ac-pK\) is a unit and \(p\) is odd. Either sign gives a nonzero integer difference: the left side is a multiple of \(x\), while \(2ac-pK=ac-x^2\) is not. Thus
\[
      2a x y+|ac-x^2|\ge p^2.
\]
If \(p\gg x^\nu\) for some fixed \(\nu>1\), then the second term is \(o(p^2)\), and hence \(y\gg_c p^2/x\). It follows that \(n\ge(4-2/\nu)\log_2p-O_c(1)\).

## Infinitely many genuine primes

For \(c>0\) write \(ac=m^2d\) with \(d>0\) squarefree and take \(x=mz\). [Grimmelt–Merikoski, Theorem 1.1](https://arxiv.org/pdf/2505.00493v2), with their quadratic leading coefficient 1 and fixed \(h=d\), supplies some \(z\in[X,2X]\) with a prime divisor \(p>X^{1.312}\) of \(z^2+d\) for every sufficiently large \(X\). As the authors note, their prime-weight hypothesis in this fixed-parameter case follows unconditionally from the classical zero-free region. The primes are unbounded and divide \(x^2+ac=m^2(z^2+d)\). Take \(\nu=1.312\) in the lift, giving \(4-2/\nu=203/82\). For \(c<0\) with \(-ac\) nonsquare, [Hooley's theorem for \(x^2-D\)](https://doi.org/10.1007/BF02395047) gives unbounded \(p\gg x^{11/10}\); the same lift gives \(24/11\).

This uses prime **divisors** of the auxiliary quadratic, not conjectural prime values of that quadratic. The argument does not invoke effective abc; the separately available [effective-abc height cutoff](factorial-square-witness-exact-block-enumerator.md) is stronger asymptotically and applies to all primes, but at a much deeper threshold. The present elementary lift does not control the remaining primes or exponents.

## Higher depths on the same infinite prime families

For positive \(c\) the preceding construction can be restricted to an unbounded set of primes on which, simultaneously for the chosen parity \(j\),
\[
 \begin{array}{ll}
 p^3\mid2^n+c &\Longrightarrow\quad n\ge(3.3756-o(1))\log_2p,\\
 p^4\mid2^n+c &\Longrightarrow\quad n\ge(4.9356-o(1))\log_2p.
 \end{array}
\]
We use the positive-proportion consequence of the proof of Grimmelt–Merikoski for a fixed squarefree \(d>0\). In their Section 7 they obtain the input ranges for the sieve calculation in [Merikoski, Section 2.6](https://arxiv.org/pdf/1908.08816). That calculation has a strict upper bound less than \(0.998\) times the Chebyshev total for the primes between \(X\) and \(X^{1.312}\). With fixed \(d\) the same sieve calculation applies as explained there; the weighted total beyond \(X^{1.312}\) is therefore \(\gg X\log X\). Each input contributes \(O(\log X)\), so \(\gg X\) integers \(z\in[X,2X]\) have the indicated prime divisor. This stronger input, not just the statement of existence of one divisor, is used in the following deletion argument.

Use \(x=mz\), \(B=ac\), \(pK=x^2+B\) as above, and a dyadic prime range \(p\asymp P\) with \(P\gg X^{1.312}\) and \(P\ll X^2\). Thus \(K\ll X^2/P\ll p^{43/82}\). For \(e=3,4\), a hit modulo \(p^e\) gives \(xy/c\equiv\pm\sqrt{1-pK/B}\) with the branch congruent to \(1\bmod p\), truncated at degree \(e-1\) in \(pK\). Multiply by a fixed integer (depending on \(B,c,e\)) to obtain
\[
                D_e xy\equiv \pm P_e(pK)\pmod{p^e}.
\]
For \(e=3\) the right polynomial can be \(8B^2-4BT-T^2\); for \(e=4\) it can be \(16B^3-8B^2T-2BT^2-T^3\). The left constants are respectively \(8B^2/c\) and \(16B^3/c\). These congruences hold once \(p\nmid 2B\); uniqueness of the signed square root follows since the two signs differ modulo \(p\).

Let \(R\) be the least absolute residue of \(K^{e-1}\) modulo \(p\). If \(|R|>p^\sigma\), then
\[
 p^{e-1}|R|\le |D_exy|+
                         O_{B,e}\!\left(1+(pK)^{e-2}\right).
\]
For the values \(\sigma=.45\) at depth 3 and \(\sigma=.23\) at depth 4, the error is \(o(p^{e-1+\sigma})\). This forces \(xy\gg p^{e-1+\sigma}\); since \(x\ll p^{125/164}\), the exponent threshold follows. If \(K^{e-1}=R\) and \(|R|\le p^\sigma\), the full Taylor polynomial has size \(o(p^e)\). The difference is not zero, since at \(pK=x^2+B\) its right side modulo \(x\) is the fixed nonzero \(P_e(B)\), while the left side is a multiple of \(x\). This case instead gives \(xy\gg p^e\), stronger.

It remains to delete only \(o(X)\) choices of \(x\) with small centered residue and \(K^{e-1}\ne R\). For \(e=3\), put \(b=(K^2-R)/p>0\), so \(b\ll X^4/P^3\) and
\[
                       b x^2=K^3-RK-Bb.
\]
For each \(b,R\) this is an absolutely irreducible cubic (the cubic on the right cannot be a polynomial square). The [Bombieri–Pila plane-curve bound](https://perso.univ-rennes1.fr/michel.coste/polyens/BombieriPila.pdf) gives \(O_\varepsilon(X^{1/3+\varepsilon})\) integer points uniformly in an \(O(X)\) box. Summing over \(b,R\), the bound per dyadic range is \(O_\varepsilon(X^{4+1/3+\varepsilon}P^{-3+.45})=o(X/\log X)\), with a fixed power saving. For \(e=4\), for each possible \(K,R\) the nonzero integer \(K^3-R\) has only \(O(1)\) prime divisors in \([P,2P]\), and each \(p,K\) determines at most one positive \(x\). The cost is \(O(X^2P^{-1+.23})=o(X/\log X)\). Summing over dyadic \(P\) and removing both exceptional sets leaves \(\gg X\) auxiliary rows. Their primes are unbounded and satisfy both higher-depth conclusions. Like the square case, these are independent of abc and do not exclude arbitrary large exponents.
