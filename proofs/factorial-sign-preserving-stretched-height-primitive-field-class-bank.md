# Sign-preserving transform banks extend full field, primitive unit and class-rank results beyond polynomial owner heights

31 December 2026. This is a simpler and quantitatively broader source for the entire previous smooth-summand projection/cofactor/defect-class bank. It does not need Balog's additive theorem because we preserve, rather than alternate, the fixed shift sign. Fix c nonzero, s=sgn(c), F=n!/|c|, and any actual p>n with p²|F+s. Fix constants
\[
                  0<a<1/3,\qquad a<b<(1-a)/2,
\]
and suppose \(p\le\exp(n^a)\). Put \(x=p²\), \(d=2x+1\), \(t=d²\), \(M=\lfloor n^b\rfloor\). For every 0≤m≤M use the sign-preserving actual source
\[
       F_m=Fd^{2m},\quad y_m=(F_m+s)/x,\quad
       L_{m,\sigma}=y_m+\sigma x,\quad
       \tau=\sigma s,\quad
       \Delta_{m,\sigma}=L_{m,\sigma}²-4\tau,\quad
       \lambda_{m,\sigma}=(L+\sqrt\Delta)/2=\varepsilon_{m,\sigma}^{k_{m,\sigma}}.
\]
Then all y_m positive integral n-rough, F_m integral divisible by every q≤n. Uniformly every original actual owner in this stretched-exponential range forces:
* FULL independent \(2(M+1)\) projection squareclasses Δ, and joint rank ≥\(3(M+1)-1\) after including all cofactor squareclasses y_m (full joint rank if s=-1).
* All but \(O_{a,b,c}(n^a\log n(\log\log n)^2)=o(M)\) projection units are full maximal-field fundamental units, pointwise, for both original signs.
* The compositum of the projection fields splits completely at every rational q≤n^γ for any fixed \(a<γ<1-a\), and at all but O(n^a/log n) primes≤n. Rank on prime coordinates >n of the joint family is ≥\(3(M+1)-1-O(n^a/\log n)\), thus forcing ≫M distinct actual large primes with odd valuation in this bank (not necessarily original F+s).
* If an odd prime r divides one original multiplier k_{0,σ}, the previous unramified class-bank result holds here with \(L=2(M+1)-o(M)\) primitive fields: an unramified elementary abelian r-extension of degree r^L over their full multiquadratic-cyclotomic compositum, split above q≤n, and distinct cyclic imaginary degree r−1 companions with r|class number.

These are actual necessary structures. No arbitrary singleton exclusion. For EVERY fixed polynomial bound p≤n^C with arbitrary C>1, choose a arbitrarily small positive; one can instead directly let M=n^b for any b<1/2, retaining the prior O_C(polylog²) primitive exceptions and O_C(1) small-prime rank loss. This strictly extends the old Balog-dependent height 9√e/4 without any restriction on fixed sign.

## 1. Source and size conditions

d≡1 mod p², hence \(F_m+s≡F+s≡0\pmod{p²}\); y_m integral. All F_m positive with full small-prime support, so y_m≡s/x mod q is unit at every q≤n. No valuation subtraction at any prime: \(v_q F_m≥v_q F\). Uniform
\[
 M^2\log d=O(n^{2b+a})=o(n),\quad
 \log F_m=\log F+2m\log d=(1+o(1))n\log n,\quad v_2 F_m\gg n.
\]
Thus projection fields real, nontrivial and traces huge, units genuine integral norm±1. By the exact norm identity \(N(\lambda_{m,\sigma}-\sigma x)=-\sigma F_m\) and Bugeaud–Laurent estimate proved in previous consolidated bank (§2), which used only these arch size/2-adic depth hypotheses, all \(k_{m,\sigma}\ll \log p\log n(\log\log n)^2\ll n^a\log n(\log\log n)^2=o(M)\). In particular every potential odd prime r divisor is ≤that bound, not necessarily polylogarithmic. The original unit bound also applies to m=0.

## 2. Independent full field and joint ranks

