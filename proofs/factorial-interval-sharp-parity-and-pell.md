# Sharp odd-valuation mass for factorial intervals and primitive Pell units

*AI-assisted mathematical note. Unconditional; independently AI-audited. This is a result for products of consecutive integers, not a squarefree-infinitude proof for shifted factorials or a solution of Erdős #1102.*

Write \(W(A)=\sum_{p:\,v_p(A)\ {\rm odd}}v_p(A)\log p\). There is an absolute \(\kappa<1/5\) such that, uniformly for integers \(0\le m<n\), \(n-m\ge n^\kappa\),
\[
 \frac{W(n!/m!)}{\log(n!/m!)}\ge \log(3/2)-o(1).
 \tag{1}
\]
The constant is sharp: along \(n=3m\) the ratio tends to \(\log(3/2)\). For \(\binom nm\), uniformly for \(\min(m,n-m)\ge n^\kappa\), even the fraction contributed by primes of valuation exactly one tends to **one** (Section 6). These statements continue to hold after division by any fixed positive integer whenever the quotient is integral.

In consequence, for both of these families \(A\), and for either sign \(s\in\{-1,1\}\), put \(A=dU^2\), \(A+s=DR^2\) with \(d,D\) squarefree, and \(\Delta=dD\). For all sufficiently large \(n\), the unit
\[
 \epsilon=(R\sqrt D+U\sqrt d)^2=2A+s+2UR\sqrt\Delta
\]
is the fundamental totally positive norm-one unit in the full ring of integers of \(\mathbb Q(\sqrt\Delta)\), except possibly when \(s=1\) and \(D=1\). In that exceptional case it is the second or fourth power of the fundamental norm-one unit for the factorial interval, and exactly the second power for the binomial family. This is a pointwise, uniform primitivity theorem; it does not decide the squarefree status of \(A+s\).

## 1. Prime-phase input and weights

