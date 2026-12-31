# Multiscale prime-product refinement of norm-compatible Hecke conductor inventories

Private 07:48 pass. Sharper superpolynomial cap than previous single top-prime interval. Same actual polynomial norm setting and bounded degree m, relative abelian extension M/F with \([M:F]\mid m\), actual exterior p ramifying in M/F for owner-density consequence. Finite conductor cap of each constituent \(Q=\exp(b\mathcal L_X)\), \(\mathcal L_X=(\log X)^2/\log\log X\), fixed b>0. Assume leading coefficient \(\log(2|a_m|)\le X^{1-\xi}\) uniformly for some fixed ξ>0 (in particular polynomial-height a_m). No other coefficient menu or resultant bounds.

## 1. Many common licensed prime bands in shorter n-windows

Choose W→∞, W=o(log X), to be specified, and partition [X,2X] into integer windows of width at most \(H=\lfloor Xe^{-3W}\rfloor\). There are \(O(e^{3W})=X^{o(1)}\) windows; H→∞. On one window [N,N+H'] with H'≤H, N∼X, fix \(L_*= \operatorname{lcm}(1,\ldots,m)\). Use bins
\[
 I_j=(Xe^{-(j+1)},Xe^{-j}],\quad j_0\le j\le\lfloor W\rfloor,
\]
where j₀ sufficiently large fixed depending m (may ignore finitely many initial bins). In each bin retain rational primes q such that for one integer k≡1 mod L_* the whole window has floor(n/q)=k, equivalently
\[
 (N+H')/(k+1)<q\le N/k.
\]
All bin primes q≥Xe^{-W-1}=X^{1-o(1)} exceed √(2X) for large X, hence \(v_q(n!)=k\) throughout the window. Enough floor bands are entirely inside I_j: let \(u_j=Xe^{-j}\) and choose k∈[1.2N/u_j,2N/u_j] with k≡1 mod L_*. For j large fixed, both endpoints lie strictly between u_j/e and u_j, number such k ≫_m e^j, and each interval length
\[
 N/(k(k+1))-H'/(k+1)\gg Xe^{-2j}
\]
since H'k/N≪e^{-2W}. Their union length ≫_m Xe^{-j}.

For each retained unramified rational q in F, use its degree-one prime ideals as test prime ideals. Norm identity \( (p^e a_m)^{m-1}n!\in N_{M/F} M^\times\) from prior proof forces all such test primes away a_m and χ's conductor to have χ=1 for each constituent χ: at q≤n, q≠p, q∤a_m the norm valuation is k. At unramified prime \(\mathfrak q\) of M/F residue degree g divides [M:F]|L_* and must divide norm valuation k; gcd(k,L_*)=1 ⇒g=1. This licenses them regardless of n within window, p,e, other f coefficients and M, for fixed m and F. Potential conductor primes extended by zero. This replaces the prior v_q(n!)=1 top condition.

## 2. Prime supply in all these bins

**Fixed F, take W=floor(log X/loglog X).** Use [A. Balog–K. Ono, *The Chebotarev density theorem in short intervals and some questions of Serre*, Theorem 2](https://uva.theopenscholar.com/files/ken-ono/files/062.pdf#page=3), applied to the trivial extension F/F (theorem counts prime ideals of base field). It gives asymptotic Y/log x for intervals \(x^{1-1/c(F)+\epsilon}\le Y\le x\), with c(F)=[F:Q] for degree≥3 and 8/3,12/5 for degrees 2,1. Each floor band has x≈Xe^-j=X^{1-o(1)}, Y≈Xe^-2j=X^{1-o(1)}, so satisfies this for a fixed allowed ε<1/c(F). The finite ramified primes and degree≥2 prime ideals (at most O_h(√X) below 2X) negligible even per band relative to Y/log x. The asymptotic uniform over all qualifying lengths as x→∞, hence per band ≥constant Y/log X. Disjoint bands give the retained prime ideal count
\[
 J_j=|\mathcal P_j|\gg_{F,m}Xe^{-j}/\log X
\]
uniformly all windows and bins. The set \(\mathcal P_j\) consists of distinct degree-one prime ideals with rational norms inside I_j; distinct bins disjoint.

**Growing bounded-degree F with D_F≤(log X)^C: take W=floor((log X)^a), any fixed 0<a<1/2.** Uniform effective Chebotarev PNT used in prior note (normal closure bounded degree/polylog discriminant; Lagarias–Odlyzko and Stark quadratic exceptional zero plus Siegel) gives degree-one prime ideal cumulative count \(\operatorname{Li}(x)+O_{h,C}(x e^{-c_{h,C}\sqrt{\log x}})\) for x comparable to X^{1-o(1)}. In the exceptional-zero bound choose the fixed Siegel exponent sufficiently small so its exp decay power is ≥1/2. The degree≥2 and ramification omissions are smaller. Subtract endpoints of each band; since x~Xe^-j and j≤W=o(√logX), the error is o(Y/log X) for Y≫Xe^-2j. Thus the identical uniform \(J_j\gg_{h,C,m}Xe^{-j}/\log X\) holds. This does not invoke unverified field-uniform short interval Chebotarev at W~logX. No improved multiscale assertion here for arbitrary polynomial base discriminants; previous longer-interval inventory remains available.

Uniformly each candidate χ has at most \(B_\chi\ll_h \log(2|a_m|)/\log X+\log Q/\log X\) exceptional test prime ideals across ALL bins (any q≥Xe^-W implies log q∼log X). Consequently for \(r\ll_b\log X/\log\log X\), \(rB_\chi/\min J_j=o(1)\) under prescribed leading-height bound, since \(e^W=X^{o(1)}\) and r polylog. This will control test product contamination.

## 3. Exact bin-sum products without an extra logarithmic entropy loss

Take a small fixed δ>0, r=ceil((σ+δ)log Q/log X), with σ=1 for uniform convexity, σ=3/4 for fixed F Yang as previous pair proof; rational-base σ=1/2 established below. Number of available bins J_*~W. Among all \(J_*^r\) ordered sequences of r bin indices, their integer index sums occupy at most rW+1 values, so there exists one s with at least \(J_*^r/(rW+1)\) such sequences. Use only sequences with this sum s. For each, choose an ordered list of distinct prime ideals in the indicated bins. At every step the remaining choices in that bin are at least \(J_j-r\ge c Xe^{-j}/\log X\), since minimal supply≫r. Thus that sequence contributes at least
\[
 (cX/\log X)^r e^{-s}
\]
ordered prime ideal lists. Different bin sequences give disjoint ordered lists. Each unordered product of r distinct prime ideals whose index sum is s contributes exactly r! ordered lists, all included because order does not change bin-index sum. Hence test set \(\mathcal S\) of distinct products has size
\[
 S\ \ge\frac{J_*^r}{(rW+1)r!}(cX/\log X)^r e^{-s}.
\]
All have norms ≤\(T=X^r e^{-s}\) (and ≥Te^{-r}, not needed), so
\[
 \log(T/S)\le O(\log(rW+1))+
         r(\log r+\log\log X-\log W+O(1)).
\]
Here r~(σ+δ)b log X/loglog X. Also \(\log T=r\log X-s=r\log X(1-o(1))\) since s≤rW. Therefore pair-correlation bounds from previous note still \(O(T\exp(-c\log Q))=o(S)\), with δ fixed and epsilon losses sufficiently small. Smooth weight unchanged, equal 1 on all norms≤T. The distinct test set obeys the same character lower bound: conditioned on any bin sequence and uniformly sampling distinct prime ideal choices within each indicated bin, at each step probability of a bad member ≤Bχ/(min J_j-r). (Equivalently every list within sequence has same probability because number of remaining choices depends only on earlier BIN repetitions, not which primes were chosen.) Union bound ≤rBχ/(min J_j-r)=o(1). Combining sequences with their true list counts preserves this bound, and passing to unordered products divides counts by exactly r!, so still fraction o(1). Thus for all χ, real sum on tests ≥(1-o)S as before.

The same Cauchy menu proof gives \(K\ll(T/S)(\log(2T))^{h-1}\) per window. Sum over \(X^{o(1)}\) windows (and polylog base isomorphism classes in growing case). If W=(log X)^a, logW=(a+o)loglog X, giving for every ε>0 exponent \((2-a)\sigma b+\epsilon\) by δ small. With fixed F W=logX/loglogX, so a=1−o(1) and exponent **σ b+ε**. Taking a arbitrarily close to .5 below in uniform growing case yields **\(3b/2+\epsilon\)** via σ=1. For fixed F, σ=.75 Yang yields **\(3b/4+\epsilon\)**. These improve prior single-bin exponent 2b and 3b/2 respectively.

## 4. Fixed rational base Burgess upgrade σ=1/2

For F=Q all constituent finite-order Dirichlet characters have order dividing L_* (degree of M/Q divides m). Pair primitive induced character η still has this bounded-order property. Its conductor q≤Q² is squarefree outside the fixed primes dividing L_*: for odd rational p the pro-p unit group \(1+p\mathbf Z_p\) has no nontrivial character of order coprime to p, so away p|L_* conductor exponent≤1; for p|L_* the conductor exponent bounded by \(1+v_p(L_*)\) at odd p and \(2+v_2(L_*)\) at 2 from the p-adic unit group. Thus write q=ab with a supported in fixed primes and bounded entirely in m, b squarefree and gcd(a,b)=1. If b=1 the nonprincipal primitive character has bounded modulus and partial sums O_m(1). Otherwise η=η_aη_b, split sum over residue classes mod a and note \(η_b(a j+t)=η_b(a)η_b(j+t a^{-1})\) (inverse modulo b). Apply classical [Burgess, *On character sums and L-series II*](https://doi.org/10.1112/plms/s3-13.1.524) for cubefree b and any fixed integer moment parameter R≥2, on shifted intervals. With length ≤T and b≤Q², primitive sum bound
\[
 \ll_{m,R,\nu} T^{1-1/R}Q^{(R+1)/(2R^2)+2\nu},
\]
up to bounded factors, also extends to small lengths since bound ≥1 there; for imprimitive pair inclusion–exclusion multiply by \(\prod_{p|g}(1+p^{-1+1/R})=Q^{o(1)}\), g product of removed prime support. Can sum directly all integers ≤T (no smoothing necessary; all tests ≤T), or use partial summation with same bound up to weight fixed. Primitive η nonprincipal for distinct χ. Choose \(\log T\ge(1/2+\delta/2)\log Q\) as supplied by r=(1/2+δ)logQ/logX. Then pair/T \(\ll Q^{-\delta/(2R)+1/(2R²)+2\nu+o(1)}\), power saving taking R>2/δ and then ν small. Thus σ=.5 works. For fixed F=Q use fixed-base W case above to get \(K\ll_{b,m,\epsilon}X^{b/2+\epsilon}\), improving even fixed F Yang. No unsupported general-number-field high moment Burgess invoked.

## 5. Actual ramified-prime owner counts

As previous exact inertia/ramification argument, p>X ramifying in eligible abelian M/F belongs to rational prime support of a constituent conductor. Each conductor provides at most logQ/logX=O(logX/loglogX) such primes. Thus apply actual factorial root-hit fibre bound \(O(X^{2/3})\) or high-modulus improved \(O(\min(X^{2/3},1+X^{1-\gamma}\log X))\) restricting log(p^e)≥X^γ. This is over all e for each fixed p, via minimal modulus exponent threshold, no counting e separately. With \(\alpha=\max(1/3,\gamma)\) and any ε>0, the resulting row exponents are
\[
 1-\alpha+\begin{cases}
 b/2+\epsilon,&F=\mathbf Q,\\
 3b/4+\epsilon,&F\text{ fixed (or finite fixed menu)},\\
 3b/2+\epsilon,&[F:\mathbf Q]\le h,\ D_F\le(\log X)^C.
 \end{cases}
\]
In the last line all base fields counted using Schmidt polylog field count, and constants h,C,m,ξ etc fixed. In first line prime-degree cyclic affine roots furnish concrete F=Q examples; in second line arbitrary small fixed relative resolvent. Density zero at low modulus (γ≤1/3) for respectively b<2/3, b<4/9, b<2/9; at high modulus replace 1/3 by α in strict inequalities. No coefficient inventory assumptions beyond leading norm height, no resultant, no cap on p or e beyond conductor/eligibility. This is a strengthened structured norm-resolvent theorem, not an arbitrary square-owner exclusion or a proof of #1102.


# Full logarithmic-width norm test banks on density-one rows, uniformly across polylogarithmic base fields

Private 07:52 addendum to multiscale Hecke inventory. Removes need for uniform short-interval prime theorem for growing polylogarithmic-discriminant F, at the cost of a density-zero exceptional row set. Same bounded degree m, family base fields [F:Q]≤h, D_F≤(log X)^C (fixed h,C), actual norm \(A^{m-1}n!\in N_{M/F}M^\times\) with M/F abelian and [M:F]|m, uniform \(\log(2|a_m|)\le X^{1-\xi}\), fixed ξ>0. Constituent conductor cap \(Q=\exp(b(\log X)^2/\log\log X)\), fixed b. All constants may depend h,C,m,ξ,b. No field-uniform short-interval PNT invoked.

## 1. Stable floor-class variance on degree-one prime ideals

Put L_* = lcm(1,...,m), m≥2. Choose a continuous periodic function \(\phi:\mathbf R/\mathbf Z\to[0,1]\), nonzero, supported strictly inside \((1/L_*,2/L_*)\) (for L_*=2 endpoint 1, choose interior). Its mean μ>0 and support a fixed positive distance from endpoints. By uniform trigonometric polynomial approximation choose a real polynomial \(P(t)=\sum_{|a|\le K} c_a e(at)\) with \(P\le\phi\) and \(c_0\ge\mu/2\) (approximate within μ/4 and subtract μ/4). All coefficients/harmonic cutoff fixed depending m and chosen bump.

Take \(\mathcal P\) all degree-one prime ideals of one allowed F above unramified rational primes q in a bin \((U/e,U]\), with \(U=X e^{-j}\), j≤W=floor(log X/loglog X). By the uniform **long-interval** PNT from prior polylog-base proof, \(J=|\mathcal P|\gg_{h,C} U/\log X\) (and O_h(U/log X)), since bin endpoints x=X^{1-o(1)} and fixed ratio. Each q happens at most h times in \(\mathcal P\). Define
\[
 V(n)=\sum_{\mathfrak q\in\mathcal P}
        \left(P(n/(L_*q))-c_0\right),\qquad X\le n\le2X.
\]
Expand square and use geometric sum: for fixed two nonzero harmonics a,b, rational q,r in bin, frequency difference \(a/(L_*q)-b/(L_*r)=(ar-bq)/(L_*qr)\) has absolute value <1/2 for large X, and its exponential sum over integers n∈[X,2X] is \(O(\min(X,U²/|ar-bq|))\) when numerator nonzero, and O(X) when zero. For fixed q,a,b, sum over all integer r in bin (upper bound for prime ideal occurrence with multiplicity ≤h). The equation ar=bq has ≤1 solution, and values ar−bq otherwise are distinct nonzero integers with |ar−bq|=O_K(U). Thus their reciprocal sum O_K(log U), and total \(\ll_{h,K}X+U²\log U\). Summing q occurrences and harmonics gives
\[
 \sum_{n\in[X,2X]}|V(n)|²\ll_{h,m,\phi}J(X+U²\log U).
\]
By Chebyshev, all but
\[
 O_{h,C,m}(X/J+U²\log U/J)
 \ll X/J+U(\log X)^2
 \ll e^j\log X+X e^{-j}(\log X)^2
\]
rows have \(V(n)>-c_0J/2\). At every such row, \(\sum_{\mathfrak q\in\mathcal P}\phi(n/(L_*q))\ge\sum P\ge c_0J/2\), so at least c_0J/2 degree-one prime ideals have n/(L_*q) phase strictly inside \((1/L_*,2/L_*)\), in the fixed support margin. In particular \(\lfloor n/q\rfloor\equiv1\bmod L_*\). Since q>X e^{-W-1}>\sqrt{2X}, this floor is v_q(n!) exactly.

## 2. Uniform density-one banks for whole short windows

Discard initial bins j< J_0=ceil(C_0 loglog X), where C_0 is a fixed arbitrarily large constant chosen after h,C and a desired log-power exception saving. For bins J_0≤j≤W, the sum of bad row counts from §1, per F, is \(X^{o(1)}+O(X(\log X)^{2-C_0})\) (sum geometric, or harmless extra factor O(log X)). Number of isomorphism classes F is at most a fixed power of log X by Schmidt as earlier. Therefore after union over every F and bin, choosing C_0 large enough, exceptional n count \(O_B(X/(\log X)^B)\) for any prescribed fixed B>0. All other n are simultaneously GOOD for every base F and every retained bin. This union uses only uniform long-interval PNT and multiplicity h, not short-interval uniformity. Number of retained bins is still ~W.

Partition [X,2X] into windows of size ≤H=floor(Xe^{-3W}), \(X^{o(1)}\) windows. In a window containing a good n, choose one such anchor n_0 (any, no construction needed for counting). For each F and retained bin take the ≥c_0J/2 prime ideals whose phase at that anchor lies in the fixed support. For any other n in the same window,
\[
 |n/(L_*q)-n_0/(L_*q)|\le H/(L_*q)\ll e^{-2W}\to0,
\]
so every one of these q remains in the class \(\lfloor n/q\rfloor\equiv1\bmod L_*\) throughout the window, by the fixed support margin. These are common licensed banks of sizes \(J_j\gg_{h,C,m} Xe^{-j}/\log X\) for actual norm characters, except q|a_m and conductor as before. Windows containing no good n account only for the already-counted exceptional rows. This construction avoids needing any prime PNT on individual floor bands.

## 3. Consequence for conductor list and actual ramified owners

Now run the exact bin-index-sum product construction and pair packing of the preceding note with W=log X/loglog X (full logarithmic width). Every estimate there only requires the common bank sizes \(J_j\gg Xe^{-j}/\log X\), W=o(logX), common floor license and control of contaminated primes, all obtained here. The leading-height bound ensures r·bad-primes/min J_j=o(1) since J_min=X^{1-o}/logX and r=O(logX/loglogX). Use uniform fixed-degree convexity σ=1 and \(\log W=(1-o(1))\log\log X\). Then per window/base automatic candidate character inventory ≤\(X^{b+\epsilon}\) (for any fixed ε>0), with the bin-product entropy bound coefficient (2−1)σb instead of (2−1/2)σb. Sum over \(X^{o(1)}\) windows and polylog bases, absorbing in ε. No Yang uniformity assumed. Fixed F and rational-base improved subconvex bounds of earlier note still valid; this addendum specifically improves the growing polylog-base coefficient from 3b/2 to b, except for the negligible row set.

If actual p>X ramifies in M/F, candidate p lies in some constituent finite conductor support, adding only O(logQ/logX)=X^{o(1)} factor. Fixed p actual factorial row fibre O(X^{2/3}), or restricting log(p^e)≥X^γ it is \(O(\min(X^{2/3},1+X^{1-\gamma}\log X))\) as established. Hence for any prescribed B>0 and ε>0,
\[
 \#\{\text{eligible actual rows}\}
 \ll_{B,\epsilon} \frac{X}{(\log X)^B}
    +X^{\min(2/3,1-\gamma)+b+\epsilon}.
\]
Density zero when \(b<\max(1/3,\gamma)\). In particular for ordinary low-modulus actual prime-square owners, cyclic/S3/affine relative norm and growing polylogarithmic resolvents support any relative conductor cap \(\exp(b\mathcal L_X)\) with b<1/3, instead of previous 2/9. No f menu, no resultant, no general singleton conclusion. This result does not extend to all polynomial-discriminant varying F with the same argument because the union bound over X^{κB_h} base fields need not remain negligible.