At variable X=F, normalized projection polynomial roots
\[
       (-s-\sigma x²\pm2x\sqrt{\tau})d^{-2m}
\]
and cofactor polynomial roots \(-s d^{-2m}\) are all pairwise distinct, across the entire bank. For negative-norm projection, roots nonreal, fixed conjugate pair scaled by distinct positive factors d^{-2m}; they cannot overlap each other or real roots. For positive norm σ=s, real root magnitudes \((x+1)^2d^{-2m},(x-1)^2d^{-2m}\), sign −s. Cofactor root magnitude \(d^{-2m}\). For two different m the scaling ratio is a nontrivial power of \(d²>(x+1)^2\); ratios of any of the three positive magnitudes \(1,(x-1)^2,(x+1)^2\) lie within \([(x+1)^{-2},(x+1)^2]\), so cannot equal that power. At same m the three magnitudes differ. Thus every nonempty mixed subset polynomial product nonsquare.

All root numerators Gaussian integral over common denominator \(Q=d^{2M}\), moduli≤\(H=\exp(O((M+1)\log d))\), and leading coefficients are already rational squares (cofactor leading d^{2m}/p², projection leading d^{4m}/p^4). Every projection-only subset has even polynomial degree, and every mixed subset with an even cofactor count has even degree. For each such subset normalize by rational square leading coefficient, obtaining monic nonsquare P(X) degree2k, k=O(M), rational leading square root of height exp(O(k(M+1)logd)). Apply the exact Laurent square-root argument previously proved (§3): polynomial part of sqrt P has denominator dividing (4Q)^k and coefficients bounded \(\exp(O(k(M+1)\log d))\); tail at X=F at most exp(O(k(M+1)logd))/F, nonzero because residual P−S² nonsquare has all roots bounded exp(O(k(M+1)logd)). The proof is elementary via product (1−ζ/X)^{1/2}, binomial dyadic denominators and Cauchy at 1/(2H). Its required height condition holds here since k(M+1)logd=O(M²logd)=o(log F). Multiplying back rational leading root gives an approximation to any supposed integral square root with nonzero gap less than reciprocal denominator, contradiction. Hence all projection classes independent, and all mixed relations if nonzero must use an odd number of cofactor positions. Linear parity of cofactor count injects relation space into F₂, giving joint rank≥3(M+1)−1. For s=-1, q=3 splitting of projection fields proved below and y_m≡−1/x mod3 additionally exclude every odd cofactor count, so full joint rank.

## 3. Pointwise primitive units on all but o(M) indices despite growing odd defect primes

For fixed σ, suppose distinct m,j have an odd r|k_{m,σ}, r|k_{j,σ}. Put \(\mu_i=\varepsilon_{i,\sigma}^{k_{i,\sigma}/r}\) for i=m,j and \(T_i=\operatorname{Tr}\mu_i\in\mathbf Z\); both norms τ. They are distinct: projection traces \(y_i+\sigma x\) distinct since F_i strictly increases, and μ trace determines positive μ>1 of fixed norm, hence λ=μ^r. Their difference satisfies
\[
        0<|T_m-T_j|\le\exp((1/3+o(1))n\log n)
\]
uniformly, r≥3.

Choose fixed β with a<β<1/3. For n^β<q≤n, q≠r, q not≡1 modr, q∤x²−τ, both λ polynomials reduce modulo q^v to same pair roots σx, s/x, where \(v=\min(v_qF_m,v_qF_j)\ge\lfloor n/q\rfloor\) (fixed |c| absent eventually). Roots distinct modq by collision exclusion, Hensel identifies both embeddings into Q_q modulo q^v. Exponent r automorphism of (Z/q^v)^× yields same unordered pair of μ roots, hence \(T_m≡T_j\bmod q^v\).

