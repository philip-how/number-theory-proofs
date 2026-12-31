# Capped family-average spectral burden

This is a quantitative family-average consequence of the refined arithmetic cutoff and asymmetric signed spectral theorem. Instead of labeling an entire field exceptional as soon as one off-critical zero exists, it assigns that field its actual normalized spectral capacity, capped by the arithmetic progression bound. The resulting convergence criterion permits infinitely many exceptional fields, even with divergent unweighted reciprocal sum, if their zeros are collectively too weak to account for the ordinary-compatible prime bank.

Use the refined cutoff
\[
\alpha_1=.49881,\quad\theta=.501,\quad\beta_1=.501189,
\]
and the fixed asymmetric cumulant
\[
K(z)=.1z^2+\sum_{i=1}^4\lambda_i(e^{u_i z}-1-u_i z),
\quad u=(1.65,2.97,4.26,5.5),\quad
\lambda=(.193,.1413,.06706,.02189).
\]
For each odd prime \(\ell\), let \(L_\ell\) be the entire nonabelian Artin factor already identified. Let \(\mathcal R_\ell\) be its nontrivial zeros \(\rho=\beta+i\gamma\), counted with multiplicity, with \(\beta>\beta_1\) and \(0<|\gamma|\le.46\). Define the nonnegative field score
\[
W_\ell=\sqrt{\log\ell}\sum_{\rho\in\mathcal R_\ell}
 e^{(\beta-\theta)^2-\gamma^2}
 \ell^{(\beta-1)/\alpha_1+\Re K(\beta-\theta+i\gamma)},
\qquad
V_\ell=\min(1,W_\ell).
\]
All sums over zeros here are finite by the fixed-height zero count. In particular \(V_\ell=0\) for a field lacking such a zero.

**Theorem.** If a positive eventually-good shift exists, then
\[
\boxed{\displaystyle\sum_{\ell\text{ odd prime}}\frac{V_\ell}{\ell}=\infty.}
\]
Conversely convergence of this sum gives more than \(0.001X/\log X\) actual distinct ordinary recurrent square-divisor primes in \((X,11X)\) for every fixed odd \(c>1\) and every sufficiently large \(X\). This extends the previous exceptional-index reciprocal criterion, which only used \(1_{W_\ell>0}\).

There is an absolute constant \(\eta>0\), depending only on the fixed smoothing and arithmetic bank constants, such that every hypothetical eventually-good shift forces
\[
\sum_{Z<\ell<(11X)^{\alpha_1}} \frac{V_\ell}{\ell}>\eta
\]
for all sufficiently large \(X\) and sufficiently large fixed \(Z\). Moreover the sum can retain only zeros \(|\gamma|>.3/\log X\) in the definition of \(W_\ell\) for each \(X\). No extra zero-free theorem is used in these assertions.

## 1. Proof of the capped estimate

The refined arithmetic proof supplies \(>0.0015X/\log X\) ordinary-compatible primes in \((X,11X)\) with all residual-index prime factors below \(p^{\alpha_1}\), compatible at every local index test up to fixed large \(Z\). The signed asymmetric explicit formula bounds the log-weighted normalized complete-split prime count for each \(\ell\le(11X)^{\alpha_1}\). All real zeros and the indicated low-height pairs can be dropped. All other low-real-part, high-height, moderate, cyclotomic and contour terms are bounded in absolute value by nonnegative quantities \(R_\ell(X)\) whose sum over \(Z<\ell<(11X)^{\alpha_1}\) is \(Xb(Z)+o(X)\), where \(b(Z)\to0\). This follows from the exact preceding estimates; in particular no assumption on the moderate zero populations is needed.

For a severe zero \(\rho\in\mathcal R_\ell\), since \(\ell\le(11X)^{\alpha_1}\) and \(\beta\le1\),
\[
X^{\beta-1}\le 11^{1-\beta}\ell^{(\beta-1)/\alpha_1}
\le11\ell^{(\beta-1)/\alpha_1}.
\]
With \(\widehat\phi_\ell(\rho)=C\sqrt{\log\ell}\,e^{(\rho-\theta)^2}\ell^{K(\rho-\theta)}\), the remaining zero contribution after division by the normalized field degree is at most
\[
11C X W_\ell/\ell .
\]
Indeed the factorization multiplicity \(\ell-1\) becomes exactly \(1/\ell\) after division by \([K_\ell:\mathbb Q]=\ell(\ell-1)\). If one retains only zeros of height above .3/log X in \(W_\ell\), the same upper bound holds by the nonpositive pair sign estimate.

Thus if \(A_\ell(X)\) counts rational primes in \((X,11X)\) splitting completely in \(K_\ell\), then
\[
A_\ell(X)\le \frac{11C X W_\ell}{\ell\log X}+\frac{R_\ell(X)}{\log X}.
\]
Independently \(A_\ell(X)\le50X/(\ell\log X)\) by BT, since complete splitting implies \(p\equiv1\bmod\ell\). The elementary inequality \(\min(a,b+r)\le \min(a,b)+r\) for \(a,b,r\ge0\) therefore gives
\[
A_\ell(X)\le
\frac{X}{\ell\log X}\min(50,11C W_\ell)+\frac{R_\ell(X)}{\log X}
\le
\frac{M XV_\ell}{\ell\log X}+\frac{R_\ell(X)}{\log X},
\]
where \(M=\max(50,11C)\) is a finite fixed constant.

