# Weighted actual square-divisor and valuation laws, including common-Wieferich squares

 Arithmetic/analytic result, independent of the angular and sparse-digit routes. It does not bound unweighted generic singleton squares. Let a>1, b≠0 fixed with a,|b| multiplicatively independent, A_n=|a^n+b|. Fixed primes dividing ab may be omitted (their valuation is eventually constant, so can be added deterministically). For other p put d_{p,j}=ord_{p^j}(a). Each supporting p^j gives exactly one residue class of positive exponents n mod d_{p,j}. Thus the finite joint laws for finitely many primes and finitely many depths converge to the corresponding Haar CRT law on Zhat, with no independence assumption.

## Rank-two layer budget

For any D≥1, sum log p over every supporting layer (p,j) with d_{p,j}≤D, p∤ab. This is ≪D^(3/2): in its cyclic group, pigeonhole more than D products a^u(-b)^v with u,v=0,…,ceil sqrt D to obtain nonzero (s,t) bounded by ceil sqrt D with p^j dividing the integer numerator of a^s(-b)^t−1. All numerators are nonzero by multiplicative independence. The product contains O(D) nonzero numerators of exponent/log size O(sqrt D). For each p the eligible layer set is an initial interval, so even if some layers choose the same numerator one can charge at most j_max log p to this product. This proves the budget, including all W layers.

## Ordinary and common-W indicators, critical weight

For weight w(p)=p^(−1/2)(log p)^β, any fixed β<1, sum w(p) over all p²|A_n. For p in a dyad P, the rank bound at depth 1 and total Chebyshev prime mass O(P), integrated against t^−2, give Σ_(tame support) log p/d_(p,1) ≪P^(1/3). Thus formal mean n-CRT tail beyond U is O(U^(−1/6)(log U)^(β−1)), because the period at depth 2 is at least d_(p,1). Ordinary-only has period p*d_(p,1), improving first exponent to −7/6.

For n uniform in 1,…,X, the term count average is ≤1/d_(p,2)+1/X. For p≤X² the summed endpoint main cost is X^−1 Σ w(p)≪(log X)^(β−1) by Chebyshev and partial summation. For p>X², use the deterministic per-row log product budget Σ_(p²|A_n) log p≪X and w(p)/log p ≪X^−1(log X)^(β−1). Hence actual mean tail past U is bounded by this vanishing X error plus the formal U error. The statement transfers from finite CRT to the scalar weighted sum, or to the whole vector indexed by primes in ℓ¹ Wasserstein-1 distance, by coordinate truncation and the triangle inequality. For the indicator vector one may even choose U=c log X: the finite period divides the product ∏_{p≤U}p², ≤e^(C U), so the finite law error is O((e^(C U)/X)Σ_{p≤U}w(p)). This provides an explicit logarithmic convergence rate, e.g. β=0 gives O((log X)^(-1/6)/loglog X+1/log X) for all primes.

## Depth interpolation

Fix 0≤γ<1, h(v)=0 for v≤1 and h(v)=(v−1)^γ for v≥2 (at γ=0, the square indicator). Put s=1/(2−γ), and use weight w(p)=p^(−s)(log p)^β, β<1+γ s. Expand h(v)=Σ_{j=2}^v Δ_j with 0≤Δ_j≤1. Let λ_p=v_p(a^{d_(p,1)}−1). LTE gives d_(p,j)=d_(p,1) for j≤λ_p, and d_(p,j)=d_(p,1)p^(j−λ_p) after the plateau, for odd p. In a dyad P all plateau marks have combined mass Σ_p log p h(λ_p) ≪P^(1+γ) because λ_p log p≤d_(p,1)log a≤(p−1)log a. Their mass at order ≤D is also O(D^1.5) by Δ_j≤1 and the layer budget. Integration yields Σ_plateau log p·Δ_j/d_(p,j)≪P^((1+γ)/3). Later layers contribute Σ_p O(log p/(p d_(p,1))) via geometric growth. Since s>(1+γ)/3, the formal weighted tail is O(U^((1+γ)/3−s)(log U)^(β−1)).