We need reciprocal prime mass uniformly in all potential r (now as large as n^a polylogs). For r≤log⁴ n, use Siegel–Walfisz in q≥n^β with fixed logarithmic exponent >4: partial summation gives weighted reciprocal mass in excluded progression q≡1 modr equal \(\frac{1}{r-1}(1-\beta)\log n+o(\log n)\) uniformly; for r>log⁴n, elementary integer AP count alone bounds excluded mass by
\[
 \sum_{n^\beta<q≤n,\ q\equiv1\bmod r}\frac{\log q}{q}
 \le\log n\left(\frac1{n^\beta}+\frac{1}{r}\log(n/n^\beta)+\frac1r\right)=o(1).
\]
Indeed the sum over all integers in a residue progression with step r in that interval is bounded by its first reciprocal plus a step-r integral, harmless last term; no prime distribution needed. The single excluded prime q=r if in interval costs O(log n/n^β)=o(1). Collision primes q|x²−τ cost ≤log|x²−τ|/n^β=O(n^{a−β})=o(1). Total remaining reciprocal log mass therefore ≥(.5(1−β)+o(1))log n. Multiplying by n and subtracting O(n) floor errors gives full divisibility mass ≥(.5(1−β)+o(1))nlogn > (1/3+const)nlogn. Contradiction. Thus each odd r can divide k at most once within each fixed σ; there are no parity subgroups needed. Union over all r≤bound on k gives O(n^a log n(loglog n)^2)=o(M) odd-defect units.

Even multiplier impossible for negative norm. For s=-1 positive norm, k even would imply by trace of μ=√λ, Norm μ=δ'±1 the exact identity \(F_m=(pT)^2+(p²-\delta')²\), contradicted by q≡3 mod4 in (n/2,n] with \(v_qF_m=1+2m v_qd\) odd. Thus no even defects for negative sign. If s=+1 and positive norm and k even, corresponding trace T_m gives \(F_m=p²T_m²-(p²+\delta_m)^2\) with δ_m=±1. Divide by d^{2m} and set rationals \(X_m=pT_m/d^m,\ Y_m=(p²+\delta_m)/d^m>0\). Then \(X_m²=F+Y_m²\) exactly, denominator X_m divides d^m≤d^M and Y_m≤p²+1. Hence \(0<X_m-\sqrt F\le\exp(-(.5+o(1))n\log n)\), while distinct such rationals differ by at least d^(-2M)=exp(−o(nlogn)). All such X must coincide, then all positive Y coincide, and at fixed δ_m, Y strictly decreases with m. At most two even-defect units total. Combining proves k=1 for all but o(M) of entire bank.

## 4. Common splitting, large-prime rank and class-bank extension

For any q≤n, v_q F_m≥v_qF>0. The exact \(\Delta_{m,\sigma}-d_0²\) has valuation≥v_qF_m where \(d_0=\sigma x-s/x\ne0\) as previous common split proof. At q≤n^γ, \(v_qF_m\gg n^{1-\gamma}\), whereas \(v_q(2d_0)\le O(\log p)=O(n^a)\); since γ<1−a, strong Hensel gives Δ square in Q_q. For odd q>n^γ with q∤x²−τ simple Hensel still applies. Remaining exceptional q≤n divide x^4−1 and exceed n^γ; count O(log(x^4−1)/(γlogn))=O(n^a/logn)=o(M). Entire projection compositum thus splits at all other q≤n. Because cofactor y_m rough, loss of rank on deleting all coordinates q≤n bounded by this exceptional count. Since joint rank≥3(M+1)−1, this gives claimed actual large-prime bank.

For original odd defect r, r≤O(n^a log n(loglog n)^2)<n^γ. Original wild-local norm/Hensel argument works at every q≤n: for q≠r positive local valuation suffices, at q=r valuation ≥v_r F/2≫n/r≫1; norm descent through local degree≤2 gives p rth in Q_q. Transformed norm identity then gives each λ_i rth locally at every q≤n by same Hensel (v_rF_m≥v_rF), including conjugate branches via Norm λ_i=±1. This is exactly the prerequisite for the previously proved unramified defect-class bank argument, with no fixed degree r assumption. Each primitive λ_i stays non-rth over K_i(ζ_r) by coprime degree norm descent; adjoining its rth root is cyclic degree r, unramified away r since unit, split at r and every q≤n. Full quadratic independence, and common splitting at r<n^γ, imply E0∩Q(ζ_r)=Q (every nontrivial cyclotomic subfield ramifies r). Independent Kummer unit classes by quadratic eigenspaces over E0 remain independent over cyclotomic compositum by coprime degree norm descent. Thus full elementary abelian r^L unramified degree. The distinct twisted cyclic degree r−1 companions descend by central order2 complement Schur–Zassenhaus exactly as the previous proof; no changes in hypotheses. This completes the stated stretched-height result.

All conclusions above are pointwise and unconditional except the last implication's explicit premise of an original odd multiplier defect. They do not rule out that premise or the original owner.