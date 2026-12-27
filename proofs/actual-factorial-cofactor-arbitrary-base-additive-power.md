# Arbitrary-base additive high-power block obstruction

This is a direct extension of the preceding perfect-power-block theorem and of the earlier factorial endpoint-logarithm screen. Keep \(c\ge1\) fixed, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\) for sufficiently large \(n\). Let \(p>n\) be any actual exterior prime-square owner \(p^2\mid S\), with actual cofactor \(Q=S/p^2\). No upper bound on \(p\) is needed. Fix \(M>0\).

Suppose that for integers \(U\ge1\), \(V\ge2\), \(r\ge1\), and \(W\) (possibly negative) one has
\[
 Q=UV^r+W,\qquad |W|\le Q,\qquad \log U\le Mn .
\]
Define the nonzero rational number
\[
 R=\frac{s-p^2W}{p^2U},\qquad H=\max(1,h(R)),
\]
where \(h\) is the usual logarithmic rational height, \(h(a/b)=\log\max(|a|,|b|)\) in lowest terms. Nonvanishing follows from \(s=\pm1\) and \(p^2W\) being an integer multiple of \(p^2\). Then uniformly in all these owner and representation variables,
\[
 \boxed{\qquad r\ll_{c,M} H\log n\,(\log\log n)^2.\qquad}   \tag{1}
\]
The base \(V\) need not have small height. This extends the preceding ordinary perfect-power obstruction by allowing a signed additive remainder with controlled reduced-ratio height, even if the individual residual coefficients are not small.

## Proof

The exact equation is
\[
 V^r-R=\frac{F}{p^2U}.
\]
Since \(UV^r=Q-W>0\) and \(|W|\le Q\), \(V^r\le2Q\le2S\), whence \(r\log V\ll_c n\log n\).

Choose a fixed finite bank \(E\) of primes with \(\sum_{\ell\in E}\log\ell/(\ell-1)>2M+2\), possible by Mertens. Legendre's formula gives \(v_\ell(F)=n/(\ell-1)+O_{\ell,c}(\log n)\). If \(v_\ell(U)>v_\ell(F)/2\) throughout the bank, then \(\log U\ge\sum_{\ell\in E}v_\ell(U)\log\ell>Mn\) for large \(n\), a contradiction. Thus some \(\ell\in E\) has \(v_\ell(U)\le v_\ell(F)/2\). Since \(p>n\), \(p\) is an \(\ell\)-unit, and
\[
 v_\ell(V^r-R)\ge\delta n                                \tag{2}
\]
for a constant \(\delta>0\) depending only on the bank and valid uniformly in its selected prime. For example one can use \(1/(4\max_{\ell\in E}(\ell-1))\) when \(n\) is large.

If \(H\ge\delta n\log2/2\), (1) is already implied by \(r\log V\ll_c n\log n\). We may thus assume \(H<\delta n\log2/2\), so \(|v_\ell(R)|\le H/\log\ell<\delta n/2\). If \(r\le H/\log\ell\), (1) is immediate as well. Otherwise, if \(\ell\mid V\), \(v_\ell(V^r)\ge r>H/\log\ell\ge|v_\ell(R)|\); the unequal valuations contradict (2). Thus \(V\) is an \(\ell\)-unit, and (2) then also forces \(R\) to be an \(\ell\)-unit.

Put \(\rho=|R|>0\). The difference \(V^{2r}-\rho^2\) is nonzero: \(R=V^r\) would make \(F=0\), while \(R=-V^r\) would make \(v_\ell(V^r-R)\le1\) because \(V\) is an \(\ell\)-unit, again contradicting (2). Since both \(V\) and \(R\) are units,
\[
 v_\ell(V^{2r}-\rho^2)
 = v_\ell(V^r-R)+v_\ell(V^r+R)\ge\delta n.               \tag{3}
\]

