# Signed explicit formula: nonreal and mesoscopic-height exceptional zeros

This is a global refinement of the asymmetric height-.46 and moderate narrow-wedge results. It uses the sign of the explicit formula rather than only absolute-value estimates. It rules out the possibility that a hypothetical eventual-good shift is explained by real zeros alone, and forces the large moderate population into a two-sided mesoscopic-height band. No new arithmetic or zero-density input is used.

Write \(K_\ell,F_\ell,L_\ell\), \(\theta=.501,\alpha=.4989\), and the positive asymmetric smoothing \(\phi_\ell\) as in the [height-.46 proof](dyadic-eventual-spectral-asymmetric-poisson-height.md), including
\[
\widehat\phi_\ell(s)=C\sqrt{\log\ell}\,e^{(s-\theta)^2}\ell^{K(s-\theta)}
\]
where the cumulant is
\[
K(z)=.1z^2+\sum_i\lambda_i(e^{u_i z}-1-u_i z),\quad
u=(1.65,2.97,4.26,5.5),\quad
\lambda=(.193,.1413,.06706,.02189).
\]

**Theorem.** Suppose some positive integer \(c\) has \(2^n+c\) squarefree for all sufficiently large \(n\). Then

1. The odd prime indices \(\ell\) such that \(L_\ell\) has a **nonreal** nontrivial zero \(\beta>.501,\ 0<|\gamma|\le.46\) have divergent reciprocal sum.
2. Either the odd prime indices carrying a **nonreal** zero \(\beta>.5011,\ 0<|\gamma|\le.46\) have divergent reciprocal sum, or a set of odd prime indices of lower logarithmic prime density at least \(10^{-5}/\log2\) carry at least \(\ell^{.9998}\) nontrivial zeros, counted with multiplicity, in
\[
.501<\beta\le.5011,\qquad
\frac{.74}{\log\ell}<|\gamma|<\frac85(\beta-.501)\le.00016.
\]
3. More locally, for every sufficiently large \(X\), medium indices \(Z<\ell<(11X)^\alpha\) carrying some zero \(\beta>.501,\ .3/\log X<|\gamma|\le.46\) have reciprocal mass greater than \(10^{-5}\), for sufficiently large fixed \(Z\) (depending on the fixed shift).

The arguments apply to the same ordinary-compatible local prime set from Ogarko's determinant profile and the finite-Kummer proof. No real zeros, regardless of multiplicity, suffice to cause the spectral obstruction.

## 1. The sign of the nonabelian zero contribution

Subtract the explicit formula for \(F_\ell\) from that for \(K_\ell\), canceling their poles, and divide by \(\ell(\ell-1)\). By the factorization \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\), the nonabelian contribution to the upper estimate of the smoothed complete-split prime count is exactly
\[
-\frac1\ell\sum_{\rho}\widehat\phi_\ell(\rho)X^\rho ,
\]
where \(\rho\) ranges over nontrivial zeros of \(L_\ell\) with multiplicity. Convergence is absolute by the fixed Gaussian Mellin factor and the standard zero count, as in the height-.46 proof. Its terms have real coefficients in the sense that conjugate zeros have conjugate weights. A real zero \(\rho=\beta\) contributes a strictly negative quantity, since \(C>0,X>0\) and \(\widehat\phi_\ell(\beta)>0\). Thus all real zeros can be dropped from an upper bound without any cost. The previous low-zero, high-zero, and contour estimates are unchanged. In particular the exceptional set in the height-.46 theorem can be restricted to nonreal zeros, proving claim 1 by the same reciprocal-tail contradiction.

## 2. Nonpositive conjugate pairs at mesoscopically small height

Put \(x=\beta-\theta\), \(h=\log\ell\), \(U=\log X\). A conjugate pair, counted by multiplicity, contributes
\[
-\frac{2}{\ell}\left|\widehat\phi_\ell(\beta+i\gamma)X^{\beta+i\gamma}\right|
\cos\left(\gamma U+2x\gamma+h\Im K(x+i\gamma)\right).
\]
We may therefore omit that pair from the upper estimate whenever the absolute phase is less than \(\pi/2\).

