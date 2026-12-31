# Rough-sieved Hecke Burgess refinement: odd factorial powers up to small fractions of factorial log height

31 December 2026. Strengthens the Yang-subconvex part of the [preceding pointwise Kummer note](factorial-odd-power-small-radical-pointwise-hecke.md) by replacing sublinear log height with a small constant fraction of \(n\log n\), without sacrificing its radical exponent. The additional argument uses only elementary block Bonferroni sieve weights, fixed-field ideal counts, and the same Yang bound. No generic singleton exclusion follows.

Retain fixed odd prime \(\ell\), \(d=\ell-1\), equation
\[
 Z^\ell=U n!+V,\quad U\ge1,\quad V\ne0,\quad V=Dw^\ell,\quad D>0\ \ell\text{-power-free}.
\]
Fix \(\alpha<\frac{8}{3d}\exp(1-1/\ell)\), \(\alpha>0\). **Claim:** there exists \(\delta_{\ell,\alpha}>0\) such that for all large n, \(R_D=\operatorname{rad}(D)\le n^\alpha,\ \log|V|\le\delta_{\ell,\alpha} n\log n\) imply D=1, with arbitrary U. In particular \(\log|V|=o(n\log n)\) suffices. If U also has sub-factorial log height, the elementary perfect-class exclusion then rules out the equation altogether; the same is true for sufficiently small fixed log-height fractions of both U,V, by the explicit tradeoff in that note.

Assume D≠1 throughout. In \(F=\mathbf Q(\zeta_\ell)\), use a nontrivial Kummer character χ of \(L=F(D^{1/\ell})/F\) and its \(\ell-1\) primitive nontrivial powers. The conductor norm is \(Q_c\ll_\ell R_D^d\le C_\ell n^{d\alpha}\), as already proved; all powers have same conductor. Extend by zero at conductor primes. Their average \(\Phi\) equals 1 on coprime ideals where χ=1, −1/d on other coprime ideals, zero at noncoprime. As in the preceding local budget, for bad rational primes \(q\le n\) defined by \(v_q(n!)\le v_q(V)\),
\[
 \sum_{\rm bad}\frac{\log q}{q}\le\frac{2\log|V|}{n}\le2\delta_{\ell,\alpha}\log n.
\tag{1}
\]
Every good q≠\ell splits in L above F. We now arrange that only bad q of large rational size can appear in test ideals, so (1) supplies a small reciprocal budget even at the new height.

## 1. Elementary level-controlled rough ideal weights

Choose fixed \(\max(1,3d\alpha/8)<t<\exp(1-1/\ell)\), put H=n^t. Let \(m_0=(1-1/\ell)-\log t>0\). Choose a very small fixed \(\eta_0>0\) with \(t-\eta_0>1\); its precise smallness for the tail bound is below. Choose a positive \(\eta<\min(\eta_0/2,(t-3d\alpha/8)/2)\). Finally take a small fixed \(\tau>0\) compared with m0, and choose a sufficiently large fixed integer k0 depending on F and τ. Put \(\varepsilon_s=\eta/(4k_0+5)>0,\ Y=n^{\varepsilon_s},\ D_s=n^\eta\). Call an integral ideal rough if all its prime ideal divisors have norm >Y. Set
\[
 g=\prod_{N\mathfrak p\le Y}(1-1/N\mathfrak p)\asymp_F 1/\log Y
\]
by fixed-field prime ideal Mertens. There is no conductor restriction in this rough count.

Partition the prime ideals of norm≤Y into successive blocks with norms in \((Y^{2^{-j-1}},Y^{2^{-j}}]\), j=0,1,..., stopping at the first lower endpoint below 2. Fixed-field Mertens (and bounded small endpoint adjustment) gives \(\sum_{\mathfrak p\ {\rm in\ block}\ j}1/N\mathfrak p\le C_F\) uniformly. Set \(k_j=k_0+j\). For any ideal \(\mathfrak a\), let r_j be its number of distinct prime ideal divisors in block j. By ordinary finite inclusion-exclusion,
\[
 U_j=\sum_{h=0}^{2k_j}(-1)^h\binom{r_j}{h}\ \ge I_j=1_{r_j=0}\ \ge L_j=\sum_{h=0}^{2k_j-1}(-1)^h\binom{r_j}{h},\quad U_j\ge0,\quad U_j-L_j=\binom{r_j}{2k_j}.
\]
Define \(I=\prod_j I_j\) (rough indicator), \(\Lambda^+=\prod_j U_j\), \(\Lambda^-=\Lambda^+-\sum_j(U_j-L_j)\prod_{i\ne j}U_i\). Then \(\Lambda^+\ge I\ge\Lambda^-\): telescope the difference between products of \(U_j\) and \(I_j\), using \(U_j\ge I_j\ge0\), and bound each \(U_j-I_j\) by \(U_j-L_j\). Both \(\Lambda^\pm(\mathfrak a)\) are divisor sums of weights \(\lambda^\pm_{\mathfrak b}\) on squarefree ideals \(\mathfrak b\mid\mathfrak a\), supported on
\[
 N\mathfrak b\le \prod_j (Y^{2^{-j}})^{2k_j}\le Y^{4k_0+4}<D_s.
\]
Indeed each divisor term chooses at most \(2k_j\) primes from block j; disjoint blocks ensure upper coefficients ≤1 in absolute value and lower coefficients ≤1+#blocks=O(\log\log n).