When \(V,\rho\) are multiplicatively independent, apply Bugeaud–Laurent, J. Number Theory 61 (1996), Corollary 1, in the rational degree-one case at the selected fixed prime \(\ell\); the primary source and exact formula were recorded in the endpoint screen and perfect-power-block theorem. Its hypotheses are positive rational \(\ell\)-units, positive integral exponents, and assigned log heights \(H_i\ge\max(h(\alpha_i),\log\ell)\). Here use \(\alpha_1=V,\alpha_2=\rho\), \(b_1=2r,b_2=2\), \(H_1=\max(\log V,\log\ell)\ll_E\log V\) and \(H_2=\max(h(R),\log\ell)\asymp_E H\). The exponent parameter is \(b_1/H_2+b_2/H_1\ll_E 2+r/H\). All constants can be bounded uniformly over the finite bank \(E\). Combining the logarithmic-form bound with (3) yields
\[
 n\ll_{c,M} H\log V\,\bigl(\log(2+r/H)\bigr)^2
 \ll_{c,M} \frac{H n\log n}{r}\bigl(\log(2+r/H)\bigr)^2.
\]
Hence \(x=r/H\) satisfies \(x\ll_{c,M}\log n\,(\log(2+x))^2\). The elementary inversion of this inequality from the preceding power-block note (monotonicity of \(x/\log^2(2+x)\) for \(x\) sufficiently large) proves (1).

In the dependent case, write \(V=a^g,\rho=a^j\) for an integer \(a\ge2\), \(g>0\), \(j\in\mathbb Z\), including \(j=0\) for \(\rho=1\). This follows by dividing the integer prime-valuation vector of \(V\) by its coordinate gcd to obtain a primitive vector; rational multiplicative dependence forces the valuation vector of \(\rho\) to be an integral multiple of that vector. Here \(a\) is an \(\ell\)-unit. The integer \(N=gr-j\) is nonzero by (3). Moreover \(|N|\log a\le r\log V+h(R)\ll_{c,M} n\log n\), since the large-height case was disposed of. LTE gives
\[
 v_\ell(a^{2N}-1)\ll_E\log a+\log(2+|N|),
\]
also for negative \(N\) by inversion; for odd \(\ell\) use its fixed residue order, while for \(\ell=2\) use the ordinary even-exponent formula. The removed factor \(a^{2j}\) is a local unit, so this is the valuation in (3). Therefore \(\log a\gg_{c,M}n\), and \(r\le gr\ll_{c,M}\log n\) follows from \(r\log V\ll n\log n\). This implies (1), proving all cases.

## Direct gap corollary at actual cofactors

Take \(U=1\), so \(W=Q-V^r\). Whenever \(V^r\le2Q\), the hypothesis \(|W|\le Q\) holds, and
\[
 h(R)\le 2\log p+\log(1+|W|).
\]
Indeed the unreduced numerator \(|s-p^2W|\le p^2(1+|W|)\) and denominator \(p^2\) give this height bound. Equation (1) now implies
\[
 \log(1+|Q-V^r|)
 \ge \frac{\kappa_c r}{\log n(\log\log n)^2}-2\log p-1
\]
for some \(\kappa_c>0\), uniformly over such \(V,r,p\). If \(V^r>2Q\), its absolute distance from \(Q\) is already greater than \(Q\), so no analogous bound growing with unrestricted \(r\) is asserted in that region. For polynomial-height owners this excludes polynomially small additive distances to arbitrary-base powers of exponent greater than a suitable constant times \((\log n)^2(\log\log n)^2\), and an exponent of order \(n^\gamma\) forces an exponential absolute gap in the displayed region.

More generally if \(U,|W|,p\) are polynomially bounded, then \(H=O(\log n)\), giving the same \(O((\log n)^2(\log\log n)^2)\) exponent cutoff regardless of the base height. This excludes a class of actual cofactors whether or not the cofactor itself has repeated prime factors, but it does not assert that every cofactor must be near a high power.