Choose \(Z\) so that the summed \(R_\ell(X)/\log X\) is \(<0.0002X/\log X\) for every large \(X\). If the weighted reciprocal sum converges, its tail can also be made to cost \(<0.0002X/\log X\), leaving \(>0.0011X/\log X\) actual ordinary active primes after deleting the complete-split union. Ordinary lifting gives recurrent square divisibility. Contrapositively, under eventual goodness, the complete-split union must cover the entire compatible bank, so
\[
M\sum_{Z<\ell<(11X)^{\alpha_1}}\frac{V_\ell}{\ell}>.0013.
\]
For instance \(\eta=.001/M\) suffices for the stated local consequence. This proof also proves the version with X-dependent height restriction.

The cap matters: large clusters of zeros in a harmonically sparse collection of fields cannot compensate for the absence of zeros elsewhere, because each index can cover only the BT number of rational primes. The weight matters in the other direction: a harmonically divergent set of weak off-critical zeros need not carry enough split-prime capacity.

## 2. Examples of the concrete zero-count obstruction

For \(\beta\ge\theta\), \(K(\beta-\theta)\) is increasing. If all severe zeros of a field have \(\beta\le b\), where \(b\in(\beta_1,1)\), then
\[
W_\ell\ll \sqrt{\log\ell}\,N_\ell(b)\ell^{-d_b},\qquad
d_b=(1-b)/\alpha_1-K(b-\theta),
\]
where \(N_\ell(b)=\#\mathcal R_\ell\), using \(\Re K(x+i\gamma)\le K(x)\). For example conservative values are
\[
d_{.60}>.780,\quad d_{.70}>.503,\quad d_{.75}>.336,\quad d_{.80}>.144.
\]
These follow by the same elementary exponential Taylor bound under the exact smoothing parameters. Thus if fields with a zero above \(b\) have convergent reciprocal sum, and every other field satisfies \(N_\ell(b)\ll\ell^{d_b-\delta}\) for some uniform \(\delta>0\), the capped sum converges; by the theorem no eventually-good shift exists. More generally the same conclusion follows directly from weighted summability
\[
\sum_{\ell:\ \forall\rho\in\mathcal R_\ell,\ \beta\le b}
 \frac{\sqrt{\log\ell}\,N_\ell(b)}{\ell^{1+d_b}}<\infty
\]
together with reciprocal convergence of the upper-zero fields. This is a quantitative varying-degree zero-density condition, not an assertion that an existing theorem proves it.

## 3. Separate additional named 31/32 input: positive average burden

As in the preceding positive-density theorem, if one additionally uses the stated uniform zero-free region \(\Re s>31/32\) for all Dedekind zeta functions from Cureton–Thorner, *A quasi-Riemann hypothesis for Dedekind zeta functions*, Hexagon **2610.00200v2**, submitted Oct 14, 2026 (not independently audited here), then the small-index union \(Z<\ell\le X^{.0312}\) has arbitrarily small cost by the fixed smooth normalized Dedekind explicit formula. Combining with §1 and choosing the two controlled error costs each below .0002 leaves
\[
M\sum_{X^{.0312}<\ell<(11X)^{\alpha_1}}\frac{V_\ell^{*}}{\ell}>.0011,
\]
where \(V_\ell^*\) is the cap of the score restricted to \(.0093/\log\ell<|\gamma|\le.46,\ \beta>\beta_1\). This field-intrinsic restriction follows from the signed phase bound and \(\ell>X^{.0312}\).

The disjoint bands with \(X_j=\exp(16^j)\) imply
\[
\liminf_{Y\to\infty}\frac{1}{\log\log Y}
\sum_{\ell\le Y}\frac{V_\ell^*}{\ell}
\ge \frac{.001}{M\log16}=:\eta_0>0 .
\]
In particular, since \(V_\ell^*\le a+1_{\{V_\ell^*>a\}}\) for \(0<a<1\), taking \(a=\eta_0/2\) gives positive lower logarithmic prime density at least \(\eta_0/2\) of fields with a field-intrinsic spectral burden \(W_\ell^*>\eta_0/2\).

For any \(b\in(\beta_1,.80]\), these positive-density fields belong to the union of those with some nonreal severe zero above \(b\) or those carrying \(N_\ell(b)\gg\ell^{d_b}/\sqrt{\log\ell}\) zeros below or at \(b\). One must not claim that either branch alone has positive lower density merely from a positive lower density of their union. The exact union and average statements are what follows.

The 31/32 section is explicitly a consequence of the named extra preprint, not an unconditional independent proof of its input. The preceding capped convergence and local burden estimates use only the original cited arithmetic input. None solves the distinct fixed-shift squarefree-infinitude problem.
