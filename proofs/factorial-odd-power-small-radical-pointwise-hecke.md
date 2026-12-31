# Pointwise small-radical exclusion for moving factorial odd powers via split-prime budget

31 December 2026. Two complementary unconditional analytic bounds. They concern actual shifted-factorial square owners only when their cofactor has the specified odd-power shape and small residual radical; no assertion about arbitrary singleton owners.

Fix an odd prime \(\ell\), \(d=\ell-1\). Suppose
\[
Z^\ell=U n!+V,\qquad U\ge1,\quad V\ne0,\quad Z,U,V\in\mathbf Z,
\]
and write \(V=Dw^\ell\) with \(D>0\) \(\ell\)-power-free, signed \(w\ne0\). Let \(R_D=\operatorname{rad}(D)\).

If \(D\ne1\), \(F=\mathbf Q(\zeta_\ell)\) is fixed and \(L=F(D^{1/\ell})/F\) is cyclic of degree \(\ell\). Indeed rational \(\ell\)-power classes inject into F by norm because \(\gcd(d,\ell)=1\). At rational primes q other than \(\ell\) dividing D, ramification is tame with relative discriminant exponent at most \(\ell-1\) at each prime of F; outside \(\ell D\) it is unramified. The finitely many local \(\ell\)-power classes at places above \(\ell\) have bounded conductor. Hence
\[
|\operatorname{disc}(L)|\ll_\ell R_D^{d(\ell-1)},\qquad
N\mathfrak f\ll_\ell R_D^d
\tag{1}
\]
for the conductor \(\mathfrak f\) of any nontrivial Kummer character. All nontrivial powers of such a character have the same conductor because they have prime order \(\ell\) and identical local kernels.

**Local valuation budget.** For q≤n put q in the bad set if \(v_q(n!)\le v_q(V)\). If q is not bad and q≠\(\ell\), the equation gives \(v_q(V)=\ell v_q(Z)\) and after division by this power its leading unit is an \(\ell\)-th power in \(\mathbf F_q^\times\). As the derivative is nonzero, Hensel lifts D to an \(\ell\)-th power in \(\mathbf Q_q\). Thus all F-primes above q are unramified and split in L, even when q divides w. The bad budget is
\[
\sum_{q\ {\rm bad}}\frac{\log q}{q}\le \frac{2\log|V|}{n},\qquad
\sum_{q\ {\rm bad}}\frac1q\le\frac{2\log|V|}{n\log2},
\tag{2}
\]
since \(v_q(n!)\ge n/(2q)\).

## A. Logarithmic-height \(o(n\log n)\) via Zaman's explicit inequality