For actual n≤X let Y=X^(1/s)(log X)^γ. The extra 1/X for each supporting layer yields at p≤Y the endpoint bound X^−1Σ w(p)h(max v_p(A_n)). The trivial bound max v≤O(X/log p) and Chebyshev give
  ≪ X^(γ−1) Y^(1−s)(log Y)^(β−γ−1)
  ≪ (log X)^(β−1−γs).
For p>Y, h(v)≤v and the deterministic row log budget yield the same estimate, X·w(Y)/log Y≪(log X)^(β−1−γs). Thus the actual all-depth weighted vectors converge to Haar CRT in ℓ¹ Wasserstein-1.

For rigor at a fixed finite set of primes, truncate h(v) above depth J. Above each finite plateau the main contribution decays geometrically in J; at each p the endpoint error is O(X^(γ−1)) by the trivial depth bound, so tends to zero. Thus finite-coordinate Wasserstein convergence, then tail transfer. For γ=1 below use fixed-prime p-adic logarithmic bounds instead (or the uniform Yu bound for the finitely many fixed primes).

## Linear depth at a larger than logarithmic-over-p weight

For γ=1 let h(v)=(v−1)_+. The prior proved Yu valuation bound ([the earlier uniform valuation estimate](shifted-powers-unconditional-superlinear-prime-mass.md), §1) is
 v_p(A_n)log p ≪ p log(2n) exp[−(c₀−o(1)) log p/loglog p], c₀=1/(16e²),
uniformly in n at all fixed-base good primes; fixed primes have O(log X) depth.
Let w(p)=(log p)/p·exp(κ log p/loglog p), any κ<c₀/2, κ≥0. Formal plateau rank estimate with γ=1 yields weighted tail O(U^(−1/3+o(1))). Pick κ<θ<c₀−κ and Y=X exp(θ log X/loglog X). The endpoint cost at p≤Y is at most
 (log X)/X Σ_{p≤Y} exp[−(c₀−κ−o(1)) log p/loglog p]
 ≪ exp[(θ−c₀+κ+o(1)) log X/loglog X]=o(1).
To justify the sum asymptotic upper bound, split into dyadic intervals; eventually the ratio of h(P)=exp[−ξ log P/loglog P] across adjacent dyads is 1+o(1), so the dominant upper bound is O(Y h(Y)/log Y) for any fixed ξ<c₀−κ. For p>Y the pointwise log product bound gives X w(Y)/log Y = exp[(κ−θ+o(1)) log X/loglog X]=o(1). This yields the linear-depth joint Wasserstein law as well.

## Exact limitations

These prove tightness and transfer for decaying weights, not counts of high witnesses and not the asymptotic squarefree density. A lone ordinary p close to X² contributes o(1) to all these controlled observables. The single-p Fourier approach and tame Galois support model still cannot bound the jump of this distribution at zero. At a given p ordinary square hits beyond X<p are pinned by wild residue q_p(−3)/q_p(2) and a compatible tame log, independently of these mean estimates. Incomplete sums within the individual modular orbit control windows but cannot discard one isolated value given the errors. Earlier published work already proved unconditional Galois support mass and CRT endpoint deletion, so repeating parity or fixed Chebotarev filters would not target this remaining hard case.
## Critical logarithm and the exact transition band

The interpolation at β=1+γs, 0≤γ<1, fails only at the deterministic transition Y=X^(1/s)(log X)^γ. For p≤Y/B, the same endpoint estimate is O(B^(−(1−s))); for p>BY, log budget gives O(B^(−s)). Here B≥2 is fixed while X→∞; the periodic tail remains controlled as before. Inside [Y/B,BY], the weight is comparable to (log p)/X with constants depending on B (since Y^s=X(log X)^(γs)). Hence critical ℓ¹ Wasserstein convergence holds if and only if for each fixed B the cumulative mass
    Σ_{n≤X} Σ_{Y/B≤p≤BY} h(v_p(A_n))log p = o(X²).
Necessity follows by testing the Lipschitz tail functional Σ_{p>U}x_p and taking U→∞; sufficiency follows by splitting into the stated three regions. For γ=0, this is exactly square-prime log mass at p around X². A usual ABC estimate log(A_n/rad(A_n))=o(n) entails all these claims, since h(v)≤v≤2(v−1) at square primes, but they are not asserted unconditionally.

## Prime exponent sampling

