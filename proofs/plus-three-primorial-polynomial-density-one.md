# Density-one ordinary-square cutoff on growing primorial strides

*AI-assisted proof note, 16 December 2026. This concerns the actual fixed shift \(+3\). It does not exclude all primes above the cutoff or relevant common-Wieferich primes.*

Let \(f\in\mathbb Z[T]\) be fixed, nonconstant, with positive leading coefficient and degree \(D\). Let \(B\to\infty\), and set
\[
 M_B=\prod_{q\le B,\ q\ {\rm prime}}q^{\lfloor2\log B/\log q\rfloor}.
\]
For \(B=(\log X)^a\), \(0<a<1\), a density-one subset of \(1\le j\le X\) has no ordinary prime square \(p^2\mid 2^{M_B f(j)}+3\) through
\[
 Y=o(X\log X\log\log X).
\]
All primes \(p\le B\), ordinary or not, are excluded outright for sufficiently late rows. Here ordinary means \(\operatorname{ord}_{p^2}(2)=p\operatorname{ord}_p(2)\). At \(Y=X\log X(\log\log X)^{1-\rho}\), \(0<\rho<1\), the exceptional fraction is \(O((\log\log X)^{-\rho})\).

If \(j\) is restricted to \(\Omega(j)=k\) for fixed \(k\ge1\), the unconditional cutoff is \(Y=o(X(\log\log X)^k)\) with density one in that sample, and at \(Y=X(\log\log X)^{k-\rho}\) the analogous exceptional fraction is \(O((\log\log X)^{-\rho})\). Under the Dedekind ERH input cited in [the supporting-prime note](polynomial-exponents-sparse-prime-support.md), taking \(B=X^\gamma\) with fixed small \(\gamma>0\) gives \(Y=o(X(\log X)^2)\) for integer parameters and \(Y=o(X\log X(\log\log X)^{k-1})\) for the fixed almost-prime sample. These are parameter-\(j\) scales; the actual exponent is \(M_Bf(j)\).

## A decaying infinite formal mass

For \(p\le B\), its order modulo \(p^2\), if \(p\) is odd, divides \(p(p-1)\), which divides \(M_B\). The value is then \(4\bmod p^2\); \(p=2\) is inactive on all positive late exponents. For \(p>B\), put \(d=\operatorname{ord}_p(2)\) and \(R=d/\gcd(d,M_B)\). A true tame hit forces \(-3\in\langle 2^{M_B}\bmod p\rangle\). Thus \(R>1\) and \(\operatorname{ord}_p(-3)\mid R\).

We claim
\[
 \sum_{\substack{p>B\\-3\in\langle 2^{M_B}\bmod p\rangle}}
 \frac{\log p}{p R}\ll \frac{\log B}{B}.
\]
For \(B<p\le B^2\), \(R>1\) implies a prime factor \(q>B\) in \(d\): all prime powers at bases \(q\le B\) through size \(B^2\) are already in \(M_B\). Thus \(R>B\), and each dyadic band costs \(O(1/B)\). Above \(B^2\), use \(\sum_{\operatorname{ord}_p(-3)\le T}\log p=O(T^2)\), since these primes divide the product of the nonzero \(3^e-(-1)^e\) for \(e\le T\). On \(P\le p<2P\), integrating the bound \(\min(O(T^2),O(P))\) gives \(\sum(\log p)/R\ll\sqrt P\). The summed tail costs \(O(1/B)\). It follows by Hölder that, for every fixed \(0<\beta<1\),
\[
 \sum_{\substack{p>B\\-3\in\langle 2^{M_B}\bmod p\rangle}}\frac1{pR^\beta}
 \ll_\beta B^{-\beta}.
\]
Indeed apply Hölder to \((\log p/(pR))^\beta\) and \((1/(p(\log p)^{\beta/(1-\beta)}))^{1-\beta}\); the second sum before taking its power is \(O_\beta((\log B)^{-\beta/(1-\beta)})\).

## Transfer to finite samples

For ordinary \(p>B\), the exact order of \(2^{M_B}\bmod p^2\) is \(pR\) because \(p\nmid M_B\). A square hit fixes \(f(j)\) modulo \(pR\). The [Lagrange root bound and sample estimates](polynomial-exponent-ordinary-square-density.md) therefore apply with \(R\) in place of the tame period \(d\). In particular the length-proportional term has total \(O_f(X B^{-\beta})\) for any \(0<\beta<1/D\); the low-prime additive errors sum to \(O_f(P_*(\log P_*)^{D-1})\) up to \(P_*=X/(\log X)^{D+3}\), since \(R\mid p-1\). For primes above \(P_*\), use the wild bound \(D(1+X/p)\).

