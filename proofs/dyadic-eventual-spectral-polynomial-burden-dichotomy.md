# Polynomial spectral capacity and the near-one-zero alternative

The preceding capped field-average criterion can be strengthened substantially when the relevant zeros stay below any fixed real-part bound \(b<1\). A field with spectral score merely bounded, or growing too slowly as a power of its prime index, cannot supply enough split-prime coverage: by the time \(X\) is a little larger than the field's natural entry scale, the factor \(X^{\beta-1}\) suppresses its contribution. The thin very-top index band has too little reciprocal prime mass to cover the compatible ordinary primes. This yields a new quantitative dichotomy using only the original arithmetic input; a separate named uniform zero-free theorem then gives positive logarithmic density of fields with polynomially large spectral capacity.

Use the refined arithmetic parameters \(\alpha_1=.49881,\theta=.501,\beta_1=.501189\), the asymmetric centered-Poisson cumulant \(K\), and the nonabelian factors \(L_\ell\) as in the preceding proofs. Fix any \(b\in(\beta_1,1)\), put
\[
\varepsilon=.000005,\qquad
\rho_b=\frac{\varepsilon(1-b)}{2\alpha_1^2}>0,
\]
and define
\[
A_b=\{\ell\text{ odd prime}:\exists L_\ell(\beta+i\gamma)=0,\
b<\beta<1,\quad 0<|\gamma|\le.46\}.
\]
For the zeros with \(\beta_1<\beta\le b,\ 0<|\gamma|\le.46\), count multiplicity and set
\[
W_\ell^{(b)}
=\sqrt{\log\ell}\sum_{\beta_1<\beta\le b,\ 0<|\gamma|\le.46}
e^{(\beta-\theta)^2-\gamma^2}
\ell^{(\beta-1)/\alpha_1+\Re K(\beta-\theta+i\gamma)} .
\]

**Theorem.** If any positive integer \(c\) is eventually good, then for each \(b\in(\beta_1,1)\) at least one of these sums diverges:
\[
\sum_{\ell\in A_b}\frac1\ell,\qquad
\sum_{\ell:\ W_\ell^{(b)}>\ell^{\rho_b}}\frac1\ell.
\]
If the first sum converges, the second divergence is forced locally: for every sufficiently large \(X\), every sufficiently large fixed \(Z\), lower-band prime indices \(Z<\ell<X^{\alpha_1-\varepsilon}\) with \(W_\ell^{(b)}>\ell^{\rho_b}\) have reciprocal sum greater than \(10^{-5}\). This statement remains true if the zero score retains only heights \(|\gamma|>.3/\log X\) (then the score is X-dependent).

This is not an implication that the latter fields are unconditionally sparse. It is a stronger varying-degree spectral criterion: even a collection of nontrivial off-critical zero fields of divergent reciprocal mass, or a bounded positive field score on many of them, may be insufficient.

## Proof

The refined arithmetic argument provides more than \(0.0015X/\log X\) ordinary-compatible primes in \((X,11X)\), with all residual-index prime factors below \(p^{\alpha_1}\) and all tests at indices through a fixed large \(Z\) satisfied. Retain the sign-sensitive complete-split prime estimate from the asymmetric explicit formula. The low-real-part, moderate, high-height, real-zero, low conjugate-phase and contour/cyclotomic controls allow all nonsevere contributions to the split union to cost \(Xb_0(Z)/\log X+o(X/\log X)\), \(b_0(Z)\to0\).

The endpoint index band
\[
X^{\alpha_1-\varepsilon}\le\ell<(11X)^{\alpha_1}
\]
has reciprocal prime mass
\[
\log\left(\frac{\alpha_1}{\alpha_1-\varepsilon}\right)+o(1)
<.0000101+o(1)
\]
by Mertens and \(\log(1+t)<t\). Individual split-prime count is at most \(50X/(\ell\log X)\) by Brun--Titchmarsh. Thus the entire endpoint union costs \(<.0006X/\log X\) for large \(X\), without any analytic assumptions about those fields.

Suppose \(\sum_{\ell\in A_b}1/\ell<\infty\). Discard these fields for \(\ell>Z\) by BT with union cost \(<.0001X/\log X\), choosing \(Z\) large enough. All remaining severe zeros have real part at most \(b\), and only the truncated inventory in \(W_\ell^{(b)}\) can be uncontrolled. In the lower band \(\ell<X^{\alpha_1-\varepsilon}\), the exact scale relation yields
\[
X^{\beta-1}
=\ell^{(\beta-1)/\alpha_1}
 (X/\ell^{1/\alpha_1})^{\beta-1}
\le\ell^{(\beta-1)/\alpha_1}
 (\ell/X^{\alpha_1})^{(1-b)/\alpha_1}.
\]
After division by normalized field degree and by \(X\), the absolute remaining severe contribution from field \(\ell\) is therefore at most
\[
\frac{C}{\ell}W_\ell^{(b)}
 (\ell/X^{\alpha_1})^{(1-b)/\alpha_1}.
\]
The same holds for the score restricted to \(|\gamma|>.3/\log X\), because all omitted conjugate pairs give nonpositive contributions.