Let \(P(x)=\sum_{k=1}^J a_k x^k\) be a fixed admissible polynomial in the sense of [Asif Zaman, *The least unramified prime which does not split completely*, arXiv:1704.03451](https://arxiv.org/pdf/1704.03451), with nonnegative coefficients, \(P'(0)=1\), and \(\Re P(1/z)\ge0\) for \(\Re z\ge1\). For fixed \(\lambda>0\) put \(E_{k-1}(\lambda)=\sum_{j=0}^{k-1}\lambda^j/j!\) and
\[
 a_\ell(P,\lambda)=\frac{P(1)-\frac{\ell}{\ell-1}e^{-\lambda}\sum_{k=1}^J a_k E_{k-1}(\lambda)}{\lambda}.
\]
For every fixed \(\alpha<4a_\ell(P,\lambda)/d\) with \(\alpha>0\), there are no nontrivial D at \(R_D\le n^\alpha\), for sufficiently large n with \(\log|V|=o(n\log n)\). No U height restriction for this assertion.

**Proof.** Set \(\sigma=1+\lambda/\log n\), \(W(t)=\sum a_k t^{k-1}/(k-1)!\). Zaman Proposition 3.2 (p.6 of arXiv PDF) states, for fixed \(\epsilon\in(0,1/8)\) and fixed \(C>0\), that
\[
 S_L=\sum_{\mathfrak a\subseteq\mathcal O_L}
    \frac{\Lambda_L(\mathfrak a)}{(N\mathfrak a)^\sigma}
       W((\sigma-1)\log N\mathfrak a)
 \le (1/4+\epsilon)\log|\operatorname{disc}L|+\frac{P(1)}{\sigma-1}
      +O_{\epsilon,P,C}([L:\mathbf Q])
\tag{3}
\]
uniformly for \(1<\sigma\le1+\min(\epsilon,C[L:\mathbf Q]/\log|\operatorname{disc}L|)\). By (1) and \(R_D\le n^\alpha\) choose C a sufficiently large fixed constant, so the hypotheses hold uniformly.

Every degree-one F-prime over a good q≤n, q≠\ell, splits into \(\ell\) L-primes of same norm. All terms of S_L are nonnegative. The fixed-field prime ideal theorem, partial summation (or the gamma integrals in Zaman Lemma 2.2), gives
\[
\sum_{\substack{\mathfrak p\ {\rm prime\ of}\ F\\N\mathfrak p\le n,\ \deg\mathfrak p=1}}
 \frac{\log N\mathfrak p}{(N\mathfrak p)^\sigma}
 W((\sigma-1)\log N\mathfrak p)
=\frac{\log n}{\lambda}\left(P(1)-e^{-\lambda}\sum_k a_k E_{k-1}(\lambda)\right)+o(\log n).
\]
Indeed in the prime theorem integral substitute \(u=(\sigma-1)\log x\), giving \(\frac1{\sigma-1}\int_0^\lambda e^{-u}W(u)\,du\); higher-degree primes contribute O(1) and the PNT error is o(log n) by splitting off a fixed initial range. Removing primes above \ell costs O(1). Removing bad rational q costs \(O_{\ell,P,\lambda}(\sum_{\rm bad}\log q/q)=o(\log n)\) by (2), since W bounded for arguments ≤λ. Multiply the remaining lower bound by \ell and compare with (3). Rearranging yields
\[
 (\ell-1)a_\ell(P,\lambda)\log n
 \le (1/4+\epsilon)\log|\operatorname{disc}L|+o(\log n)
 \le(1/4+\epsilon)d(\ell-1)\alpha\log n+o(\log n),
\]
contradiction for sufficiently small fixed ε.

For example \(P=x+x^2\) is admissible (as \(\Re(1/z+1/z^2)=(a^3+a^2+(a-1)b²)/|z|^4\ge0\) for z=a+ib, a≥1). Taking λ=2 gives \(4a_\ell/d = (4-2\ell e^{-2}(4)/(\ell-1))/d=(4-8\ell e^{-2}/(\ell-1))/d\). For \(\ell=3\), this is \(2-6e^{-2}>1.187\). Zaman's published Table 1, degree-100 admissible \(P_{100}\), reports \(4\sup_\lambda a_3\ge2.734\), so a conservative exponent \(\alpha=1.36\) is also available for cubic powers if using that numerical certificate; the simple explicit polynomial requires no numerical optimization. Other \ell admit the same formula; nothing relies on Table 1.

## B. Stronger cutoff for \(\log|V|=o(n)\) via Hecke Burgess

For every fixed
\[
 0<\alpha< \frac{8\,\exp(1-1/\ell)}{3(\ell-1)}
\tag{4}
\]
there exists \(\delta_{\ell,\alpha}>0\) such that \(R_D\le n^\alpha\), \(\log|V|\le\delta_{\ell,\alpha}n\) force \(D=1\) for all sufficiently large n. This includes sublinear log height. No U restriction here either.

Choose \(\max(1,3d\alpha/8)<t<\exp(1-1/\ell)\) and set \(H=n^t\). Let \(\chi\) be a nontrivial primitive Kummer character on F ideals, conductor \(\mathfrak f\). Extend by zero on ideals not coprime to \(\mathfrak f\). Define \(\Phi=\frac1{\ell-1}\sum_{j=1}^{\ell-1}\chi^j\), with each power extended by zero at the same conductor primes. On coprime ideals \(\Phi\) equals 1 if \(\chi=1\) and \(-1/(\ell-1)\) otherwise; at noncoprime ideals it is zero.

We use fixed-field ideal count \(A_F(x)=\kappa_F x+O_F(x^{1-1/d})\) (for d≥2), from standard lattice ideal counting, and its harmonic consequence. Put \(f=\prod_{\mathfrak p|\mathfrak f}(1-1/N\mathfrak p)\gg_F1/\log\log n\): this follows from prime ideal Mertens splitting at \((\log n)^2\), since \(N\mathfrak f\ll n^{d\alpha}\). By inclusion-exclusion,
\[
 A_{\mathfrak f}(x)=\#\{\mathfrak a:N\mathfrak a\le x,\ (\mathfrak a,\mathfrak f)=1\}
 =\kappa_F f x+O_F(n^{o(1)}x^{1-1/d})
\tag{5}
\]
uniformly x≥1. Indeed each divisor \(\mathfrak b|\operatorname{rad}\mathfrak f\) contributes error \(O((x/N\mathfrak b)^{1-1/d})\) for \(N\mathfrak b\le x\); for larger divisors the missing main term \(O(x/N\mathfrak b)\) satisfies same bound. Number of ideal divisors is \(n^{o(1)}\), fixed base. Likewise
\[
 \sum_{N\mathfrak a\le M,(\mathfrak a,\mathfrak f)=1}\frac1{N\mathfrak a}
 = f(\kappa_F\log M+O_F(\log\log n))+O_F(n^{o(1)}M^{-1/d}\log(2N\mathfrak f))
\tag{6}
\]
for polynomially growing M. To see this, use full-field harmonic sum \(\kappa_F\log x+C_F+O_F(x^{-1/d})\) by partial summation, then divisor inclusion-exclusion, including large divisor tails. Main logarithmic derivative term \(f \sum_{\mathfrak p|\mathfrak f}\log N\mathfrak p/(N\mathfrak p-1)\) is \(O_F(f\log\log n)\), splitting at \((\log n)^2\) as above. 

Among coprime ideals of norm≤H, the nonsmooth ones have some prime ideal norm>n. We need only an upper union bound; factors need not be unique. For prime ideal norms r in \(n<r\le H/n^\eta\), count complementary ideals by (5). Their total is at most
\[
\kappa_F f H\sum_{n<N\mathfrak p\le H/n^\eta}\frac1{N\mathfrak p}
  +O(n^{o(1)}H^{1-1/d}(H/n^\eta)^{1/d})
 =\kappa_F f H(\log(t-\eta)+o(1)).
\]
Here \(\sum_{N\mathfrak p\le x}(N\mathfrak p)^{-1+1/d}\ll_F x^{1/d}\), by fixed-field prime ideal theorem. For r>H/n^\eta, swap and sum all coprime complementary ideals norm≤\(n^\eta\), using PNT uniform for the prime ideal bound H/N\mathfrak a≥\(n^{t-\eta}\). By (6) the upper bound is \(\kappa_F fH(\eta/(t-\eta)+o(1))\). Thus for any sufficiently small fixed \(\eta>0\), the proportion discarded is at most \(\log(t-\eta)+\eta/(t-\eta)+o(1)\), arbitrarily close to \(\log t<1-1/\ell\). This argument works even when t>2 because it only overcounts nonsmooth ideals.

Also discard ideals divisible by any prime ideal above bad rational q≤n or \(\ell\). For primes coprime conductor, (5) and union bound cost at most
\[
 \kappa_F fH\, d\sum_{\rm bad}\frac1q+O_F(n^{o(1)}H^{1-1/d}n^{1/d}).
\]
The error follows by \(\sum_{q\le n} d q^{-1+1/d}\ll_F n^{1/d}\) and t>1. For \(\ell\) itself, discard its prime ideals separately, if necessary using the fact that for large n with \(\log|V|\le\delta n\) sufficiently small, \(v_\ell(n!)>v_\ell(V)+2v_\ell(\ell)\) so \(1+Un!/V\) is an \(\ell\)-power in \(\mathbf Q_\ell\) by Hensel, then V and D are \(\ell\)-powers there and these prime ideals are also good. This condition holds for \(\delta<\log\ell/(2\ell)\), using \(v_\ell(n!)\ge n/(2\ell)\) and taking a strict inequality in δ. Thus no fixed loss at \(\ell\). The remaining bad mass is arbitrarily small relative to \(\kappa_F fH\) by choosing \(\delta_{\ell,\alpha}\) small using (2), and all errors are \(o(fH)\). We conclude strictly more than \(1/\ell+\rho\) of coprime ideals norm≤H (some fixed \(\rho>0\)) have \(\chi=1\). Consequently the real sum of \(\Phi\) on norms≤H is \(\gg fH\).

Choose a fixed nonnegative smooth \(W_0\) on \([0,\infty)\) equal to 1 on [0,1] and supported in [0,1+\nu] for sufficiently small fixed \(\nu>0\). The extra coprime ideal count in \((H,(1+\nu)H]\) is \(\kappa_F fH\nu+o(fH)\) by (5). Thus \(\sum_\mathfrak a\Phi(\mathfrak a) W_0(N\mathfrak a/H)\gg fH\) still.

On the other hand by the explicit GL1 Burgess bound, [Liyang Yang, *Relative Trace Formula and Twisted L-functions: The Burgess Bound*, arXiv:2305.10719, Corollary 1.2](https://arxiv.org/pdf/2305.10719), now Compositio Math. (2026), for each of the \(\ell-1\) primitive powers,
\[
 |L(1/2+iv,\chi^j)|\ll_{F,\epsilon} (N\mathfrak f)^{3/16+\epsilon}(1+|v|)^{C_{F,\epsilon}},
\]
obtained at all critical line points by applying the central value theorem to \(\chi^j|\cdot|^{iv}\). Archimedean conductor has polynomial v growth and fixed finite-order initial type. Mellin inversion of \(W_0\), shifting to \(\Re s=1/2\) (each primitive nontrivial finite-order Hecke L-function is entire), yields \(O(H^{1/2}(N\mathfrak f)^{3/16+\epsilon})\) for each smoothed sum. Although \(W_0\) equals 1 near zero, its Mellin transform is analytic for Re s>0 and rapidly decreasing on closed positive strips by integration by parts, so contour shift works. By (1), t>3dα/8, and small fixed ε, this is \(O(H n^{-\rho'})=o(fH)\). Contradiction. This proves (4), numerical cubic exponent \(4e^{2/3}/3\approx 2.597\).

## Actual owner corollaries and trivial class

For \(D=1\), the elementary perfect-residual theorem already excludes all equations when \(\log U,\log|V|=o(n\log n)\): factor \(Z^\ell-w^\ell\), at q not 1 mod \ell and q≠\ell the cyclotomic factor has valuation \((\ell-1)\min(v_q(Z),v_q(w))\), forcing \(\log|Z-w|+(\ell-1)\log|w|\ge((\ell-2)/(\ell-1)+o(1))\log n!\), contrary to \((1/\ell+o(1))\log n!\) upper. Hence under both log-height conditions, A or B's radical bound prohibits *all* equations, not just nontrivial D.

For an actual square owner p>n, \(J=(n!+c)/p^2=aY^\ell+b\), \(a\ge1\), signed integer b, use \(m=ap²,\ U=m^{\ell-1},\ V=m^{\ell-1}(c-p²b)\ne0\). If \(\log\max(2,p,a,|b|)=o(n\log n)\), part A gives a pointwise exclusion whenever the radical of D is ≤\(n^\alpha\) as there. If the common log height is o(n), part B extends the threshold (4). If only V small linear and U huge, part B forces D=1 but the trivial-class exclusion requires its separate U condition. Both bounds are on \(R_D\), not the total height of V or even D. No arbitrary actual square cofactor is known to satisfy this shape or radical restriction.