The supporting-prime sieve for \(M_B f(j)\) is **uniform** in \(B\). Its Kummer fields are unchanged: the bases are still \(2,-3\). At a good auxiliary prime \(q\) use the menu \((M_B f)(\mathbb F_q)\). If \(q\le B\), this menu has size one and the sieve density is \((q-1)/q^2\). Apply the Selberg argument in the [original prime-support note](polynomial-exponents-sparse-prime-support.md) and its [unconditional log-log extension](polynomial-exponent-ordinary-square-density.md). Already the Euler factors from \(q\le\min(B,R_0^\theta)\), with sieve cutoff \(R_0=(\log P)^{c_2}\) unconditionally or \(P^{c_2}\) under Dedekind ERH, give normalization \(\gg\log\min(B,R_0^\theta)\). The error estimates are uniform for every menu since the fields and conjugacy-class bounds are unchanged. Thus for \(P=X(\log X)^{O(1)}\) the number of supporting primes up to \(P\) is \(O(P/(\log P\log\log X))\) in the unconditional case, or \(O(P/(\log P\log X))\) in the stated ERH regime. This controls the wild-only additive terms. The accompanying integer-sample harmonic error is \(O(X\log\log X/\log X)\).

For \(\Omega(j)=k\) the sample has size asymptotic to \(X(\log\log X)^{k-1}/((k-1)!\log X)\). For \(p\le X^\delta\), \(\delta<1/(3k)\), apply the same reduced-class and largest-prime Brun–Titchmarsh argument as in the fixed polynomial note. The possible contents supported on the factors of \(pD'\), where \(D'\mid R\) is the coarse modulus, number \(O_k((1+\omega(pD'))^k)\ll_{k,\epsilon}R^\epsilon\). Thus the extra loss is a power of \(R\), not \(p\), and the footprint bounds the sample-relative tail by \(O(B^{-\beta})\) after decreasing \(\beta\). In \(X^\delta<p\le P_*\) the integer-sample estimate is \(o(X/\log X)\): if \(B=X^\gamma\) use \(XB^{-\beta}\), and if \(B=(\log X)^a\) use \(R\ge d/M_B\), \(\log M_B=O(B)=o(\log X)\), and the fixed-base rank-two mass estimate on \(d\) to obtain a power saving. The additive errors are unchanged.

Above \(P_*\), for \(k\ge2\) the supporting-prime bound and the wild-only harmonic estimate give negligible error relative to the sample size at the displayed cutoffs. For prime \(j\) use Brun–Titchmarsh on the at most \(D\) reduced wild classes modulo \(p\) between \(P_*\) and \(X/2\). Grouping by \(u=\log(X/p)\) gives total \(O(X\log_3 X/(\log X\log_2 X))\) unconditionally (smaller under ERH). The nonunit case \(j=p\) costs at most the supporting-prime count, as do all additive terms above \(X/2\). These estimates give both density-one statements and the stated unconditional rates.

## A cutoff genuinely above the linear exponent

With \(f(j)=j\) and integer \(j\asymp X\), one may take \(B=(\log\log X)^a\), \(0<a<1\). The support sieve then saves \(\log B\) rather than \(\log\log X\), giving the density-one cutoff \(Y=o(X\log X\log B)\). For example \(Y=X\log X(\log B)^{1-\rho}\) satisfies
\[
 Y/(M_BX)=(\log X)^{1-o(1)}.
\]
Thus the cutoff is genuinely superlinear in the actual exponent in this slow-stride regime, though it does not exceed the \(n\log n\) scale. No claim is made about isolated ordinary squares beyond these cutoffs.

## Averaging over all offsets of the stride

There is also an exact averaged law for \(n=A+M_B f(j)\), \(0\le A<M_B\), at the same cutoffs in the parameter \(j\). Averaging over \(A\), the ordinary-square-free proportion converges to the **integer-exponent** truncated density \(\rho>0.88127\) from [the fixed-shift cutoff](plus-three-ordinary-square-cutoff.md). Among the offsets that clear the small ordinary primes, all but \(o(M_B)\) leave a density-one proportion of parameters clear up to the cutoff.

The small screen \(p\le B\) depends only on \(A\), since all its periods divide \(M_B\); its exact surviving proportion is \(\rho_B\to\rho\). For \(p>B\) with tame exponent class \(\ell_p\bmod d\), put \(g=\gcd(d,M_B)\), \(R=d/g\). Compatibility requires \(A\equiv\ell_p\bmod g\), which holds for exactly a \(1/g\) fraction of offsets. For those offsets, the ordinary root count modulo \(pR\) contributes length-proportional mass \(O(1/(pR^\beta))\) per offset, for any \(0<\beta<1/D\). Averaging gives \(O(1/(p gR^\beta))\le O(1/(pd^\beta))\). The original rank-two dyadic bound for \(d\) makes its sum over \(p>B\) a power-saving tail. This argument also handles \(R=1\) and need not require \(-3\in\langle2^{M_B}\rangle\) for the individual offset. The tame menus \((A+M_B f)(\mathbb F_q)\) are still singleton for \(q\le B\), uniformly in \(A\), so the support and endpoint errors are unchanged. For prime and fixed almost-prime samples the small-prime Brun–Titchmarsh bound has the same \(1/g\) average after the coarse-period estimate; the middle and large ranges are treated as above. Thus the averaged further loss beyond the small screen is \(o(1)\), and Markov gives the assertion for all but \(o(M_B)\) of the small-screen surviving offsets. This is a cutoff in the parameter \(j\), not a claim of a wider scale for unrestricted integer exponents.
