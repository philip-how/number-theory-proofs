# Endpoint-index band removal eliminates the moderate-zero alternative

This sharpens the [asymmetric height-.46 spectral theorem](dyadic-eventual-spectral-asymmetric-poisson-height.md) and the [signed nonreal-zero refinement](dyadic-eventual-spectral-nonreal-mesoscopic-zero-necessity.md) by using the *actual index range* in the explicit formula. A large population of moderate zeros does not by itself suffice to provide the local harmonic mass required by a hypothetical eventually-good shift. With the same arithmetic and smoothing input, one can remove the entire moderate-zero contribution, including arbitrarily large allowed multiplicities, by a thin endpoint-index band argument.

Write \(\alpha=.4989,\theta=.501\), and \(L_\ell\) for the entire nonabelian Artin factor of \(\mathbb Q(\zeta_\ell,2^{1/\ell})\), as in the preceding results. Set
\[
\beta_0=.501114,\qquad \varepsilon=.000015,\qquad
E_0=\{\ell\text{ odd prime}:\exists L_\ell(\beta+i\gamma)=0,\ 
\beta>\beta_0,\ 0<|\gamma|\le .46\}.
\]

**Theorem.** If a positive integer \(c\) has \(2^n+c\) squarefree for all sufficiently large \(n\), then
\[
\boxed{\displaystyle \sum_{\ell\in E_0}\frac1\ell=\infty.}
\]
In fact for every sufficiently large \(X\) and sufficiently large fixed cutoff \(Z\), the medium prime indices
\[
 Z<\ell<X^{\alpha-\varepsilon},\qquad
 \exists\,L_\ell(\beta+i\gamma)=0:\quad
 \beta>\beta_0,\quad .3/\log X<|\gamma|\le.46
\]
have reciprocal sum exceeding \(2\cdot10^{-5}\).

Conversely convergence of \(\sum_{\ell\in E_0}1/\ell\) implies more than \(0.001X/\log X\) actual distinct ordinary recurrent square-divisor primes in \((X,11X)\) for each fixed odd \(c>1\) and every sufficiently large \(X\). The elementary even and unit cases are then also excluded. No moderate-population alternative is needed at this real threshold.

## 1. Arithmetic and spectral input

Retain the ordinary-compatible bank from the finite Kummer/Ogarko determinant profile (Ogarko arXiv:2612.36233v2, Prop. 7.1): more than \(0.003X/\log X\) ordinary primes in \((X,11X)\) for every large \(X\), compatible at all index tests through a fixed large cutoff \(Z\), and having all residual-index prime factors below \(p^\alpha\). A prime becomes genuinely active once it does not split completely in any \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(Z<\ell<(11X)^\alpha\).

The asymmetric centered-Poisson smoothing and signed explicit formula give a uniform normalized upper bound on the complete-split log-weighted prime count. In this upper bound:

* real zeros contribute negatively and may be dropped;
* all zeros \(\beta\le\theta\) sum over \(\ell\le(11X)^\alpha\) to \(o(X)\);
* all remaining zeros of height \(|\gamma|\ge.46\), plus the positive cyclotomic tail and contour errors, have total upper cost \(Xb(Z)+o(X)\), \(b(Z)\to0\);
* by the exact cosine-phase argument, pairs with \(|\gamma|\le.3/\log X\) contribute nonpositively, uniformly over \(\ell\le(11X)^\alpha\).

These bounds are unchanged by discarding additional fields. Only the moderate zeros with \(\theta<\beta\le\beta_0\) and severe zeros with \(\beta>\beta_0\) and \(.3/\log X<|\gamma|\le.46\) can remain uncontrolled.