For \(\beta\ge\theta\), \(0\le x\le.499\), direct use of \(|\sin t|\le|t|\) gives
\[
|\Im K(x+i\gamma)|
\le |\gamma|
\left(.2x+\sum_i\lambda_i u_i(e^{u_i x}+1)\right)
<8.1|\gamma|.
\]
The last conservative inequality follows by substituting \(x=.499\), where the expression is less than 8.084 (the same elementary exponential Taylor bounds used in the height-.46 proof suffice). Since \(h\le\alpha\log(11X)\), the phase for \(|\gamma|\le .3/U\) has absolute value at most
\[
\frac{.3}{U}\big(U+1+8.1\alpha\log(11X)\big)<1.52<\pi/2
\]
for all sufficiently large \(X\). Indeed \(.3(1+8.1\alpha)=1.512327\). Such conjugate pairs are nonpositive. The only fields remaining uncontrolled by the previous summable high-zero and \(o(X)\) low-zero estimates must carry some nonreal zero \(\beta>.501,\ .3/U<|\gamma|\le.46\). The sum of all controlled fields' split-prime upper bounds is \(Xb(Z)+o(X)\), \(b(Z)\to0\), so the arithmetic bank of more than .003 X/log X ordinary-compatible primes forces more than .002 X/log X of them to split in one of those uncontrolled fields for large \(Z\). The elementary BT bound for each \(\ell\le(11X)^\alpha\) in \((X,11X)\) is at most \(50X/(\ell\log X)\) for all large \(X\). Consequently the uncontrolled indices have reciprocal sum \(>10^{-5}\). This proves claim 3 (indeed the calculation gives \(>4\cdot10^{-5}\)).

## 3. Stronger sign exclusion in the narrow moderate wedge

In the moderate wedge, \(0<x\le.0001,\ |\gamma|<(8/5)x\le.00016\), the previous proof established \(K''(x)<4\) and \(K'(0)=0\), hence \(0\le K'(x)<.0004\). Use
\[
\Im K(x+i\gamma)=\gamma K'(x)+
\sum_i\lambda_i e^{u_i x}\big(\sin(u_i\gamma)-u_i\gamma\big).
\]
The elementary Taylor remainder \(|\sin t-t|\le|t|^3/6\), together with
\(\sum_i\lambda_i e^{u_i x}u_i^3 \le 5.5\cdot1.001\cdot3.650986226<20.2\), gives
\[
|\Im K(x+i\gamma)|\le|\gamma|\left(.0004+\frac{20.2}{6}(.00016)^2\right)
<.000401|\gamma|.
\]
For \(|\gamma|\le1.5/U\), the conjugate phase has absolute value at most
\[
\frac{1.5}{U}\big(U+.0002+.000401\alpha\log(11X)\big)
<1.501<\pi/2
\]
for large \(X\). Such pairs contribute nonpositively and may be dropped. All moderate zeros outside the wedge are already controlled by the summable beta-adaptive estimate of the narrow-wedge proof; all real zeros are nonpositive.

Suppose the reciprocal sum of severe **nonreal** exceptional indices converges. Discard those fields by BT, choosing fixed \(Z\) large. For every remaining field let \(U_\ell(X)\) count the moderate wedge zeros with \(|\gamma|>1.5/\log X\). These are the only moderate zeros still uncontrolled; each has normalized modulus at most \(O(X^{.5011+\alpha\,2\cdot10^{-8}}\sqrt{\log X}/\ell)\). The previous light-heavy argument uses only this per-zero bound and \(U_\ell(X)\ll\ell\log\ell\), so it applies without change to the X-dependent counts. Light fields \(U_\ell(X)<X^{.49885}\) collectively cost \(o(X)\); the good-shift hypothesis forces reciprocal mass \(>10^{-5}\) of heavy fields \(U_\ell(X)\ge X^{.49885}\) in every sufficiently large band
\[
X^{.49884}<\ell<(11X)^\alpha .
\]
For these fields, \(.74/\log\ell<(.74/.49884)/\log X<1.5/\log X\). Thus every one of their counted zeros has \(|\gamma|>.74/\log\ell\), which is a field-intrinsic condition. Also \(U_\ell(X)\ge X^{.49885}>\ell^{.9998}\). Disjoint bands \(X_j=\exp(2^j)\) give the claimed positive lower logarithmic prime density of fields. This proves claim 2.

The result distinguishes truly nonreal and mesoscopic zeros from real exceptional zeros. It does not assert that such zeros are impossible; their allowed heights remain much larger than the usual conductor-dependent exceptional region as \(\ell\to\infty\). Nor does it resolve the distinct fixed-shift squarefree-infinitude question.