Let n range uniformly over primes r≤X. Finite joint laws now converge to Haar on the profinite unit group by PNT in each fixed arithmetic progression; nonunit hit classes have zero limiting mass. For 0≤γ<1 use the same s=1/(2−γ), but require β<1−(1−γ)s and use Y=X^(1/s)(log X)^(γ−1). The endpoint normalization 1/π(X) brings one extra log X. The endpoint and large-prime costs both become O((log X)^(β−1+(1−γ)s)); this still tends to zero. For the periodic main term, choose 0<η<1 and split at hit period m=X^η. At m≤X^η, use Brun–Titchmarsh for unit classes to get O_η(1/φ(m)); nonunit classes contribute at most one prime row, already included as endpoints. Since m=d_p p^r with p∤d_p and d_p≤p−1, m/φ(m)≪loglog(3P) on p~P uniformly through all depths. Thus the layer rank tail stays geometrically summable. For m>X^η, the integer count divided by π(X) gives an extra log X on the 1/m main term. At p>X^(η/2) the previously derived power-saving tail absorbs it; at p≤X^(η/2), the condition m>X^η forces the post-plateau branch, and geometric growth gives Σ_{m>X^η}Δ_j/m≪X^−η at each p, hence again negligible. Fixed finite sets of primes and depths follow by the same truncation. For linear depth and Yu weight, the extra log X in endpoints is harmless and the same proof works. No unconditional zero-atom assertion follows, even along prime exponents.

## The checked effective-abc endpoint

## Theorem
Let a>1 and b≠0 be fixed integers with a,|b| multiplicatively independent, M_n=|a^n+b|. Fix 0≤γ<1 and let h(v)=0 for v≤1 and h(v)=(v−1)^γ for v≥2 (the square indicator if γ=0). Put s=1/(2−γ). Use B=0 for all integer rows n≤X and B=1 for prime rows n≤X, with sample size N_X≈X/(log X)^B. Define β=1+(γ−B)s. Write L_3 for the third iterated log, made positive for bounded arguments. If
    w(p)=o(w_*(p)),    w_*(p)=p^(−s)(log p)^β (L_3 p)^s,
then the vector (w(p) h(v_p(M_n)))_p for a uniform sampled row converges in ℓ¹ Wasserstein-1 to the vector defined by the compatible prime-power hit congruences under Haar measure on Zhat (B=0) or Zhat^× (B=1). This deduction uses the pinned, independently checked effective abc theorem; it does not assert any unweighted squarefree density. In particular weights p^(−s)(log p)^β(L_3 p)^κ work for every κ<s, and the more general little-oh permits the critical L_3 power multiplied by any factor tending to zero.

### Uniform valuation budget
Normalize the fixed-shift abc triple by gcd(a^n,b)≤|b| and take its positive sum/difference according to the sign of b. Its largest term is ≍a^n and its radical is ≤C_(a,b)rad(M_n). The [effective defect estimate derived from the pinned threshold](effective-abc-high-square-witnesses.md) gives log M_n−log rad(M_n)≪_(a,b)n/L_3 n. Therefore
   D_n := Σ_{v_p(M_n)≥2} v_p(M_n) log p
        ≤ 2(log M_n−log rad(M_n)) ≪_(a,b) n/L_3 n.
For all n≤X it follows that D_n≪X/L_3 X, uniformly by eventual monotonicity and absorption of finitely many n. Consequently h(v_p(M_n))≪(X/(L_3 X·log p))^γ whenever v_p(M_n)≥2; for γ=0 use h≤1.

Primes above fixed bad factors do not leak into the variable tail. If p|a then v_p(M_n)=v_p(b) eventually, and if p|b but p∤a the valuation is zero. Add these eventual constants deterministically. For fixed p∤ab the order of a modulo p^j grows geometrically after a fixed plateau (also true at 2 by the ordinary 2-adic LTE branches); each supported layer has one residue class. Depth truncation in a finite set has geometric periodic error and endpoint O(X^γ/N_X)=o(1), so their actual and Haar laws transfer. None of the asymptotic weighted sums requires ignoring any finite supporting prime.