For fields with \(W_\ell^{(b)}\le\ell^{\rho_b}\) in the lower band, this is bounded by
\[
\frac{C}{\ell}X^{\alpha_1\rho_b-\varepsilon(1-b)/\alpha_1}
=\frac{C}{\ell}X^{-\varepsilon(1-b)/(2\alpha_1)}.
\]
Sum over all lower-band primes using Mertens to obtain \(o(1)\). Hence these low-score fields collectively cost \(o(X/\log X)\) in split-prime count, aside from the already controlled terms. Choose \(Z\) to make those controlled terms \(<.0001X/\log X\), and take \(X\) so large that the low-score \(o(X/\log X)\) term is \(<.0001X/\log X\).

Under eventual goodness every ordinary-compatible prime must fail some medium index test. After the endpoint, severe-above-\(b\), controlled, and low-score deletions, more than
\[
(.0015-.0006-.0001-.0001-.0001)X/\log X
=.0006X/\log X
\]
of them must split in lower-band fields with \(W_\ell^{(b)}>\ell^{\rho_b}\). Individual BT coefficient 50 gives reciprocal sum \(>.0006/50>10^{-5}\) of such fields. The same reasoning works with the height-restricted X-dependent score. Arbitrarily large fixed \(Z\) give the divergence assertion.

## Separate named additional input: positive logarithmic density of polynomial-burden fields

Assume the specifically stated theorem of Cureton–Thorner, *A quasi-Riemann hypothesis for Dedekind zeta functions*, Hexagon **2610.00200v2**, Theorem 1.1, https://hexagonmath.org/pdf/2610.00200v2, that every Dedekind zeta is zero-free in \(\Re s>31/32\) apart from its pole. The preprint reports a Lean formalization; its proof/formalization have not been independently audited in this Dot run. This section uses that named additional input, not an independently established zero-free region.

Set \(b=31/32\); the set \(A_b\) is empty by the Dedekind factorization. Here
\[
\rho_b=\frac{.000005}{64(.49881)^2}>3\cdot10^{-7}.
\]
The fixed-smoothing argument in the previous density note removes all fields \(\ell\le X^{.0312}\) at tail union cost \(<.0001X/\log X\), for sufficiently large \(Z\). Explicitly the degree-normalized Dedekind zero count sums errors \(O(X^{31/32+\nu}\log X)=o(X)\), \(\nu=.0312\), plus the convergent pole tail \(\sum_{\ell>Z}1/[\!K_\ell:\mathbb Q]\). This is a fixed test, not the growing-index smoothing, for the small indices.

The same arithmetic and spectral subtraction now leaves \(>0.0006X/\log X\) ordinary-compatible survivors to be covered by strong fields in
\[
X^{.0312}<\ell<X^{.498805}.
\]
Use the score only for zeros with \(|\gamma|>.3/\log X\). Such zeros obey \(|\gamma|>.0093/\log\ell\) in this band. Define the field-intrinsic \(W_\ell^*\) by summing the same expression over
\(\beta_1<\beta\le31/32,\ .0093/\log\ell<|\gamma|\le.46\).
Each retained field has \(W_\ell^*\ge W_\ell^{(b)}(X)>\ell^{\rho_b}>\ell^{3\cdot10^{-7}}\). Their reciprocal mass in each power band is \(>10^{-5}\) by BT. Disjoint bands \(X_j=\exp(16^j)\), valid since \(16\cdot.0312=.4992>.498805\), therefore prove the necessary bound
\[
\liminf_{Y\to\infty}
\frac{\sum_{\ell\le Y,\ W_\ell^*>\ell^{3\cdot10^{-7}}}1/\ell}
{\log\log Y}
\ge \frac{10^{-5}}{\log16}>0 .
\]

This is a positive lower logarithmic prime density of fields with a polynomially strong intrinsic spectral score, not merely fields having an isolated off-critical zero. The exponent and density are deliberately conservative; they demonstrate the mechanism with strict margins. No claim of unconditional rarity of these polynomial-burden fields follows, and the 31/32 section depends explicitly on the named additional recent theorem. The fixed-shift squarefree-infinitude question is not addressed by this result.
