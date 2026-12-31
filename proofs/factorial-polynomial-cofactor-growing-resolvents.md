# Slowly growing abelian resolvents for polynomial factorial split screening

31 December 2026. Extends fixed-resolvent polynomial theorem to genuinely growing abelian base fields with polylogarithmic discriminant, using only uniform convexity rather than claiming unverified uniformity of Yang's sharper subconvex constants. Same local resultant/derangement hypotheses and actual polynomial cofactor scope.

Fix a degree bound h, constant C>0, and prime ℓ. In notation of the preceding polynomial split theorem, allow \(F_n=L^H\) to vary among abelian extensions of Q with \([F_n:\mathbf Q]\le h\), \(D_{F_n}=|\operatorname{disc}(F_n)|\le(\log n)^C\), and a cyclic degree-ℓ subextension \(L_0/F_n\) with conductor norm \(Q_c\). Assume each good rational q≤n splits completely in \(L_0/F_n\) as given by that theorem's resultant Hensel and subgroup/quotient condition. If
\[
 Q_c\le n^A,\quad A<2 t_\ell,\qquad
 \log M+\log R_g\le\delta_{h,C,\ell,A} n\log n,
\]
then no such factorial equation exists at sufficiently large n, for sufficiently small fixed positive δ. Here \(t_\ell\) satisfies Dickman \(\rho(t_\ell)=1/\ell\); the log-union-bound version needs only \(A<2e^{1-1/\ell}\). All constants uniform in these varying abelian fields. In particular irreducible cubic cofactor polynomials may have slowly growing quadratic resolvents rather than a fixed squareclass menu; cutoff on cyclic cubic conductor is \(A<2e^{2/3}\approx3.8954\). Prime-degree affine resolvents are abelian automatically, so same result applies to them. No claim for general growing nonabelian base fields.

## Uniform counting inputs

**Prime ideals.** By Kronecker–Weber and conductor-discriminant, the abelian field F has rational conductor m≤D_F. Outside m, a rational prime splits completely iff its residue modulo m belongs to the kernel subgroup of index d=[F:Q]. For each fixed ε>0 and x≥\(n^\epsilon\) up to a fixed power of n, ordinary Siegel–Walfisz applies uniformly since \(m\le(\log n)^C\ll_\epsilon(\log x)^C\). Summing over splitting classes gives \(\operatorname{Li}(x)/d+o(x/\log x)\) uniformly; choose the SW log saving large enough to absorb the at most polylogarithmically many classes. Each split rational prime yields d degree-one prime ideals. All other prime ideals are of degree≥2 or over the bounded number of ramified primes, contributing \(O_h(\sqrt x+\log D_F)\). Consequently
\[
 \pi_F(x)=(1+o(1))x/\log x
\tag{1}
\]
uniformly on such ranges. Partial summation gives the required uniform prime reciprocal measure between fixed powers of n; in particular \(\sum_{n^u<N\mathfrak p\le n^v}1/N\mathfrak p=\log(v/u)+o(1)\), fixed \(0<u<v\).

**Uniform ordinary ideal count.** For bounded degree d one has constants \(B_h>0,\theta_h>0\), depending only on h, such that
\[
 A_F(x)=\kappa_F x+O_h(D_F^{B_h}x^{1-\theta_h})\quad(x\ge1),\qquad
 \kappa_F=\operatorname{Res}_{s=1}\zeta_F(s).
\tag{2}
\]
A short derivation suffices: uniform fixed-degree convexity from the Euler product bound by \(\zeta(\sigma)^d\) in \(\sigma>1\), functional equation and Phragmén–Lindelöf gives \(|\zeta_F(1/2+iv)|\ll_{h,\epsilon}D_F^{1/4+\epsilon}(1+|v|)^{h/4+\epsilon}\) and a polynomial-in-D_F bound for \((s-1)\zeta_F(s)\) on a fixed circle around1, hence \(\kappa_F\ll_h D_F^{B_h}\). Smooth upper/lower approximations to \(1_{[0,1]}\) with transition width \(w=x^{-\nu}\) have Mellin transforms \(O_{k,h}(w^{-k}(1+|v|)^{-k})\) on fixed positive strips, by integration by parts (constant behavior near zero harmless). Choose fixed \(k>h/4+3\), shift Mellin integral to 1/2, extracting residue \(\kappa_F x(1+O(w))\), and bound remainder \(O_h(D_F^{B_h}x^{1/2}w^{-k})\). Taking \(\nu=1/(4k)\) produces uniform power saving in both errors, proving (2). For x in bounded initial range constants can be increased. Also the ideal coefficient at rational n is ≤ the h-fold divisor function, by comparing Euler factors \(\prod_{\mathfrak p|q}(1-q^{-f_\mathfrak p s})^{-1}\) coefficientwise with \((1-q^{-s})^{-h}\). Thus \(\sum_{N\mathfrak b\le D_s}(N\mathfrak b)^{-1+\theta_h}\ll_h D_s^{\theta_h}(\log(2D_s))^{h-1}\). These inputs replace any field-dependent ideal counting constants.