### Optimized cutoff and proof
Use the periodic and layer-rank estimates above. For the full critical logarithm and any fixed κ write w_κ(p)=p^(−s)(log p)^β(L_3 p)^κ. The formal tail is uniformly summable and decays geometrically on prime dyads: its power exponent per dyad is (1+γ)/3−s<0, and the prime-row normalization costs only a factor ≪loglog p from m/φ(m). The actual prime-row main terms are transferred by Brun–Titchmarsh below period X^η and by post-plateau geometric growth or dyadic tail above X^η, as above. The endpoint of each layer costs ≤1/N_X.

Set
   Y = X^(1/s) (log X)^(γ−B) (L_3 X)^(−(1−γ)).
For p≤Y, after summing positive depth increments the endpoint costs at most
   (X/L_3 X)^γ / N_X · Σ_{p≤Y} p^(−s)(log p)^(β−γ)(L_3 p)^κ
     ≪ (L_3 X)^(κ−s).
Indeed Chebyshev and partial summation give a sum ≪Y^(1−s)(log Y)^(β−γ−1)(L_3 Y)^κ; the powers of X and log X cancel and the remaining exponent is κ−γ−(1−γ)(1−s)=κ−s. For p>Y, h(v)≤v on contributing primes, so the pointwise tail is ≤D_n·sup_{p>Y}(w_κ(p)/log p), again ≪(L_3 X)^(κ−s). This proves vanishing actual tails for κ<s, and uniformly bounded actual tails for κ=s. For general w=o(w_*), multiply the bounded critical tail past U by sup_{p>U}(w/w_*)→0, and then take U→∞; no monotonicity or slow variation is needed for w beyond nonnegativity. Transfer finite joint laws, using their finite depth truncations, completes the Wasserstein assertion.

At κ<s one can make the convergence rate O((L_3 X)^(κ−s)) if desired. For p≤U, truncate above J_p=λ_p+ceil(K log U/log p); the exact modulus for the truncated coordinate is d_p p^(J_p−λ_p)≪U^(K+2), not p^J_p, by the plateau formula. The joint period is therefore ≤exp(O_K(U)). Take U a sufficiently small multiple of log X on integer rows and of loglog X on prime rows. The periodic tail beyond J_p is O(U^(−K)loglog U) in total up to constants and the actual endpoint is already bounded above. Joint finite law errors are negligible by complete periods or, for primes with modulus ≤(log X)^A, Siegel–Walfisz (so no effectiveness claim on that convergence constant). The formal U tails decay polynomially in U and are smaller than the L_3 error.

### The exact endpoint, still open
At w=w_* (κ=s), the only possible extra expectation is in any expanding fixed-ratio transition band [Y/C,CY]. Positions p<Y/C contribute a periodic tail plus O(C^(−(1−s))) in endpoint; p>CY contribute O(C^(−s)) by the row budget. Since w_*(Y)≍(L_3 X)log X/X, critical Wasserstein convergence is equivalent to
   Σ_{sample n≤X} Σ_{Y/C≤p≤CY} h(v_p(M_n)) log p
      = o( X N_X / L_3 X )
for every fixed C≥2. Necessity follows by testing the nonnegative ℓ¹ tail norm; sufficiency follows by combining the three regions and letting C→∞. The checked defect bound alone permits saturation of this transition mass. None of the conclusions rules out a single large square prime on a row.
## Optional uniform finite-period coupling over growing shift menus
The actual periods d_(p,j), plateau lengths, and joint truncated CRT period depend only on a, not on b as long as p∤ab; for p|b but p∤a there is simply no hit. Thus the same finite-period coupling approximates an arbitrary menu of shifts jointly, in the metric averaging ℓ¹ over shifts. Uniformity is possible for all b in such a menu with a,|b| multiplicatively independent and |b|≤exp(U^ν), where U≈log X on integer rows, U≈loglog X on prime rows, and ν<3τ/2 for τ=s−(1+γ)/3. Indeed the rank-two layer log budget has leading constant O_a(log(2|b|)); integration multiplies the formal tail U^−τ by at most O_a((log(2|b|))^(2/3)), still vanishing uniformly. The uniform checked abc log loss absorbs the O(log|b|) from normalization and the radical of the fixed coefficients, because log|b|≤U^ν is negligible compared with X/L_3 X. Primes dividing a stabilize by n=O_a(log(2|b|)), with h of their deterministic valuation at most polylogarithmic, a negligible coupling error uniformly. The weighted CRT vectors for different b must all use the same Haar exponent; this is not an independence assertion.