The main sums of these weights against \(1/N\mathfrak b\) are controlled as follows. Under the formal independent Bernoulli model where inclusion of each prime has probability \(1/N\mathfrak p\), expectation of the rough indicator is exactly g, and expectation of each weight divisor sum equals its sum against \(1/N\mathfrak b\). Each block survival probability \(g_j=\prod_{\mathfrak p\ {\rm in}\ j}(1-1/N\mathfrak p)\ge \exp(-2C_F)\), since all probabilities≤1/2. Its expected error \(e_j=\mathbf E(U_j-L_j)\) is at most \(C_F^{2k_j}/(2k_j)!\) by the elementary symmetric sum bound. Thus \(\sum_j e_j/g_j\le\tau\) by choosing k0 sufficiently large, regardless of number of blocks. Block independence yields
\[
 0\le\sum_{\mathfrak b}\lambda^+_{\mathfrak b}/N\mathfrak b-g\le g(e^\tau-1),\qquad
 0\le\sum_{\mathfrak b}(\lambda^+_{\mathfrak b}-\lambda^-_{\mathfrak b})/N\mathfrak b\le g e^\tau\tau.
\tag{2}
\]
This is a deterministic finite identity/bound for weights, not a probabilistic assumption about ideals.

For fixed F let \(A_F(M)=\kappa_F M+O_F(M^{1-1/d})\), M≥1, the standard ideal-counting estimate. Summing the divisor weights via this estimate gives, uniformly M≥1,
\[
 A_{\rm rough}(M)=\kappa_F gM(1+O(\tau))+O_F((1+\log\log n)M^{1-1/d}D_s^{1/d}),
\tag{3}
\]
where the first \(O(\tau)\) is a two-sided bound. For terms \(N\mathfrak b>M\) the missing main term \(M/N\mathfrak b\) is also at most \((M/N\mathfrak b)^{1-1/d}\), so no invalid use of count below 1. The error sum follows \(\sum_{N\mathfrak b\le D_s}(N\mathfrak b)^{-1+1/d}\ll_F D_s^{1/d}\) by partial summation. In particular the error is \(o(gM)\) uniformly M≥\(n^{\eta_0}\). The same proof with the nonnegative gap \(\Lambda^+-\Lambda^-\) and (2) bounds its sum over norms≤M by
\[
 \kappa_F gM e^\tau\tau+O_F((1+\log\log n) M^{1-1/d}D_s^{1/d}).
\tag{4}
\]

## 2. A positive proportion of rough ideals have χ=1

We count rough ideals norm≤H; (3) gives \((1+O(\tau)+o(1))\kappa_F gH\). Discard those with a prime ideal norm >n, by a union bound (uniqueness of factors not needed). For \(n<N\mathfrak p\le H/n^{\eta_0}\), complementary ideals have norm≤H/N\mathfrak p and must be rough. By (3) the discarded count is at most
\[
 \kappa_F gH(1+O(\tau))\sum_{n<N\mathfrak p\le H/n^{\eta_0}}\frac1{N\mathfrak p}
 +O_F((1+\log\log n)H^{1-1/d}D_s^{1/d}(H/n^{\eta_0})^{1/d})
 =\kappa_F gH((1+O(\tau))\log(t-\eta_0)+o(1)).
\]
For the last step use the prime ideal theorem/Mertens and \(\eta<\eta_0\). For \(N\mathfrak p>H/n^{\eta_0}\), swap order and use PNT at H/N\mathfrak a≥\(n^{t-\eta_0}\) for rough complementary ideals norm≤\(n^{\eta_0}\). Their harmonic sum is bounded by the Euler product
\[
 \sum_{\substack{N\mathfrak a\le n^{\eta_0}\\\mathfrak a\ {\rm rough}}}1/N\mathfrak a
 \le \prod_{Y<N\mathfrak p\le n^{\eta_0}}(1-1/N\mathfrak p)^{-1}
 \ll_F\frac{\eta_0}{\varepsilon_s}\ll_F g\,\eta_0\log n.
\]
Thus tail count \(\ll_F gH\,\eta_0/(t-\eta_0)\), with constants independent of ε_s and η0 (once fixed and n sufficiently large). Choose η0 initially sufficiently small relative to m0 and this field constant that the tail is \(<\kappa_F gH\,m_0/10\). Then choose τ sufficiently small that moderate loss adds less than \(m_0/10\) beyond \(\kappa_F gH\log t\). This ordering is compatible with the earlier parameter choices.