## Uniform rough sieve and smooth density

Choose fixed \(t>\max(1,A/2)\) with \(\rho(t)>1/\ell\), \(H_1=n^t\). As in prior rough-sieved note, use log-halving prime-ideal blocks and Bonferroni upper/lower weights with error parameter τ. The required reciprocal block mass is uniformly bounded in h, even in blocks extending below \(n^\epsilon\): degree-one prime ideals contribute at most h times the ordinary rational prime reciprocal mass on a log-halving block, and degree≥2 prime powers have total reciprocal mass \(O_h(1)\) over all rational primes. Hence k0 can be fixed solely by h,τ. Choose \(0<\eta_0<t-1\) very small, let \(\eta=\eta_0/2\) (decrease η0 also to ensure \(\eta<t-A/2\)), \(\varepsilon_s=\eta/(4k_0+5)\), \(Y=n^{\varepsilon_s},D_s=n^\eta\). The same deterministic weights have norm support≤D_s, |upper coeff|≤1, lower coeff \(O(1+\log\log n)\), main weight sums relative error O(τ) against \(g=\prod_{N\mathfrak p\le Y}(1-1/N\mathfrak p)\). By (2),
\[
 A_{\rm rough}(M)=\kappa_F g M(1+O(\tau))+O_h(n^{o(1)}M^{1-\theta_h}D_s^{\theta_h}).
\tag{3}
\]
The n^{o(1)} absorbs D_F^{B_h} and logarithmic factors. The summed upper-minus-lower weight error has analogous main ≤\(O(\tau)\kappa_F gM\) plus same remainder.

We need a uniform lower bound on \(\kappa_F g\), without assuming a uniform absolute Mertens constant. At \(M_0=n^{\eta_0}\), every prime ideal of norm between Y and \(M_0\) is rough; by (1) there are \((1+o)M_0/(\eta_0\log n)\) such. Apply upper bound (3) whose error is \(o(M_0/\log n)\). This yields
\[
 \kappa_F g\gg_h 1/(\eta_0\log n)
\tag{4}
\]
uniformly; the implied constant is independent of small fixed η0 and eps_s once n large (choose τ small fixed). Consequently (3)'s remainder is \(o(\kappa_F gM)\) uniformly \(M\ge n^{\eta_0}\).