For the smoothing cumulant
\[
K(z)=.1z^2+\sum_i\lambda_i(e^{u_i z}-1-u_i z)
\]
with \(u=(1.65,2.97,4.26,5.5)\), \(\lambda=(.193,.1413,.06706,.02189)\), we have \(K''(x)<4\) on \([0,.000114]\). Indeed \(K''(x)=.2+\sum\lambda_i u_i^2e^{u_i x}\) and \(\sum\lambda_i u_i^2=3.650986226,\ e^{5.5\cdot.000114}<1.001\). Therefore for moderate zeros \(x=\beta-\theta\in(0,.000114]\),
\[
\Re K(x+i\gamma)\le K(x)\le2x^2<3\cdot10^{-8}.
\]
Their individual normalized Mellin contribution has magnitude bounded by
\[
O(X^{\beta_0}\sqrt{\log\ell}\,\ell^{3\cdot10^{-8}}/\ell).
\]
The standard fixed-height Dedekind zero count, together with the exact \(\ell-1\) multiplicity of \(L_\ell\) in \(\zeta_{K_\ell}\), gives \(O(\ell\log\ell)\) nonabelian zeros in that height range. So the entire moderate population of a field costs at most
\[
O(X^{\beta_0}(1+\log\ell)^{3/2}\ell^{3\cdot10^{-8}}). \tag{1}
\]
No zero-density hypothesis is used in (1).

## 2. Remove the endpoint-index band by Brun--Titchmarsh

For all sufficiently large \(X\), and every prime \(\ell\le(11X)^\alpha\) with \(\ell>Z\) (large fixed \(Z\)), the Brun--Titchmarsh inequality gives
\[
\#\{p\in(X,11X):p\equiv1\bmod\ell\}
\le 50X/(\ell\log X).
\]
Indeed the BT interval bound \(20X/((\ell-1)\log(10X/\ell))\) has asymptotic coefficient \(20/(1-\alpha)\), below 40, if the cutoff is large, hence the conservative 50 uniformly suffices.

The top endpoint band \(X^{\alpha-\varepsilon}\le\ell<(11X)^\alpha\) has reciprocal prime mass, by Mertens,
\[
\log\!\frac{\alpha}{\alpha-\varepsilon}+o(1)
=\log\!\left(1+\frac{.000015}{.498885}\right)+o(1)
<.0000301+o(1).
\]
Here the strict bound follows from \(\log(1+v)<v\). Thus the union of all completely split primes in fields from the endpoint band costs fewer than \(0.0016 X/\log X\) for sufficiently large \(X\). This argument requires no information about any zeros in those fields.

## 3. All moderate zeros in remaining fields sum to o(X)

For \(\ell<X^{\alpha-\varepsilon}\), sum (1), even over all integer indices, to obtain
\[
O\left(X^{\beta_0+\alpha-\varepsilon+\alpha\,3\cdot10^{-8}}
(\log X)^{3/2}\right)=o(X).
\]
Indeed the exponent is
\[
.501114+.4989-.000015+.4989(3\cdot10^{-8})
=.999999014967<1.
\]
Thus no assumption on the number, multiplicities, or horizontal distribution of moderate zeros is needed. This is the conceptual difference from the earlier population dichotomy: if \(\beta\) is only slightly above \(1-\alpha\), a degree-sized moderate population can have large total spectral contribution only at the very top of the index range, and that range already has too little harmonic mass to cover the ordinary bank.

Combining this with §1, the union of split primes in lower-band fields having no severe nonreal zero of height between \(.3/\log X\) and .46 is at most \(Xb(Z)/\log X+o(X/\log X)\). Choose fixed \(Z\) sufficiently large to make it \(<0.0002 X/\log X\). The endpoint band costs \(<0.0016 X/\log X\) by §2. Under eventual goodness, the remaining \(>0.0012 X/\log X\) of ordinary-compatible primes must split in one of the severe nonreal lower-band fields. Another BT bound with coefficient 50 forces those indices' reciprocal sum \(>2\cdot10^{-5}\). Since every such field belongs to \(E_0\), and \(Z\) can be chosen arbitrarily large, the sum over \(E_0\) diverges.

Conversely if its reciprocal sum converges, choose large fixed \(Z\) also making the union of severe fields cost \(<0.0001X/\log X\). The total discarded count is then \(<0.0019X/\log X\), leaving \(>0.0011X/\log X\) genuinely active ordinary primes in the original bank; ordinary lifting gives recurrent square divisibility.

All numerical margins above are deliberately conservative. The theorem no longer needs the large moderate-population alternative, and it enforces a stronger real threshold than .5011, with genuinely nonreal zeros and an explicit local lower-height restriction. It does not claim the new severe exceptional indices are unconditionally sparse, and it does not establish squarefree infinitude for any fixed shift.