We use the reciprocal-phase prime-sum method (fixed derivative estimate and Vaughan's identity) in [Ma Yicen, arXiv:2609.37460, Theorem 3.1](https://arxiv.org/abs/2609.37460) and the [factorial valuation mass note](factorial-valuation-mass-pell-primitivity.md). Ma's Theorem 1.1 proves in his research preprint the fixed-band valuation residue distribution for a single factorial (the qualitative Berend–Harmse conjecture). Here we need the extension to two possibly rationally related indices, with their difference allowed to vary across polynomial scales.

The derivative argument has the following useful uniform version. On a dyadic scale \(p\asymp P\), suppose that a finite reciprocal phase \(\sum_j C_j(n)p^{-j}\) has one term dominant in normalized magnitude by a ratio tending to infinity, and its normalized magnitude \(F=|C_{j_0}(n)|P^{-j_0}\) satisfies \(P^{c_0}\ll F\ll P^{C_0}\) for fixed positive \(c_0,C_0\). Then on every subinterval of the dyadic scale its prime sum weighted by \(\log p\) is \(O(P^{1-\sigma})\) for some fixed \(\sigma>0\). The dominant term need not be the smallest reciprocal power. To verify this version, fix a derivative order \(r>4C_0+4\). In a Type I sum, differentiation in the inner variable of scale \(M\gg P^{1/4}\) gives a constant-sign derivative of size \(F M^{-r}\). In a Type II sum, Cauchy–Schwarz leaves a difference of phases with other variables \(\ell_1,\ell_2\asymp L\gg P^{1/4}\), \(ML\asymp P\). Every normalized derivative acquires a factor comparable to \(|\ell_1-\ell_2|/L\) by the mean value theorem, with constants depending only on the fixed indices and order. The same term is still dominant. Discard pairs with \(|\ell_1-\ell_2|\le L P^{-c_0/2}\), including the diagonal, at a power-saving cost; on other pairs the new magnitude is bounded between fixed positive powers of \(P\). The fixed-order derivative estimates of Ma's Lemma 2.1 (or the estimates in the companion note) apply on every inner subinterval, giving a power saving. The remaining coefficients and number of dyadic pieces cost only logarithms. Prime powers of exponent at least two contribute \(O(P^{1/2}\log^2 P)\) to the von Mangoldt sum and can be removed. This also proves the version where smaller contributions have first been combined within the same reciprocal power. Partial summation gives equidistribution under weight \((\log p)/p\), since the zero frequency on full dyadic intervals tends to \(\log2\).

Let \(h=n-m\) and \(F_{n,m}=n!/m!\). Legendre's formula gives, for \(p\le n\),
\[
 v_p(F_{n,m})=\sum_{j\ge1}\left(\lfloor n/p^j\rfloor-\lfloor m/p^j\rfloor\right)
  =h/p+O(h/p^2+\log n/\log p).
\]
Consequently on primes \(p\le h\) the total absolute error in the weight \(v_p(F_{n,m})\log p\) versus \(h(\log p)/p\) is \(O_\kappa(h)\), using \(\pi(h)\log n=O_\kappa(h)\). If \(h\asymp n\), this error is \(O(n)\) even through \(p\le n\). Also \(\log F_{n,m}\sim h\log n\) uniformly in the stated range: for \(h=o(n)\) this follows by summing \(\log k\) over the interval, and for \(h\asymp n\) by Stirling's formula.

We use logarithmic prime coordinate \(t=\log p/\log n\). Discarding finitely many intervals of total width \(o(1)\) in this coordinate costs \(o(h\log n)\) in all ranges where the above approximation is used. More precisely, first discard fixed narrow neighborhoods and \(t\) near zero, work with fixed positive slack on the remaining bands, then shrink the discarded width after taking \(n\to\infty\). The number of active reciprocal powers is then bounded. Mertens' prime estimate gives each band \((t_1,t_2)\) normalized mass \(t_2-t_1\).

## 2. Long intervals: exact rational-ratio bias

Pass to any subsequence with \(m/n\to\lambda<1\). On a power band strictly between \(1/(J+1)\) and \(1/J\), \(J=\lfloor1/t\rfloor\). If \(\lambda\) is irrational, the active coordinates \(n/p^j,m/p^j\) for \(1\le j\le J\) are jointly equidistributed modulo 2: in any fixed nonzero Fourier mode the first active coefficient \(u_j n+v_j m\) is asymptotically a nonzero constant times \(n\); higher reciprocal powers are smaller. Thus the parity of the valuation is uniform.

If \(\lambda=a/b\in(0,1)\) is reduced rational, write \(E=bm-an=o(n)\) and pass further to a subsequence on which
\[
 \theta=\lim \frac{\log(2+|E|)}{\log n}\in[0,1].
\]
Let \(x_j=n/(bp^j)\) and \(y_j=E/(bp^j)\). The valuation parity is
\[
 \prod_{j=1}^J \sigma(bx_j)\,\sigma(ax_j+y_j),
 \qquad \sigma(x)=(-1)^{\lfloor x\rfloor},
 \tag{2}
\]
where the product is \(+1\) for even valuation. The \(x_j\) are all active on the band; \(y_j\) is active for \(jt<\theta\) and tends uniformly to zero for \(jt>\theta\), with fixed slack. We assert joint equidistribution modulo 2 of the \(x_j\) and the active \(y_j\). In a Fourier mode, the possible powers of \(n\) governing its normalized magnitudes are \(1-jt\) and \(\theta-kt\). Remove small neighborhoods of their finitely many crossover points and of the active/inactive endpoints. Among the remaining nonzero terms there is a dominant term separated by a power, except for two terms with the same reciprocal index when \(\theta=1\). Those combine into a coefficient with the \(n\)-term dominant by \(E=o(n)\), or consist of the \(E\)-term alone. The active exponents are all bounded away from zero, so the prime-phase estimate of Section 1 applies uniformly on dyadic pieces. By the Weyl criterion this proves joint equidistribution. Replacing inactive \(y_j=o(1)\) by zero in (2) is legitimate away from small neighborhoods of the finitely many jump hyperplanes; their torus measure can be made arbitrarily small by the same equidistribution. 

If \(t<\theta\), at least \(y_1\) is active and the average of the product is zero, by integration over that independent coordinate. If \(t>\theta\), all \(y_j\) tend to zero and the product mean is \(\mu^J\), where
\[
 \mu=\frac12\int_0^2 \sigma(bx)\sigma(ax)\,dx
 =\begin{cases}1/(ab),&a,b\ \text{odd},\\0,&\text{otherwise}.\end{cases}
\]
For the second case translation by one changes the sign of the integrand. For the first case use the \(L^2\) Fourier series \(\sigma(x)=(4/\pi)\sum_{r\ge1\ {\rm odd}}\sin(\pi r x)/r\). Orthogonality leaves \(r a=s b\); the reduced pair \(a,b\) is odd and the common multiplier runs over odd positive integers, giving \((8/\pi^2ab)\sum_{k\ {\rm odd}}1/k^2=1/(ab)\). If \(\lambda=0\), instead regard \(m\) itself as a residual index on a polynomial scale \(n^{\theta+o(1)}\); the same dominance and separated-coordinate argument gives mean zero, because the \(n/p\) coordinate is independent and the \(m/p^j\) coordinates are either independent or inactive. Floors at the inactive positive residuals are zero for large \(n\).

It follows, using the weights of Section 1 and allowing the discarded band widths to shrink, that the exact limit on the specified rational subsequence is
\[
 \frac{W(F_{n,m})}{\log F_{n,m}}
 \longrightarrow \frac12-\frac12\int_\theta^1 \mu^{\lfloor1/t\rfloor}\,dt.
 \tag{3}
\]
For irrational \(\lambda\), or \(\lambda=0\), the limit is \(1/2\). For \(\mu>0\) we have \(\mu\le1/3\): \(1\le a<b\), odd and coprime. The most negative bias is \(\theta=0,\mu=1/3\). Indeed
\[
 \sum_{J\ge1}\frac{\mu^J}{J(J+1)}
 =1+(1/\mu-1)\log(1-\mu),
\]
so the smallest possible odd fraction is \(\log(3/2)\); it is attained at \(n=3m\).

## 3. Short intervals: exact mass predominance

Here assume \(h=o(n)\) and pass to a subsequence with \(\alpha=\lim\log h/\log n\in[\kappa,1]\). For \(t<\alpha\) the difference coordinate \(h/p\) is active. Use \(x_j=n/p^j\), \(y_j=h/p^j\); on interior bands where \(x_j\) is active, the same proof of joint equidistribution as above applies after removing crossover points \(1-jt=\alpha-kt\). In particular \(y_1\) is independent and uniform modulo 2. The product \(\prod_j\sigma(x_j)\sigma(x_j-y_j)\) has mean zero. Inactive \(y_j=o(1)\) may be replaced by zero outside jump neighborhoods. Using the \(O(h)\) weighted approximation on \(p\le h\), the odd mass from these primes is \((\alpha/2+o(1))h\log n\), and their total mass is \((\alpha+o(1))h\log n\).

It remains to control even valuations of primes \(p>h\). Each such prime divides at most one integer in \((m,n]\); if its valuation is positive even, \(p^2\) divides that integer and its mass is at most \(\log n\). We use a large-square tail bound explicitly proved in [Mayank Pandey, arXiv:2401.13981v2, Section 2.1, proof of Theorem 1.1](https://arxiv.org/html/2401.13981v2#S2.SS1): for some fixed \(\kappa<1/5\) and \(\delta>0\), on intervals of length \(H_0\asymp X^\kappa\) beginning at \(X\), the number of distinct \(d\gg H_0/U\), \(U\) a fixed positive power of \(X\), for which \(d^2\) divides an integer of the interval is \(O(H_0 X^{-\delta}\log X)\). Specifically, the proof bounds \(\#\mathcal D_{[D,2D]}\ll H_0/U\) on the dyadic ranges above \(H_0/U\). For \(h\ge n^\kappa\), cover \((m,n]\) by \(O(1+h/n^\kappa)\) such intervals, with their endpoints \(\asymp n\). In each, \(p>h\) is in the large-square tail, and the total number of these primes over the covering is \(o(h)\). Thus their even-valuation mass is \(o(h\log n)\). (For the weaker range \(h\ge n^{1/3+\varepsilon}\), an elementary argument suffices: if \(p>h\) and \(k p^2\in(m,n]\), then \(k\le n/h^2=o(h)\), and for each \(k\) the possible \(p\) lie in an interval of bounded length when \(h\le\sqrt n\), while \(h>\sqrt n\) precludes such primes.)

The remaining mass above \(h\) is therefore odd up to an \(o(1)\) fraction. We obtain the exact short-interval limit
\[
 \frac{W(F_{n,m})}{\log F_{n,m}}\longrightarrow 1-\alpha/2\ \ge 1/2.
 \tag{4}
\]
Every sequence of admissible intervals has a subsequence in one of Sections 2 or 3, with the further limits used there. This proves the uniform lower bound (1), including its sharpness.

## 4. Binomial coefficients

By symmetry set \(k=\min(m,n-m)\); write \(B=\binom nk\). Legendre's formula gives \(v_p(B)\le\lfloor\log n/\log p\rfloor\), since each floor-difference summand is 0 or 1. For \(k\ge n^{0.51}\), every prime of positive even valuation is at most \(\sqrt n\). Its total weight over those primes is \(O(\pi(\sqrt n)\log n)=O(\sqrt n)=o(\log B)\), since \(B\ge(n/k)^k\) and \(k\le n/2\).

For \(n^\kappa\le k\le n^{0.51}\), the entire mass of primes \(p\le k\) is \(O(\pi(k)\log n)=O_\kappa(k)=o(k\log(n/k))\). For \(p>k\), there is no contribution from the denominator \(k!\), and at most one term of the numerator interval can be divisible by \(p\). Even valuation requires \(p^2\) to divide that term. The large-square tail bound used above, now on an interval of length \(k=o(n)\), gives \(o(k)\) such primes and their total mass \(o(k\log n)=o(\log B)\). Thus the even-valuation fraction tends uniformly to zero. Division of either \(B\) or \(F_{n,m}\) by a fixed positive integer, when integral, changes the parity mass by \(O_c(h+\log n)\) in the interval case and \(O_c(\log n)\) in the binomial case, since only finitely many primes are affected. These errors are negligible relative to their logarithms.

## 5. Pell application

For \(A\) one of the normalized positive integers in the theorem, the odd mass is \(>(1/3+\zeta)\log A\) for some fixed \(\zeta>0\), and each single prime contributes \(o(\log A)\) uniformly: for intervals use \(v_p\log p\ll h\log p/(p-1)+\log n\), for binomials use \(v_p\log p\le\log n\). In particular \(d>1\). The unit in the theorem is integral, totally positive, norm one. Let it be \(u^e\) where \(u\) generates the positive norm-one units in the full real quadratic order of integers, and use trace polynomials \(T_q(z+z^{-1})=z^q+z^{-q}\).

If an odd prime \(q\mid e\), put \(C=\operatorname{tr}(u^{e/q})\). The polynomial identity
\[
 4A=T_q(C)-2s=(C-2s)L_{q,s}(C)^2,\qquad L_{q,s}(2s)=\pm q
\]
follows by squaring the symmetric Laurent polynomial \(z^{-(q-1)/2}(z^q-s)/(z-s)\). Every odd-valuation prime of \(A\), other than 2 and \(q\), divides \(C-2s\) with its entire valuation: it must divide that factor by parity, and the other factor is a unit at the prime by the displayed evaluation. Their combined log mass exceeds \((1/3+\zeta/2)\log A\), whereas \(\log|C-2s|\le(1/q)\log A+O(1)\le(1/3)\log A+O(1)\), impossible. The omitted primes have negligible mass uniformly. This uses integer traces and already covers the half-integral unit case.

If \(e\) is even, \(T_e(\operatorname{tr}u)+2=T_{e/2}(\operatorname{tr}u)^2\). For \(s=-1\) this forces \(4A\) square, contradicting \(d>1\); for \(s=1\) this forces \(4(A+1)\) square, i.e. \(D=1\). In the latter case \(R+U\sqrt d\) is itself a positive norm-one unit whose square is \(\epsilon\), so \(e\) is even. If \(8\mid e\), writing \(C=\operatorname{tr}(u^{e/8})\), we have
\[
 4A=(C^2-4) C^2(C^2-2)^2.
\]
All odd-valuation primes other than 2 lie wholly in \(C^2-4\), of logarithm at most \(\tfrac14\log A+O(1)\), again impossible. For binomials, if \(4\mid e\), the identity with \(C=\operatorname{tr}(u^{e/4})\) is \(4A=(C^2-4)C^2\), and the same argument uses the odd fraction \(1-o(1)\) rather than \(>1/3\) to exclude it. These prove the exact index classifications stated at the start.

The result extends the canonical Pell construction from a full factorial to thick intervals and binomial coefficients. It remains compatible with isolated prime-square divisors of their neighbors.

## 6. All fixed valuation classes and polynomial-value consequences

The above proof in fact gives every residue class modulo a fixed integer \(\ell\ge2\). Define the probability of a valuation class by
\[
 M_j(A;\ell)=(\log A)^{-1}\sum_{v_p(A)\equiv j\bmod\ell} v_p(A)\log p,\qquad j\in\mathbb Z/\ell\mathbb Z.
\]
The joint equidistribution proof works modulo any fixed integer instead of 2. Only the rational-ratio single-coordinate mean changes. For a frequency \(z\in\{1,\ldots,\ell-1\}\), set \(r=\ell/\gcd(z,\ell)\) and \(z'=z/\gcd(z,\ell)\), and write \(e(v)=\exp(2\pi i v)\). The function \(\phi_z(x)=e(z'\lfloor x\rfloor/r)\) is \(r\)-periodic. The mean of \(\phi_z(bx)\overline{\phi_z(ax)}\) for a reduced interior rational ratio \(a/b\) is zero if \(r\nmid b-a\), by translating \(x\) by one. Otherwise \(a,b\) are coprime to \(r\), and
\[
 \mu_z=\frac{\sin^2(\pi z'/r)}{ab\sin^2(\pi t_0/r)},\qquad
 t_0\equiv a^{-1}z'\pmod r.
 \tag{5}
\]
Indeed the Fourier coefficient of \(\phi_z\) at frequency \(k/r\) vanishes unless \(k\equiv z'\pmod r\), in which case it is \((1-e(-z'/r))r/(2\pi i k)\). The matching frequencies for the two factors have indices \(at,bt\); the nonzero matches occur for \(t\equiv t_0\pmod r\). Multiplying the coefficients and summing using \(\sum_{t\equiv t_0\bmod r}t^{-2}=\pi^2/(r^2\sin^2(\pi t_0/r))\) gives (5). The sum avoids zero since \(z'\) is coprime to \(r\).

On the rational subsequences of Section 2, with \(\mu_z=0\) in the zero-mean cases, Fourier inversion gives exactly
\[
 M_j(F_{n,m};\ell)\to\frac{1}{\ell}
 \left(1+\sum_{z=1}^{\ell-1} e(-zj/\ell)
             \int_\theta^1 \mu_z^{\lfloor1/t\rfloor}\,dt\right).
 \tag{6}
\]
For irrational ratios, or ratio zero, the limit is uniform. The argument on short intervals in Section 3 shows more than odd mass: for \(p>h\), **every** valuation at least two contributes only \(o(h\log n)\) in total, by the same large-square tail estimate. Thus the entire mass above \(h\) is on valuation exactly 1, up to that error. For \(p\le h\) each fixed residue class has equal weight by the active \(h/p\) coordinate. Consequently on a short-interval subsequence with exponent \(\alpha=\lim\log h/\log n\),
\[
 M_j(F_{n,m};\ell)\to \alpha/\ell+(1-\alpha)\mathbf 1_{j=1\bmod\ell}.
\]
The *exact* valuation-one fraction in this case tends to \(1-\alpha\), since primes \(p\le h\) of valuation one have mass only \(O(h)\). It tends to zero in the long interval case, by the same bound \(O(n)\).

There is a **sharp uniform bound** on the mass of the valuation-zero residue class. Define
\[
 \mathcal F(u)=\sum_{J\ge1}\frac{u^J}{J(J+1)}
       =u\int_0^1\frac{1-v}{1-uv}\,dv
       =1+(1/u-1)\log(1-u)
\]
for \(0<u<1\), and \(\mathcal F(0)=0\). Each bias integral in (6) is nonnegative and is at most \(\mathcal F(\mu_z)\). Put \(g=\gcd(b-a,\ell)\). Only the \(g-1\) nonzero frequencies whose character order divides \(g\) can have nonzero mean. If \(g=1\) there is no bias. Otherwise \(\gcd(a,g)=1\); reindex these frequencies by \(t=1,\ldots,g-1\) using multiplication by \(a\), to write their means as
\[
 u_t=\frac{\sin^2(\pi a t/g)}{ab\sin^2(\pi t/g)}.
\]
Let \(d_0=\operatorname{dist}(a,g\mathbb Z)\) be between 1 and \(g/2\). We have \(a\ge d_0\), \(b\ge a+g\), and
\[
 0\le u_t\le\frac{d_0}{d_0+g},\qquad
 \sum_{t=1}^{g-1}u_t
   =\frac{d_0(g-d_0)}{ab}
   \le\frac{g-d_0}{g+d_0}.
\]
Here the first inequality follows from \(|\sin(d_0 v)|\le d_0|\sin v|\), and the exact sum follows from
\(\sum_{t=1}^{g-1}\sin^2(\pi d_0 t/g)/\sin^2(\pi t/g)=d_0(g-d_0)\): expand \(|1+w+\cdots+w^{d_0-1}|^2\) at the \(g\)-th roots \(w\), use orthogonality, and subtract the term at \(w=1\).

Since \(\mathcal F(u)/u\) increases in \(u\), these bounds give
\[
 \sum_{t=1}^{g-1}\mathcal F(u_t)
 \le \frac{g-d_0}{d_0}\mathcal F\!\left(\frac{d_0}{g+d_0}\right)
 =\int_0^1\frac{(g-d_0)(1-v)}{g+d_0(1-v)}\,dv .
\]
The last integral decreases with \(d_0\) and increases with \(g\) at \(d_0=1\), so the maximum occurs at \(d_0=1\), \(g=\ell\). This bound is attained at \(a=1,b=\ell+1,\theta=0\), where every nonzero Fourier mean is \(1/(\ell+1)\). Consequently, uniformly throughout the admitted interval lengths,
\[
 \frac{\sum_{\ell\nmid v_p(F_{n,m})} v_p(F_{n,m})\log p}{\log F_{n,m}}
 \ge (\ell-1)\log(1+1/\ell)-o(1).
 \tag{7}
\]
The constant is sharp along \(n=(\ell+1)m\). For long intervals this also bounds the greatest mass of any single valuation residue by \(1-(\ell-1)\log(1+1/\ell)\): the Fourier means are real and nonnegative, so residue zero dominates all others. In short intervals the exact mixture above gives the still stronger nondivisible fraction \(1-\alpha/\ell\ge1-1/\ell\); residue 1 can have the larger mass. This recovers (1) at \(\ell=2\).

For binomial coefficients the proof of Section 4 yields the stronger assertion
\[
 \sum_{v_p(B)=1}\log p=(1-o(1))\log B.
 \tag{8}
\]
In the large-\(k\) range all primes with \(v_p(B)\ge2\), not just even valuations, lie below \(\sqrt n\). In the smaller-\(k\) range the same large-square tail controls all valuations \(\ge2\). This is uniform over the specified range of both binomial indices. The central binomial case and analogous fixed equal-part multinomial valuation distributions are classical (see Berend–Harmse, [*On polynomial-factorial Diophantine equations*, Proposition 5.2 and Theorem 5.3(d)](https://doi.org/10.1090/S0002-9947-05-03780-3), with their reference to Sárközy for the central case); (8) treats varying binomial indices extending to the short-interval range.

As a consequence, for every fixed polynomial \(P\in\mathbb Z[X]\) having a repeated nonconstant irreducible factor, there are only finitely many solutions of
\[
 P(x)=\binom nm,\qquad x\in\mathbb Z,\quad \min(m,n-m)\ge n^\kappa .
\]
Indeed, if \(P=c\prod_i f_i^{e_i}\) and some \(e_i\ge2\), the mass of \(f_i(x)^{e_i}\) (as a positive absolute value) belongs to valuations at least 2 in \(P(x)\), yet its logarithm is asymptotically a positive fraction \(e_i\deg f_i/\deg P\) of \(\log|P(x)|\) as \(|x|\to\infty\). This contradicts (8). The same conclusion holds for any fixed rational scaling for which the right side is integral, by ignoring the finite support of the scaling.

For the varying factorial interval equation \(P(x)=n!/m!\), a Berend–Harmse-style consequence of (7) is the following sufficient condition for finiteness in our range: for some fixed \(\ell\ge2\),
\[
 \frac{\sum_{\ell\mid e_i}e_i\deg f_i}{\deg P}>1-(\ell-1)\log(1+1/\ell).
 \tag{9}
\]
Outside the finitely many coefficient/resultant primes of the distinct factors, any prime of a factor with \(\ell\mid e_i\) contributes its full valuation in the \(\ell\)-divisible class. The finitely many exceptional primes have \(o(\log F_{n,m})\) mass by the interval bound in Section 5. The left side of (9) must therefore fit within the complementary mass bound of (7), proving the contradiction. More precise conditions for fixed rational ratios follow from (6). These applications do not assert finiteness for arbitrary squarefree polynomials or resolve shifted factorial squarefreeness.


## 7. Uniform field separation for thick transfer intervals

For a normalized interval product \(A=(n!/m!)/c\) with fixed positive divisor \(c\), and sign \(s=\pm1\), define the field
\[
 \mathcal K(A,s)=\mathbb Q\big(\sqrt{A(A+s)}\big).
\]
The preceding theorem gives the canonical norm-one unit \(\epsilon(A,s)=2A+s+2\sqrt{A(A+s)}\) with exponent \(e(A,s)\in\{1,2,4\}\) relative to its field's fundamental norm-one unit, for all thick intervals \(n-m\ge n^\kappa\). This includes \(m=0\) (full factorial). No nonsquare-neighbor assumption is needed in the following separation results; the exceptional exponents 2 and 4 are allowed.

**Cohort separation.** For intervals sharing either their upper or their lower endpoint, and fixed positive normalizations, equality of the corresponding fields implies equality of the normalized products and signs for all sufficiently large intervals. In particular with normalization 1 the fields are distinct for distinct interval endpoints or signs.

**Endpoint separation.** Suppose \(m\to\infty\) and \(n-m\ge n^\kappa\). The field of the normalized transfer product \(A=(n!/m!)/c\) is different from that of either normalized endpoint factorial \(B=m!/c_1\) or \(B=n!/c_2\), for either choice of signs, with fixed positive integer normalizations (assumed integral).

To prove these, equality of fields gives equality of the fundamental unit; thus the two canonical units are powers of the same generator with exponents from \(\{1,2,4\}\). Equal exponents force equal traces, i.e. \(4A+2s=4B+2u\). Both normalized products are even eventually by Legendre's formula, so \(A=B,s=u\). Otherwise one canonical unit is the other's \(j\)-th power for \(j=2\) or \(4\). Write \(A\) for the product with the smaller exponent. The larger product has sign \(+1\), since its exponent is even. The trace identities give
\[
 B=4A(A+s)\quad(j=2),\qquad
 B=16(2A+s)^2 A(A+s)\quad(j=4).
 \tag{10}
\]
In both cases \(v_2(B)=v_2(A)+O(1)\) since \(A\) is even, and \(\log B\sim j\log A\).

In a cohort with common endpoint, the normalization changes \(v_2\) by a bounded amount and \(v_2(n!/m!)=n-m+O(\log n)\). Hence the two interval lengths differ by only \(O(\log\max(n_1,n_2))\), and their ratio tends to one because the thicker is at least a fixed positive power of its upper endpoint. If the lower endpoint is common, their upper endpoints likewise have ratio tending to one; if the upper is common, this is automatic. Since \(\log(n!/m!)\sim(n-m)\log n\) uniformly, the two logarithms have ratio tending to one, inconsistent with \(j\ge2\). This proves cohort separation.

For the endpoint claim with unequal exponents, inversion of (10) if necessary still gives equality of the two 2-adic valuations up to \(O(1)\). For upper endpoint \(B=n!/c_2\) this forces \(v_2(m!)=O(1)\), impossible as \(m\to\infty\). For lower endpoint \(B=m!/c_1\) it forces \(v_2(n!)=2v_2(m!)+O(1)\), hence \(n/m\to2\). Stirling then gives \(\log(n!/m!)/\log(m!)\to1\), again inconsistent with a power ratio \(j\) or \(1/j\). In the equal-exponent case, equality \(A=B\) for the upper endpoint forces \(m!\) constant after fixed normalization, contrary to \(m\to\infty\). For the lower endpoint, it gives \(n!=C(m!)^2\) for a fixed positive rational \(C\), so Stirling implies \(n/m\to2\). A prime in \((m,3m/2]\) exists for large \(m\) by the prime number theorem and divides the left but not the right, a contradiction.

**Application to actual shared owners.** Take unnormalized \(x=m!\), \(y=n!/m!\), and suppose \(p>n\) shares a square owner of \(x+s\) and \(xy+u\), with \(s,u=\pm1\). Division modulo \(p^2\) gives \(p^2\mid y+t\) with \(t=-su\). For thick transfers and \(m\to\infty\) the three fields
\[
 \mathcal K(x,s),\quad\mathcal K(y,t),\quad\mathcal K(xy,u)
\]
are not only pairwise distinct but have independent squareclasses, so their compositum has degree eight. Endpoint separation proves that the transfer field differs from each endpoint; the endpoint fields differ because the same trace comparison and \(v_2(xy)-v_2(x)\gg n^\kappa\) rule out unequal exponents, while equal traces would require equal signed normalized products. For independence, the product of the three radicands has squareclass represented by
\[
 (x+s)(y+t)(xy+u)\equiv stu=-1\pmod8
\]
because both \(x,y\) are eventually divisible by 8. This odd integer cannot be square. Each individual field is nontrivial, no pair has equal squareclass, and the triple product is nonsquare, proving independence. This is an unconditional structural restriction on shared-owner transfers, not a denial of such transfers or of isolated square owners.


The same statement holds for two arbitrary fixed nonzero signed shifts \(c_m,c_n\), not only \(\pm1\). Set \(C_m=|c_m|, C_n=|c_n|,\ s=\operatorname{sgn}c_m,\ u=\operatorname{sgn}c_n\), and take \(x=m!/C_m,\ y=(C_m/C_n)(n!/m!),\ xy=n!/C_n\). All are integers divisible by 8 for the specified sufficiently large \(m\) and thick transfer, because the numerator interval includes arbitrarily high powers of each fixed prime dividing the normalizations. The mass estimates and trace comparison extend to multiplication by any fixed positive rational constant when the product is integral: only finitely many prime valuations are altered, whose full mass is negligible. Equal normalized endpoint products still imply the same factorial ratio up to a fixed rational constant, so the pairwise-separation proof is unchanged. A common \(p^2\) owner of \(m!+c_m,\ n!+c_n\) for \(p>n\) again gives \(p^2\mid x+s,xy+u,y-su\), and the mod-8 triple obstruction applies. The endpoint fields are precisely those of \(m!(m!+c_m)\) and \(n!(n!+c_n)\) since the removed scalar factors are rational squares. Thus the all-ratio independence conclusion also holds for any fixed nonzero signed shifts.


## 8. Growing moduli: uniform sharp bound and sparse residue menus

The sharp lower bound (7) in fact has an \(o(1)\) error uniform over **all integer moduli** \(\ell\ge2\), even when \(\ell\) grows arbitrarily with \(n\). Here is the additional argument when \(\ell=\ell(n)\to\infty\). For a set \(\mathcal S\subset\mathbb Z/\ell\mathbb Z\) of \(K=n^{o(1)}\) residue classes with \(K=o(\ell)\), we prove the stronger sparse-menu statement
\[
 \sum_{\substack{p\le h\\v_p(F_{n,m})\bmod\ell\in\mathcal S}}
      v_p(F_{n,m})\log p=o(h\log n).
 \tag{11}
\]
We retain the pointwise range \(h\ge n^\kappa\) in this section; the low-prime argument itself works for every \(h\to\infty\), as used below. Put \(Y=h/\ell\), and fix small \(\delta>0\). On primes \(p\ge n^\delta\), Legendre's formula gives
\[
 v_p(F_{n,m}) = h/(p-1)+O_\delta(1).
\]
On primes \(p\le h\), the log-mass replacement by \(h\log p/p\) costs \(O(h)\) in our pointwise range. Primes \(p<n^\delta\) and the threshold band \(Y n^{-\delta}\le p\le Y n^\delta\) together contribute at most \((3\delta+o(1))h\log n\), by the replacement and Mertens' estimate.

On the remaining lower band \(n^\delta\le p<Y n^{-\delta}\), the fractional parts of \(Y/(p-1)\) are well dispersed under the prime weight \((\log p)/p\). To verify the needed uniform quantitative version, on a dyadic scale \(P\ge n^\delta\) use the phases \(kY/(p-1)\) for integers \(1\le k\le P^\zeta\), with fixed small \(\zeta>0\). Expand \(1/(p-1)=p^{-1}+p^{-2}+\cdots\), truncate above a fixed \(J>(3+\zeta)/\delta\), and note that the contribution of the omitted terms is uniformly \(O(n^{-1})\). The leading normalized magnitude \(kY/P\) is between fixed positive powers of \(P\), since \(p<Y n^{-\delta}\), and all other contributions and their differentiated Type II differences are smaller by \(O(1/P)\) as in Section 1. First fix weakened positive polynomial margins, allowing \(k\le P\), and obtain the uniform derivative/Vaughan power saving \(\sigma>0\); then choose \(\zeta\) smaller than this saving. Partial summation and the Erdős–Turán interval discrepancy bound (or the Fejér majorants of the companion valuation note) give discrepancy \(O(P^{-\sigma'})\) in the weighted measure on each dyadic piece for some \(\sigma'>0\), uniformly in the interval being counted. The residue condition in (11) implies that \(Y/(p-1)\) lies modulo 1 in a union of at most \(K\) arcs of total length \(O_\delta(K/\ell)=o(1)\). The error from summing their discrepancies is \(K P^{-\sigma'}=o(1)\) uniformly, because \(P\ge n^\delta\). Thus the lower band contributes \(o(h\log n)\).

On the remaining upper band \(p>Y n^\delta,\ p\le h\), we have \(0<v_p(F_{n,m})<\ell\) for all large \(n\), because \(\ell\to\infty\). The residue menu is now an exact valuation menu. Fix a further \(\eta>0\). The possible \(a=v_p(F_{n,m})<n^\eta\) imply \(p\gg_\delta h/n^\eta\), contributing at most \((\eta+o(1))h\log n\) by Mertens. For each exact value \(a\ge n^\eta\) from the menu, the corresponding \(p\ge n^\delta\) lie in a band near \(P_a=h/a\) of relative width \(O_\delta(1/a)\) by the Legendre approximation. Counting integers bounds their number by \(O_\delta(P_a/a+1)\), so their weighted prime mass \(\sum(\log p)/p\) is at most \(O_\delta(\log n(1/a+1/P_a))\). Summing over the \(n^{o(1)}\) allowed values gives \(o(\log n)\), since \(P_a\gg n^\delta\). Send \(\delta,\eta\) to zero after taking the limit. This proves (11).

As shown in Section 6, the entire mass at \(p>h\) has valuation exactly one up to \(o(h\log n)\). Thus for \(\ell(n)\to\infty\), the full mass on positive valuations divisible by \(\ell\) is \(o(\log F_{n,m})\) (choose the singleton menu \(\{0\}\)). Combining this with the fixed-modulus result by a subsequence argument proves the uniform sharp lower bound (7) over all \(\ell\ge2\): the only alternatives for a sequence of moduli are a fixed-modulus subsequence or a subsequence tending to infinity, and in the latter case \((\ell-1)\log(1+1/\ell)\to1\). In particular a coprime perfect-power factor of order \(\ell(n)\to\infty\) can contribute only \(o(\log F_{n,m})\) to a factorial interval product. The normalization by a fixed positive rational constant changes these mass assertions negligibly as before.

## 9. Density-one upper endpoints, simultaneously every interval length

The preceding pointwise range has a short-interval threshold because it must control large-square prime occurrences for **every** interval. For almost every upper endpoint, that threshold can be removed entirely with an elementary maximal argument.

Define a nonnegative arithmetic function
\[
 f(k)=\sum_{p:v_p(k)\ge2}v_p(k)\log p .
\]
Since \(v\,\mathbf1_{v\ge2}=2\mathbf1_{v\ge2}+\sum_{j\ge3}\mathbf1_{v\ge j}\), summing over prime powers gives \(\sum_{k\le2X}f(k)=O(X)\). We use the elementary one-sided maximal bound: for nonnegative \(f\) and threshold \(T>0\), the number of integer endpoints \(n\le2X\) for which some interval \((n-h,n]\) with \(1\le h\le n\) has \(\sum_{n-h<k\le n}f(k)>Th\) is at most \(\sum_{k\le2X}f(k)/T\). Indeed choose an interval witnessing the rightmost bad endpoint, remove all bad endpoints inside it, and repeat strictly to its left. The selected intervals are disjoint and cover every bad endpoint; sum their lengths and use their witnesses. Take \(T=\sqrt{\log X}\). Outside \(O(X/\sqrt{\log X})\) endpoints in \(X\le n\le2X\), simultaneously for all \(h\ge1\),
\[
 \sum_{n-h<k\le n}f(k)\le h\sqrt{\log X}=o(h\log n).
 \tag{12}
\]
Call these endpoints good.

For such endpoints all interval conclusions (1), (3), (4), (6), (7), and (11), with the same interpretation of the subsequential limits, hold uniformly over **all** \(0\le m<n\), including \(h=1\), with no pointwise length threshold. To verify the new ranges, first note that \(h\log n(1+o(1))=\log F_{n,m}\) for every \(h\ge1\) because the average of the last \(h\) logarithms is at least the average of the first \(n\) (Stirling) and at most \(\log n\). A prime \(p>h\) divides at most one term of the interval; its entire mass, when its exponent is at least two, belongs to (12). On the primes \(p\le h\),
\[
 \sum_{p\le h}v_p(F_{n,m})\log p
 \le\sum_{p\le h}(h/p+1)\log p+\sum_{n-h<k\le n}f(k)
 \le h\log(2h)+O(h)+o(h\log n).
\]
Here the first term counts one copy of each prime divisor of each interval integer, and any additional copies are bounded by \(f\). If \(h=n^{o(1)}\) (including all bounded \(h\)), these inequalities give exact-valuation-one mass \((1-o(1))\log F_{n,m}\), so all claimed limits hold (in particular \(\alpha=0\) in the short interval formula). If \(h\ge n^\gamma\) on a subsequence for any fixed \(\gamma>0\), use the prime-phase and weight arguments exactly as before: they only required a polynomial lower bound on \(h\), and (12) now replaces Pandey's tail bound. Subsequences cover every remaining possibility. In (11), the low-prime mass is already negligible for subpolynomial \(h\); for polynomial \(h\), the growing-modulus argument is unchanged. This proves the simultaneous uniform claims.

The binomial exact-valuation-one assertion (8) also holds uniformly for **every** \(1\le k=\min(m,n-m)\le n/2\) on these same good upper endpoints. For \(k\ge n^{0.51}\) use the earlier deterministic bound. For smaller \(k\), the prime mass above \(k\) with valuation \(\ge2\) belongs to (12) applied to the numerator interval. If \(k\to\infty\), the mass of primes at most \(k\) is at most \(\pi(k)\log n=o(k\log n)\) by the binomial valuation bound, while \(\log\binom nk\ge k\log(n/k)\gg k\log n\). If \(k\) stays bounded, the interval estimate above gives the small-prime bound instead. The subsequence argument proves uniformity. Hence on good upper endpoints no binomial equals a value of any prescribed fixed polynomial with a repeated nonconstant factor once \(n\) is large enough (now with no lower bound on \(k\)); in unrestricted \(n\), the set of upper endpoints admitting such a value has density zero. The corresponding uniform Pell classifications also extend to all these interval and binomial products after fixed rational normalization.

For the latter claim, a small correction to the single-prime argument is needed for bounded lengths. If an odd prime \(q\) divides the unit exponent, then \(q=O(\log A)\) because the trace of a nontrivial positive norm-one quadratic unit is an integer at least 3, so its logarithm is bounded below by a positive constant. The mass of \(q\) in an interval of length \(h\) is at most
\[
 (h/q+1)\log q+\sum_{n-h<k\le n}f(k).
\]
Dividing by \(h\log n\) gives \(o(1)\) uniformly, since \(\log q=O(\log(2+h\log n))\), the last sum is bounded by (12), and \((\log q)/q\) is bounded. The same estimate using \(k\) holds for the binomial numerator, with the denominator only reducing the mass. It also handles the prime 2. These are the only primes omitted from the trace identities in Section 5, and the odd-valuation mass is still separated from \(1/3\) uniformly. The finite prime support of fixed normalization likewise costs negligible mass. The classification of exponents therefore goes through for all lengths.

### Density-one separation and actual shared owners

At a further density-zero cost in the upper endpoints, we can require \(v_2(F_{n,m})=(1+o(1))h\) for all \(h\ge H_{\min}(X)\), for any prescribed \(H_{\min}(X)\to\infty\). Let \(J\to\infty\) slowly with \(J=o(H_{\min})\), and put \(g_J(k)=\sum_{j>J}\mathbf1_{2^j\mid k}\). Its total through \(2X\) is at most \(2X\cdot2^{-J}\). Apply the same maximal bound at threshold \(2^{-J/2}\), and add the truncated Legendre formula \(h(1-2^{-J})+O(J)\). This proves the uniform estimate. For sequences of divergent lengths chosen on a set of endpoints of positive upper density, one may instead fix \(J\) as large as needed compared with that density, discard the corresponding small exceptional set, and then let the lengths grow. This is sufficient for the next density-one separation assertion. 

A simpler direct argument gives separation of all the raw intervals with a common upper endpoint wherever their canonical unit classification holds; it also applies to a common lower endpoint. If \(B>A\) are distinct interval products in the cohort, \(B=A J_0\) for another adjacent interval product \(J_0\). Equal powers force the products equal or differing by one, which is impossible for distinct raw products (except that lower endpoints \(0,1\) give identical products). For unequal powers, the larger product has larger canonical unit. Equation (10) gives \(J_0=4(A+s)\) or \(16(2A+s)^2(A+s)\). If the shorter length and the additional length are both at least 3, then \(3\mid A,J_0\) but \(3\) does not divide either displayed expression, a contradiction. If the shorter length is at least 3 while the additional length is at most 2, then \(J_0\ll n^2\) and the right side is \(\gg n^3\); here \(n\) is the common upper endpoint or the larger upper endpoint, and in the latter case the two upper endpoints differ by at most 2. If the shorter length is at most 2, a power relation forces the other length to be bounded as well, since the upper endpoints are common or differ only by the interval length with common lower endpoint. For fixed bounded lengths, (10) would give a polynomial identity between monic falling (or rising) factorials and a polynomial of leading coefficient 4 or 64; degrees either disagree or these leading coefficients disagree. It can therefore hold only finitely often. This proves simultaneous density-one separation for every raw interval with a common good upper endpoint, without needing the uniform \(v_2\) estimate. The same argument for fixed rational scalings when both lengths tend to infinity uses an odd prime not dividing the fixed scalars in place of 3, but bounded lengths can produce genuine identities under scaling (e.g. \(4n(n-1)+1=(2n-1)^2\)); the all-length cohort conclusion is for normalization 1.

The endpoint separation for raw transfers with \(m\to\infty\) also holds on good upper endpoints for all \(h\): for \(h\to\infty\) use the 2-adic comparison of Section 7, while bounded gaps give \(\log F_{n,m}=O(\log n)\) but both endpoint logs have order \(n\log n\). Equal-exponent traces cannot differ by one in the divergent-length case with \(m\to\infty\) because the products are both even. For bounded \(m\ge3\), equality with the fixed lower endpoint field is excluded by the bounded unit exponent of the growing transfer or upper endpoint. Comparison with the upper endpoint when \(m\) is bounded follows since their logarithms have ratio tending to one, precluding unequal exponents, and their raw products have fixed ratio \(m!>1\), precluding equal traces. For a shared square owner \(p>n\) of \(m!+s\), \(n!+u\), with \(s,u=\pm1\), the gap \(h\le2\) is impossible since \(|n!/m!\pm1|<p^2\). For \(h\ge3\) and \(m\ge3\), the triple squareclass representative of Section 7 is \((x+s)(y+t)(xy+u)\equiv stu=-1\pmod3\), since \(3\mid x,y\). This is nonsquare even for gaps 3 or other bounded lengths. Thus for density-one upper endpoints the triple fields at every actual shared owner with \(m\ge3\) have compositum of degree eight, including bounded lower endpoints and bounded gaps. The small-index cases \(m<3\) are not included. The structural result still does not rule out an unpaired square owner.

No claim here is made that the density-one results decide squarefreeness of a shifted factorial.