For the rough smooth count, the prior bounded inclusion-exclusion over distinct prime ideals >n applies. Moderate k-products up to \(H_1/n^{\eta_0}\) give the same simplex integrals \(I_k(t-\eta_0)/k!\), by (1), repeated-prime diagonal negligible, errors controlled using (3) and \(\eta<\eta_0\). For tail products use the same swap of one large prime and rough complement norm≤\(n^{\eta_0}\). Uniform PNT from Y upward gives harmonic Euler product bound
\[
 \sum_{\substack{N\mathfrak a\le n^{\eta_0}\\\mathfrak a\ {\rm rough}}}1/N\mathfrak a
 \le \prod_{Y<N\mathfrak p\le n^{\eta_0}}(1-1/N\mathfrak p)^{-1}
 \ll_h \eta_0/\varepsilon_s,
\]
since the logarithm is \(\log(\eta_0/\varepsilon_s)+o(1)\), and the higher power terms \(O_h(1/Y^{1/h})\) are negligible. This counts uniformly despite growing F. Tail k-product count is therefore \(O_{h,t}(H_1\eta_0/(\varepsilon_s\log n))\), using the last prime bound \(O(H_1/(B'N\mathfrak a\log n))\) and bounded reciprocal sums of the other prime factors. Dividing by \(\kappa_F gH_1\) using (4) gives \(O_{h,t}(\eta_0^2/\varepsilon_s)=O_{h,t,k_0}(\eta_0)\), since \(\varepsilon_s=\eta_0/(2(4k_0+5))\). Choose k0 first, then η0 so small that all these tail errors are below a prescribed fraction of the strict Dickman margin. Thus
\[
 \#\{\text{rough ideals norm≤}H_1\text{, all prime norms≤}n\}
 =\kappa_F gH_1\big(\rho(t)+O_{h,t}(\tau)+O_{h,t,k_0}(\eta_0)+o(1)\big).
\]
The simple log-union-bound alternative is the k=1 upper bound on nonsmooth ideals.

For bad rational q, any remaining prime ideal over q has norm>Y and hence \(q>Y^{1/h}\). The resultant local weighted budget gives \(\sum_{\rm bad}\log q/q\ll\delta\log n\), so the reciprocal mass of prime ideals over bad q with norm≤n is \(O_h(\delta/\varepsilon_s)\). Their rough multiples have complementary length ≥\(n^{t-1}\ge n^{\eta_0}\); sum (3), with remainder \(o(\kappa_F gH_1)\) by \(\eta<t-1\) and (4). Choose δ small after eps_s. Thus a positive margin more than 1/ℓ of rough ideals has \(\chi=1\) for the relative cyclic character, as before. Its average over nontrivial powers gives real sum ≫\(\kappa_F gH_1\), still after smoothing and replacing the rough indicator by its upper sieve weight (gap error \(O(\tau)\kappa_F gH_1+o\)).

## Uniform convexity conclusion

Uniform fixed-degree convexity for a primitive finite-order Hecke character follows from its functional equation and Euler product in \(\Re s>1\), with analytic conductor \(D_F Q_c(1+|v|)^{O(h)}\):
\[
 |L(1/2+iv,\chi^j)|\ll_{h,\epsilon'}(D_F Q_c)^{1/4+\epsilon'}(1+|v|)^{C_h}.
\]
Unlike Yang's sharper exponent, no polynomial dependence of subconvex constants has to be assumed. Since \(D_F\le(\log n)^C\), its contribution is \(n^{o(1)}\). All nontrivial powers have same conductor. The smoothed Hecke divisor expansion has upper bound
\[
 \ll_h H_1^{1/2} Q_c^{1/4+\epsilon'}n^{o(1)}
  \sum_{N\mathfrak b\le D_s}(N\mathfrak b)^{-1/2}
 \ll_h H_1^{1/2}n^{A(1/4+\epsilon')+o(1)}D_s^{1/2}
 =O(H_1 n^{-\epsilon''})
\]
by \(t>A/2+\eta\) and small epsilon'. The last sum is \(D_s^{1/2}n^{o(1)}\) by the coefficient divisor bound above. This contradicts the lower bound by (4). Hence the stated growing abelian resolvent extension is unconditional.

Yang's arXiv:2305.10719 Remark 1.5 indicates polynomial dependence in \(D_F\) of his sharper constants; if one uses a version uniform for fixed degree with that explicit dependence, the same proof instead yields \(A<8t_\ell/3\) for polylog discriminant fields. The present definite claim deliberately uses only standard uniform convexity and \(A<2t_\ell\) to avoid resting on a possibly incompletely stated uniform subconvex dependence. No assertion for arbitrary polynomial-growth discriminants (where uniform PNT requires more input), nor for general actual owners with no controlled resolvent.


## General bounded-degree polylogarithmic resolvents (abelian assumption removable)

The only use of F/Q abelian in the preceding proof was the uniform PNT (1). It can also be obtained for arbitrary number fields F of bounded degree and \(D_F\le(\log n)^C\), as follows; all other uniform counting and convexity inputs were already valid without abelianity.

Let \(N/\mathbf Q\) be the normal closure of F. Its degree is bounded by h!, and the discriminant satisfies \(D_N\le D_F^{O_h(1)}\), by repeatedly applying the standard compositum discriminant bound \(D_{KL}\le D_K^{[L:\mathbf Q]}D_L^{[K:\mathbf Q]}\) to at most h conjugate fields. Thus \(D_N\le(\log n)^{C'}\) with fixed C'.

Apply [Lagarias–Odlyzko, *Effective versions of the Chebotarev density theorem*, unconditional Theorem 1.3](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf) to \(N/\mathbf Q\). For x≥\(n^\epsilon\) with fixed ε>0, the hypothesis \(\log x\gg [N:\mathbf Q](\log D_N)^2\) holds uniformly. For each conjugacy class C of the normal-closure group, the count of rational primes with Frobenius C equals \((|C|/|G|)\operatorname{Li}(x)\) plus possible exceptional-zero term \(O(\operatorname{Li}(x^\beta))\) and \(O_h(xe^{-c_h\sqrt{\log x}})\). The exceptional real simple zero, if it satisfies Stark's near-one range \(1-\beta<1/(4\log D_N)\), comes from a quadratic subfield of N by [H. M. Stark, *Some Effective Cases of the Brauer–Siegel Theorem*, Invent. Math. 23 (1974), 135–152, Theorem 3 and its normal-field consequence](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0023/PPN356556735_0023.pdf). Its discriminant is at most \(D_N\), by tower discriminants; Siegel's bound for the primitive quadratic Dirichlet exceptional zero therefore gives \(1-\beta\gg_{\zeta}D_N^{-\zeta}\) for any fixed \(\zeta>0\). Choose \(\zeta<1/(2C')\); then \((1-\beta)\log x\gg(\log n)^{1/2}\), so the exceptional term is \(o(x/\log x)\) uniformly (ineffective constants allowed). If an exceptional zero lies outside that near-one range, its known distance \(1-\beta\ge1/(4\log D_N)\) gives this negligibility directly.

For q unramified in N, the number of degree-one prime ideals of F above q equals the number of fixed points of its Frobenius on the transitive coset action of \(G=\operatorname{Gal}(N/\mathbf Q)\) on embeddings of F into N. Sum the uniform class counts weighted by this number (bounded by h). The average number of fixed points is 1 by Burnside orbit counting. Thus the degree-one prime ideal count is \(\operatorname{Li}(x)+o(x/\log x)\) uniformly. Higher-degree prime ideals contribute \(O_h(\sqrt x)\), and ramified primes \(O_h(\log D_N)\), hence PNT (1) holds for arbitrary bounded-degree polylog-discriminant F, on every fixed-power range \(x\ge n^\epsilon\) as needed. The rough sieve/counting proof and uniform convexity bound therefore carry over without change.

Accordingly the theorem's definite cutoff \(A<2t_\ell\) holds for any family of base fields F with \([F:\mathbf Q]\le h\) and \(D_F\le(\log n)^C\), not just abelian F. This includes all FKS derangement subgroup choices whose moving fixed fields meet this discriminant cap. Constants can be ineffective because of Siegel. It still does not cover arbitrary polynomial-sized growing base discriminants or arbitrary actual owners.


## Small polynomial discriminant growth without quadratic subfields

A further unconditional extension applies when F has **no quadratic subfield** (in particular any odd-degree resolvent), permitting a small fixed power of n rather than merely log n in its discriminant. Fix h, ℓ, and \(A<2t_\ell\). There exist \(\kappa,\delta>0\) depending only on these fixed parameters such that the same polynomial split theorem excludes the equations with \(Q_c\le n^A,\ [F:\mathbf Q]\le h,\ D_F\le n^\kappa,\ \log M+\log R_g\le\delta n\log n\), provided F contains no quadratic subfield. The log-union-bound version again uses \(A<2e^{1-1/\ell}\). This includes growing odd-order affine complement fields; it does not include arbitrary growing quadratic resolvents.

Replace the uniform asymptotic PNT by an arbitrarily accurate fixed-tolerance PNT at all x≥\(n^{\varepsilon_s}\), where ε_s is the rough cutoff exponent already fixed by the parameter choices. In [Thorner–Zaman, *A unified and improved Chebotarev density theorem*, arXiv:1803.02823, Theorem 1.1](https://arxiv.org/pdf/1803.02823) take the trivial Galois extension \(F/F\); this counts all F-prime ideals. For \(x\ge(D_F d^d)^{c_2}\) the count is
\[
 (\operatorname{Li}(x)-\operatorname{Li}(x^{\beta_1}))
 \left(1+O\left(e^{-c_3\log x/\log(D_Fd^d)}
               +e^{-\sqrt{c_3\log x/d}}\right)\right),
\]
where the exceptional-zero term is omitted if absent, d=[F:Q], and constants absolute. F=Q is handled by classical PNT. Stark's Lemmas 8 and 10 in *Some Effective Cases of the Brauer-Siegel Theorem*, Invent. Math. 23 (1974), p.145, states that a real zero of \(\zeta_F(s)\) in \(1-1/(4d!\log D_F)\le\beta<1\) forces a quadratic subfield of F whose zeta vanishes there (for normal fields the constant is sharper). Our no-quadratic-subfield hypothesis therefore ensures \(1-\beta_1\gg_h1/\log D_F\) if the exceptional term occurs at all. For β1≥1/2 its relative size is \(O(x^{\beta_1-1})\) on these ranges, and for lower β1 it is negligible. Choose \(\kappa\ll_{h,\varepsilon_s,\tau}1\) sufficiently small after all sieve parameters are fixed. Then \(D_F\le n^\kappa\) ensures the stated x-threshold and makes the first exponential error and exceptional relative term arbitrarily small compared to any prescribed tolerance \(\tau_1>0\). Thus
\[
 \pi_F(x)=(1+O(\tau_1)+o(1))x/\log x
\tag{5}
\]
uniformly for all \(x\ge n^{\varepsilon_s}\) up to any fixed power of n, with the fixed error coefficient as small as desired. The second exponential term tends to zero. No ineffective uniform zero-free assumption is needed here.

The rest of the preceding convexity proof tolerates this fixed-error PNT. More explicitly:
* The prime count lower bound at \(M_0=n^{\eta_0}\), used to show \(\kappa_F g\gg1/(\eta_0\log n)\), still holds with any sufficiently small fixed \(\tau_1\).
* For reciprocal prime measures on fixed ranges \([n^u,n^v]\subseteq[n^{\varepsilon_s},n^t]\), partial summation of (5) gives \(\log(v/u)+O(\tau_1\log(v/u))+o(1)\); endpoint errors \(O(\tau_1/\log n)\) are harmless. The bounded simplex integrals in the Dickman computation therefore retain their values up to an arbitrarily small fixed error by choosing a fine fixed rectangular mesh, then \(\tau_1\) sufficiently small. Boundary slabs have arbitrarily small limiting measure; repeated-prime diagonals still negligible. The simpler log-union-bound variant follows directly.
* The rough harmonic tail bound via Euler product for \(Y<N\mathfrak p\le M_0\) becomes \(O_{h,k_0,\tau_1}((\eta_0/\varepsilon_s)^{1+O(\tau_1)})=O_{h,k_0,\tau_1}(1)\), since \(\varepsilon_s=\eta_0/(2(4k_0+5))\). Its ratio to \(\kappa_F gH\) is \(O_{h,k_0,\tau_1}(\eta_0)\); choose η0 initially small with τ1 bounded above by a small fixed tolerance, and then κ sufficiently small to enforce that tolerance. No circular parameter dependency: k0 chosen for combinatorial τ, then η0,η,epsilon_s and prime tolerance τ1, finally κ,δ.
* Uniform ideal count (2) now costs \(D_F^{B_h}\le n^{\kappa B_h}\) instead of \(n^{o(1)}\). Choose \(\kappa B_h<\theta_h(\eta_0-\eta)/2\); then all moderate-product and bad-prime counting remainders are still polynomially negligible even relative to the lower bound \(\kappa_F g\gg1/(\eta_0\log n)\). Smoothed weight gaps likewise.
* Uniform convexity now has additional conductor factor \(D_F^{1/4+\epsilon'}\le n^{\kappa(1/4+\epsilon')}\). Choose κ still smaller so \(t>A/2+\eta+\kappa/2\) with fixed slack; then the final character sum is still \(o(\kappa_F gH)\), for sufficiently small ε'.

All choices are consistent since the original strict margin \(t>A/2\) and \(\rho(t)>1/\ell\) is positive. This proves the extension. Actual affine-prime cofactor fields F of odd complement degree are an immediate subclass (e.g. ℓ≥7 with odd nontrivial complement possible). For fields that do contain a quadratic subfield, a nearby exceptional zero may destroy this fixed-tolerance PNT at polynomial scale, and we do not claim this extension there. The previous polylogarithmic discriminant result remains valid for all bounded-degree F.
