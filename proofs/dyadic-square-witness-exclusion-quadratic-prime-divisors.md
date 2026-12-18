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
