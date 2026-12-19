# Product gaps between actual prime-power owners on nearby factorial rows

*AI-assisted proof note. The main gap results do not use abc.* They concern pairs of actual divisors and do not exclude a single isolated square divisor.

Fix nonzero integers \(c,c'\), put \(F=n!\), \(F'=(n+h)!\), and \(A=F'/F\). Suppose primes \(P>n\) and \(R>n+h\) satisfy \(P^r\mid F+c\), \(R^k\mid F'+c'\), with \(r,k\ge2\). Write
\[
 q=(F+c)/P^r,\qquad q'=(F'+c')/R^k,\qquad
 e=q'-q,\qquad J=R^k-A P^r,\qquad t=-eJ.
\]
Here \(J\ne0\): distinct owner primes cannot satisfy \(R^k=A P^r\). If the primes are equal, then \(A>1\) is supported only on primes \(\le n+h\), but it would be a power of the common prime \(>n+h\).

**Pointwise result at fixed lags \(1\le h\le3\).** Fix \(0<\eta<2\sqrt{\mathrm e}\). If \(e\ne0\) and \(|eJ|\le n^{2\sqrt{\mathrm e}-\eta}\) for sufficiently large \(n\), then \(t>0\) and
\[
 t=A c(c'/u-1)+u-c'
 \quad\text{for some integer }u\ne0,\quad u\mid A c c'.
 \tag{1}
\]
In particular, \(t\asymp_{c,c'} A\) in this range. If \(c>0\), the menu has bounded size independently of \(n\). If additionally \(c'=\pm1\), the menu is empty, so \(|eJ|>n^{2\sqrt{\mathrm e}-\eta}\) for every nondegenerate pair.

**Normalized form.** The same empty-menu conclusion holds for any \(c>0,c'\ne0\) when \(A_*=A c/|c'|\) is an integer, using the normalized quantities
\[
 \widetilde q=q/c,\qquad \widetilde q'=q'/|c'|,\qquad
 \widetilde e=\widetilde q'-\widetilde q,\qquad
 \widetilde J=R^k-A_*P^r
\]
and assuming \(\widetilde e\,\widetilde J\ne 0\). This includes every eligible adjacent pair for which \(|c'|\mid c\), and, for any fixed \(h\ge1\), a positive-density congruence condition on \(n\) such as \(|c'|\mid (n+1)\), subject to \(h\le3\) for the stated threshold.

## Square completion

From \(qJ+eR^k=c'-Ac\), eliminate \(q\) and complete the square to get
\[
 \left(2Ae P^r+eJ+Ac-c'\right)^2
   =4t F'+\Delta,\qquad
 \Delta=(t+Ac+c')^2-4A c c'.
 \tag{2}
\]
For fixed \(h\le3\) and \(|t|\le n^{2\sqrt{\mathrm e}-\eta}\), \(\Delta\) is polynomially small compared with \(F'\), and \(|\Delta|\le (n+h)^{4\sqrt{\mathrm e}-\eta_1}\) for some fixed \(\eta_1>0\). A negative \(t\) would make the right side of (2) negative. The [factorial near-square residual theorem](factorial-near-square-residual-kernels.md), applied at \(F'\) with multiplier \(4t>0\), implies \(\Delta=z^2\) for some integer \(z\) (including the zero case). Set \(S=t+Ac+c'\). Then \((S-z)(S+z)=4Acc'\). These two integers are even: otherwise both would be odd and their product would be odd. Consequently \(S=u+v,\ uv=A c c'\) for nonzero integers \(u,v\), proving (1).

The upper bound \(t\ll_{c,c'}A\) follows from \(|u|,|v|\le |A c c'|\). For the lower bound, if \(t=o(A)\) along a sequence, \(|S|\sim |c|A\). At least one of \(|u|,|v|\) is then bounded in terms of \(c'\) alone, since the other is at least \(|S|/2\). Take the smaller factor to be \(u\) in (1). Its finitely many possibilities either give \(t=0\) when \(u=c'\), or a nonzero coefficient of \(A\), inconsistent with \(t=o(A)\). This proves a uniform positive lower constant. For \(c>0\), \(S\ge cA/2\) for all \(t>0\) and large \(n\), so the very same choice of smaller \(u\) gives a bounded menu without first assuming \(t=o(A)\).

If \(c'=1\) and \(c>0\), \(S>Ac+1>0\) and \(uv=Ac>0\), so \(u,v>0\). But \(u+v\le Ac+1\) for positive integers of product \(Ac\). If \(c'=-1\), the factors are opposite signs and product \(-Ac\), hence \(S\le Ac-1\), again contradicting \(t>0\). These arguments prove the empty menu.

For the normalized result repeat the completion with earlier index value \(F/c\) and earlier shift \(1\), later shift \(s'=\operatorname{sgn}(c')\), and multiplier \(A_*\). The normalized cofactors are integers because the fixed shift magnitudes divide the corresponding factorials and the owner primes are coprime to them. In that completion the later base is \(F'/|c'|\); multiply the squared identity by \(|c'|^2\) to make it a square minus an integer multiple of \(F'\), with residual \(|c'|^2\widetilde\Delta\). The fixed factor does not change the threshold. If it is a square, the integer \(\widetilde\Delta\) is a square, and the same unit-shift argument applies.

## Degenerate equal cofactors and growing lag

If \(e=0\), then \(q=q'\) divides \(c'-Ac\). This is a separate principal-type exception. In particular when \(k\) is even, for fixed \(h\le3\) use
\[
 (q R^{k/2})^2-qF'=q c',\qquad q\ll n^h.
\]
The same residual theorem forces \(q c'>0\) to be a square, so \(c'>0\) and \(F'/c'+1\) is a square (since \(c'\mid q\) for large \(n\)). For \(c'=1\) this is the explicit Brocard-type exception \(F'+1\) square. In the normalized formulation, equality \(\widetilde e=0\) gives the same conclusion for \(s'\) after multiplying the identity by \(|c'|^2\). No general even-power exception is asserted for odd \(k\).

There is also a form for growing \(h\). Fix a kernel exponent \(4\sqrt{\mathrm e}-\eta>0\). For \(1\le h=o(n)\) and \(0<|eJ|\le\exp(\kappa n\log n)\), with sufficiently small fixed \(\kappa>0\) from the residual theorem, equation (2) still gives \(t>0\) and
\[
 \Delta\text{ is a nonnegative square},\quad\text{or}\quad
 |\operatorname{sf}_{\rm signed}(\Delta)|>(n+h)^{4\sqrt{\mathrm e}-\eta}.
\]
Indeed \(\log A=o(n\log n)\), so \(|\Delta|\) stays within the theorem's \( (n+h)^{\kappa_0(n+h)}\) size for suitable \(\kappa\). For \(c>0,c'=\pm1\) the square branch is impossible by the same factorization, uniformly in this lag. This is a signed squareclass restriction rather than a uniform lower bound of power size for the product gap at growing lags.


## Order reversal and quartic-scale locality

The sign \(t>0\) itself does not require the small-product window. For fixed \(\epsilon>0\) and \(1\le h\le(1-\epsilon)n\), if \(e,J\) are nonzero they have opposite signs. Otherwise \(qJ+eR^k=E=c'-Ac\) would give \(q+R^k\le |E|=O(A)\) using integrality of \(|J|,|e|\). But \(qR^k=F'+c'-eR^k\ge F'-O(A)\), and hence \((q+R^k)^2\gg F'\), contradicting \(A^2=o(F')\) in this lag range by Stirling's formula. This applies whether or not the individual shifts are positive.

For fixed \(h\) and nonzero \(|eJ|\le n^K\), the original equation also locates the owners at a very large scale. In terms of \(X_0=P^r\) it gives
\[
 X_0^2=\frac{J^2}{At}F+O(n^{C_1} X_0+n^{C_1})
\]
for fixed \(C_1\) depending on the polynomial window, \(h,c,c'\). The coefficient of \(F\) is positive and polynomially bounded above and below. Taking the positive root gives \(P^r=|J|\sqrt{F/(At)}+O(n^{C_2})\) for fixed \(C_2\), and \(R^k\) is determined by \(R^k=A P^r+J\). Thus for square owners a polynomial product window lies near a quartic factorial scale, not in the generic medium prime band. The [moving-multiplier count](factorial-moving-multiplier-near-squares.md) extends the pair exclusions on a density-one set without the sign restrictions or the fixed bound \(h\le3\).