Next discard rough ideals of norm≤H with some prime ideal of norm≤n over bad rational q. Such a prime ideal has norm>Y by roughness, and thus \(q>Y^{1/d}\). In particular all prime ideals above the fixed \ell are already removed for large n. From (1),
\[
 \sum_{\substack{\mathfrak p|q,\ q\ {\rm bad}\\Y<N\mathfrak p\le n}}\frac1{N\mathfrak p}
 \le d\sum_{q>Y^{1/d},\ q\ {\rm bad}}\frac1q
 \le \frac{2d^2\delta_{\ell,\alpha}}{\varepsilon_s}.
\]
The rough complementary ideal count again uses (3); since H/N\mathfrak p≥\(n^{t-1}>n^{\eta_0}\), union error is \(O((1+\log\log n)H^{1-1/d}D_s^{1/d}n^{1/d})=o(gH)\), as \(\eta<t-1\). Choose \(\delta_{\ell,\alpha}>0\) sufficiently small depending on ε_s and m0 so that this discarded main mass is \(<\kappa_F gH\,m_0/10\). This is possible because all other parameters are fixed first.

Remaining rough ideals have every prime ideal over a good rational q≠\ell and hence χ=1, unramified automatically. Their number exceeds \(\kappa_F gH(1/\ell+\rho)\) for some fixed \(\rho>0\) depending on m0 after τ sufficiently small. Since total rough count is at most \(\kappa_F gH(1+O(\tau)+o(1))\), and on any other ideal \(\Phi\ge-1/d\) (even at conductor primes), we obtain
\[
 \sum_{N\mathfrak a\le H} I(\mathfrak a)\Phi(\mathfrak a)\gg_{\ell,\alpha}gH.
\tag{5}
\]

## 3. Weighted Hecke contradiction

Use fixed smooth \(W_0\) on \([0,\infty)\), valued in [0,1], exactly 1 on [0,1], zero past 1+ν for sufficiently small fixed ν>0. By (3) the rough count added in \((H,(1+\nu)H]\) is \(O_F(gH(\nu+\tau))+o(gH)\). Choosing τ and ν small enough relative to the positivity constant in (5), its smoothed version still has lower bound \(c_0 gH\) with c0>0 determined by fixed \ell,\alpha,t. Replacing I by \(\Lambda^+\) changes this weighted character sum by at most
\[
 \sum_{N\mathfrak a\le(1+\nu)H}(\Lambda^+-\Lambda^-)(\mathfrak a)
 \ll_F\tau gH+o(gH)
\]
using nonnegative gap, \(|\Phi|\le1\), and (4). Take τ sufficiently small initially, so the smoothed character sum with \(\Lambda^+\) has real part \(\gg gH\).

But expand the divisor sum \(\Lambda^+\) and each primitive power character. Multiplicativity (including zero on conductor-prime ideals) gives sums of the form
\[
 \chi^j(\mathfrak b)\sum_\mathfrak m \chi^j(\mathfrak m)W_0(N\mathfrak m/(H/N\mathfrak b)),\qquad N\mathfrak b\le D_s.
\]
By Yang, *Relative Trace Formula and Twisted L-functions: The Burgess Bound*, [arXiv:2305.10719, Cor.1.2](https://arxiv.org/pdf/2305.10719), published Compositio Math. 2026, the primitive Hecke critical-line bound is \(O_{F,\epsilon'}(Q_c^{3/16+\epsilon'}(1+|v|)^{C})\). Mellin inversion and shifting to 1/2 for the entire nontrivial Hecke L-function, with rapid decay of fixed \(W_0\)'s Mellin transform on positive strips, bounds each inner sum by \(O((H/N\mathfrak b)^{1/2}Q_c^{3/16+\epsilon'})\). Since \(|\lambda^+_\mathfrak b|\le1\), the total absolute value is
\[
 \ll H^{1/2}Q_c^{3/16+\epsilon'}\sum_{N\mathfrak b\le D_s}(N\mathfrak b)^{-1/2}
 \ll_F H^{1/2}n^{d\alpha(3/16+\epsilon')}D_s^{1/2}
 =O(H n^{-\epsilon''})
\]
for \(\epsilon''>0\), by choice \(\eta<t-3d\alpha/8\) and sufficiently small \(\epsilon'>0\). This is \(o(gH)\), contradiction.

Thus the identical radical exponent of the preceding Yang cutoff extends from sublinear \(\log|V|\) to \(\log|V|\le\delta_{\ell,\alpha}n\log n\) and hence all \(o(n\log n)\). The local prime \(\ell\) needs no separate Hensel step because rough sieve deletes it. Neither moving conductors nor moving bad-prime sets enter the sieve weights; their only effects are the analytic conductor bound and deterministic reciprocal budget above.

For actual square owner p>n with \(J=aY^\ell+b\) as before, take \(U=(ap²)^{\ell-1}, V=U(c-p²b)\). If \(\log\max(2,p,a,|b|)=o(n\log n)\), then U,V have these log heights, so part above forces \(D=1\) under the radical bound, and elementary perfect-class contradiction rules out the owner. Also holds for log heights ≤a sufficiently small fixed fraction of \(n\log n\) (choose constant to satisfy the theorem and perfect-class linear tradeoff simultaneously). In cubic case the threshold is \(4 e^{2/3}/3\approx2.597\). This is pointwise for every large n, not a density estimate. No proof that unrestricted actual cofactors satisfy this shape or radical restriction.
