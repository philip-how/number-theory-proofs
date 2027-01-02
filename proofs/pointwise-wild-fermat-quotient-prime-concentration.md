# Pointwise wild Fermat quotient concentration and the e√n endpoint

2 January 2027. An elementary prime-product count yields pointwise nonconcentration of wild Fermat quotient values for all primes p>n through height exp(c sqrt(n)), with sharp-to-this-argument constant e using tilted prime sampling. This is independent of actual-owner incidence or any density pruning. It ensures the local Kummer rational line of the literal factorial genus bank is nonzero for every exterior p≤exp((e−ε)sqrt(n)). No assertion of original squarefree infinitude.

For p>n, Q_p(r)=(r^(p−1)−1)/p modp on positive units is multiplicatively additive. Each value modulo p is attained by exactly p−1 units modulo p²: the homomorphism is onto (on 1+p the value is −1), and the group has p(p−1) elements. Distinct positive products below p² with identical Q_p therefore number at most p−1.

## 1. Simple single-bin pointwise estimate

Set k=ceil(2 log p/log n), y=(p²−1)^(1/k)≤n. Since p>n, y≥n^(2/3−o(1)); if logp≫log²n, then y/n→1 (log n−log y=O(log²n/logp)). Take any fixed a∈F_p and let g be the number of primes y/2<q≤y with Q_p(q)=a. Products of k distinct such primes are distinct integers ≤p²−1, all with Q_p=k a. Thus binom(g,k)≤p−1 when g≥k, and the bound

    g ≤ k−1 + (k!)^(1/k) p^(1/k) ≤ k(1+p^(1/k))

holds in all cases, since binom(g,k)≥(g−k+1)^k/k!. With P≫y/log y primes in this bin, the proportion is O(k log y/sqrt(y)). This is o(1) uniformly if logp≤n^(1/2−ε) for fixed ε>0: when logp≤log³n, k=O(log²n) and y≥n^(2/3−o(1)); when logp>log³n, y∼n and k≪logp/logn. Thus many distinct Fermat quotient values exist pointwise in this range (at least a constant times sqrt(y)/(k log y), up to the trivial ceiling).

For the low-p branch logp≤log³n, one can in fact cover all primes ≤n. Set j=floor(log(p²−1)/log n)≥2. Every product of j primes ≤n is below p². For the count g of any Fermat class among all primes ≤n, the same binomial argument gives g≤j−1+(j!)^(1/j)p^(1/j). Here j=O(log²n) and p^(1/j)≤(n^(j+1)+1)^(1/(2j))≪n^(1/2+1/(2j))≤n^(3/4). Thus g=o(π(n)) uniformly in this low-height branch.

Using instead all primes ≤y gives P_y~y/log y and the same counting bound on g. When logp>log³n, Stirling gives (k!)^(1/k)~k/e, so the proportion of ANY value among primes ≤y is at most (2/e+o(1)) logp/sqrt(n). In particular λ cannot be zero for p≤exp((e/2−ε)sqrt(n)). We now improve the constant in the nonzero assertion and prove a stronger weighted concentration inequality.

## 2. Weighted prime sampling

Let

    Z=Σ_(q≤n prime) q^(−1/2) ∼ 2 sqrt(n)/log n.

Give each prime q≤n probability q^(−1/2)/Z, and write Def(q)=log(n/q)≥0. Under this probability the second moment of Def is O(1). One way to verify: on each fixed-ratio band (n e^(−j−1),n e^(−j)] with j≤0.5 log n, PNT upper bound for the prime count yields total mass before normalization O(sqrt(n) e^(−j/2)/log n). The deficit square is O((j+1)²), summable against e^(−j/2). For q≤sqrt(n), the unweighted crude sum Σ_{a≤sqrt(n)}a^(−1/2)≪n^(1/4) times deficit²≤log²n is negligible relative to Z. The asymptotic for Z is standard partial summation of PNT. (No uniform short-interval PNT is needed; bins have fixed endpoint ratio.)

For a Fermat quotient class a write Z_a for its contribution and θ_a=Z_a/Z. Conditional on any class with θ_a≥θ_0>0, the log prime has mean μ_a=log n−O_(θ_0)(1) and variance O_(θ_0)(1), since the conditional deficit second moment is bounded by O(1/θ_0). We now take logp>log³n and restrict to logp≤C sqrt(n) for any fixed C. The following estimates are uniform for all such p and all classes with θ_a≥θ_0.

Fix any small constant η>0 and choose
    l=floor(log(p²−1)/(μ_a+η)).
Then l∼2 logp/log n and l≫log n. Sample l primes independently from the class using probability proportional to q^(−1/2), repetitions allowed. By the conditional variance bound and Chebyshev, with probability 1−o(1) their log-product is between l(μ_a−η) and l(μ_a+η). The upper end is ≤log(p²−1). The lower end is ≥log(p²−1)−2η l−O(log n), by rounding the definition of l.

For each tuple in this event, its sampling probability equals (product)^(−1/2)/Z_a^l, which is at most

    p^(−1) exp(η l+O(log n))/Z_a^l.

Thus the number of such ordered tuples is at least
    (1−o(1)) p Z_a^l exp(−η l−O(log n)).

Unique factorization gives at most l! ordered tuples for any individual positive product, even allowing repetitions. All products in the event are ≤p²−1 and have Q_p=l a. Thus their count is at most p−1, implying

    Z_a^l/l! ≤ exp(η l+O(log n)+o(1)).
    Z_a/l ≤ exp(−1+η+o(1))

by Stirling and l≫log n. With l/Z ∼ logp/sqrt(n), we find

    θ_a ≤ (e^(−1+η)+o(1)) logp/sqrt(n).

Since η can be an arbitrarily small fixed constant and θ_0 any arbitrarily small fixed positive constant, it follows uniformly that

    max_(a∈F_p) θ_a ≤ logp/(e sqrt(n)) + o(1)
    for log³n<logp≤C sqrt(n).

To check uniformity, fix any desired positive additive slack, disregard classes of smaller mass than half that slack, and use the conditional moment bound for all others with the resulting fixed θ_0. Then choose η to absorb the remaining slack uniformly for logp/sqrt(n)≤C.

## 3. Consequences for pointwise genus rank and squareowners

If logp≤(e−ε)sqrt(n) for fixed ε>0 and logp>log³n, the weighted maximum mass is bounded strictly below one, so at least two Fermat quotient values occur and some q≤n has nonzero Q_p(q). For logp≤log³n the single-bin proof gives the same nonzero conclusion. Thus for every prime in this all-owner-independent height range the local map λ of the literal factorial genus theorem is onto (s=1), and the exact source-split and marked genus ranks there apply in their nontrivial line branch.

For logp=o(sqrt(n)) along the high-p range, the weighted maximum mass is o(1), hence the number of distinct values tends to infinity. Also each prime weight before normalization is at least n^(−1/2), so its unweighted class count is at most θ_a Z sqrt(n)=(2+o(1))θ_a π(n); the unweighted maximum class proportion is also o(1) there. Low-p concentration on all primes ≤n was already proved above. In particular for every p in a height range logp=o(sqrt(n)), uniformly, all but o(π(n)) literal factorial primes are non-Wieferich, i.e. have d_q=1. At every fixed radical level k, the source-split marked genus group in the all-level source-Frobenius refinement therefore has rank o(π(n)) and p-adic length o(kπ(n)), while the untwisted rational genus source-split rank is at least π(n)−2.

More generally for fixed ε>0 and logp≤(e−ε)sqrt(n), the nonzero Fermat classes have total weighted mass at least ε/e+o(1) in the high-p branch. A fixed small cutoff αn accounts for weighted mass ∼sqrt(α); choosing α sufficiently small in terms of ε and counting the remaining primes by weight≤1/sqrt(αn) shows that a positive proportion (depending on ε) of all primes ≤n are non-Wieferich. The low-p branch gives even stronger almost-all behavior. This pointwise theorem is not full equidistribution and does not make the cumulative factorial Fermat quotient random.

For a genuine p² owner, λ(U)=Σ_(q≤n) v_q(−n!/c) Q_p(q)=0, while every coefficient is nonzero modulo p. In the height range just proved s=1, so at least two q are non-Wieferich and the marked rational-genus field has exact source Frobenius span z−1 (as defined in the source-splitting refinement). These are arithmetic constraints, compatible with the required deterministic weighted sum being zero. The result does not exclude an actual owner, even in the range studied.


---

## Addendum: All-level pointwise factorial prime Fermat-depth concentration

2 January 2027. Extends the tilted prime-product method for wild Fermat quotients to the higher logarithmic congruence lambda_k(q)=log(q^(p−1))/p mod p^k. This pointwise bound controls the literal-prime source-split genus capacity much beyond the sqrt(n) range of level one, including levels k≈log n and heights exp(o(n/log n)). It applies to every p>n, not only actual exterior owners. No squarefree-infinitude conclusion.

Let p>n be prime, k≥1, Qset all primes q≤n, and define lambda_k(q) as above; let d_q=v_p(q^(ord_p(q))−1). Then lambda_k(q)=0 exactly when d_q≥k+1. The map lambda_k on rational p-units depends on their residues mod p^(k+1) and is a surjective homomorphism of that unit group onto Z/p^k, with each fiber of size p−1. This follows by Teichmuller decomposition and p-adic logarithm; multiplication by p−1 is a unit on the principal-unit logarithm. In particular at most p−1 distinct integers in [1,p^(k+1)−1] have any prescribed lambda_k value (counting only p-units).

Put alpha=1/(k+1)∈(0,1/2] and

    Z_alpha=Σ_(q≤n) q^(−alpha)
             ∼ n^(1−alpha)/((1−alpha) log n).

The asymptotic is uniform in alpha∈[0,1/2] by PNT partial summation: after truncating q≥δ n, PNT is uniform, and the omitted mass is O(δ^(1−alpha)) fraction, uniformly ≤O(sqrt δ), then let δ→0. Sampling q with probability q^(−alpha)/Z_alpha gives uniformly bounded second moment of log(n/q); use fixed-ratio bands as in the level-one proof, where the terms are bounded by O((j+1)² e^(−j/2)) after normalization; q≤sqrt n contributes o(1) even allowing the factor log²n. For each class a∈Z/p^k, let Z_a be its weight contribution and θ_a=Z_a/Z_alpha.

For logp>log³n, uniformly when k≥1 is allowed to vary and k logp / n^(k/(k+1)) is bounded, we have

    max_a θ_a ≤ (k/e) logp / n^(k/(k+1)) + o(1).                    (1)

Indeed disregard classes of mass below any fixed θ0>0. The conditional log-prime mean μ_a=log n−O_(θ0)(1) and variance O_(θ0)(1) hold uniformly in k. Fix η>0 small, and choose

    l=floor(log(p^(k+1)−1)/(μ_a+η)) ∼ (k+1)logp/log n.

Sample l primes independently from this class with the stated tilted probabilities, repetitions allowed. Chebyshev gives probability 1−o(1) that log-product lies between l(μ_a−η) and l(μ_a+η), hence its product P satisfies

    log(p^(k+1)−1)−2η l−O(log n) ≤ log P ≤ log(p^(k+1)−1).

Every tuple in the event has probability P^(−alpha)/Z_a^l ≤ p^(−1) exp((2ηl+O(log n))/(k+1))/Z_a^l.

Consequently the number of such ordered tuples is at least (1−o(1))p Z_a^l exp(−(2ηl+O(log n))/(k+1)). Divide by l! to count distinct products using unique factorization. All these products are below p^(k+1), coprime to p, with identical lambda_k value l a, so their number is at most p−1. Stirling yields

    Z_a/l ≤ exp(−1+2η/(k+1)+o(1)).

Here the o(1) is uniform (l≫log n). Since l/Z_alpha ∼ k logp/n^(k/(k+1)), this proves (1) after choosing η sufficiently small for a desired additive slack, and then taking θ0 smaller than the slack. The assumed bounded ratio ensures the slack can be uniform; when the right side is already greater than one the inequality provides no new constraint. The proof uses only PNT, elementary p-adic group structure and counting.

The low-height branch logp≤log³n is already handled by the all-prime level-one binomial count: every level-k class is contained in a level-one class, and the maximum level-one class has o(π(n)) primes. In particular almost all q≤n then have d_q=1. No restriction on k is needed in that branch.

## Consequences

For any fixed k and ε>0, at every prime n<p≤exp((e/k−ε)n^(k/(k+1))), at least a positive weighted mass of literal small primes has lambda_k nonzero, hence some d_q≤k. In particular for k=1 this recovers the e sqrt(n) endpoint. As before, a positive weighted mass when alpha≤1/2 implies a positive proportion of all small primes, by excluding q≤δ n of arbitrarily small mass and bounding the remaining individual weights.

More strongly, if k logp=o(n^(k/(k+1))) (including fixed k and logp=o(n^(k/(k+1)))), then max θ_a=o(1) in the high-height branch. Since each prime weight is at least n^(−alpha), the class size g≤θ_a Z_alpha n^alpha≤(2+o(1))θ_a π(n), so all but o(π(n)) literal primes have nonzero lambda_k, or equivalently d_q≤k. This includes the low-height branch by the preceding paragraph.

Take k=floor(log n), say. Then n^(k/(k+1))∼n/e and the bound (1) yields some d_q≤k throughout logp≤(1−ε)n/log n for any fixed ε>0; throughout logp=o(n/log n), almost every literal factorial prime has d_q≤k. More generally the uniform inequality above is valid for any growing k with bounded ratio, and this choice optimizes its natural pointwise height scale up to constant factors.

For actual exterior p² owners, the [all-level literal rational genus source-Frobenius theorem](factorial-all-level-rational-genus-depth-ray-composition.md) identifies the maximal marked source-split quotient at level k with ∏_(q≤n) C_{p^(ρ_q)}, where ρ_q=min(k,max(0,d_q−k)). Thus whenever the almost-all d_q≤k conclusion holds, that marked quotient has p-rank o(π(n)) and p-adic length o(kπ(n)), uniformly in the actual primes. Meanwhile the untwisted literal rational genus unramified source-split quotient has rank at least π(n)−2 and p-adic length at least k(π(n)−2), from its exact invariant factors. The contrast becomes very large while remaining compatible with actual square depth. No original owner exclusion follows.


---

## Addendum: Exact multiset entropy improves pointwise higher-digit concentration at growing levels

2 January 2027. Let p>n, k≥1, λ_k on rational p-units as in the higher-digit concentration theorem, and m=π(n). For any prescribed class a modulo p^k, let g be the count of literal q≤n primes with λ_k(q)=a. Put l=floor(log(p^(k+1)−1)/log n), which is ≥1. Products of ANY multiset of exactly l such primes (repetition allowed) are distinct positive integers, all ≤n^l≤p^(k+1)−1, all having λ_k=l a. Every class on the group of p-units modulo p^(k+1) has only p−1 elements. Therefore, if g≥1, exactly

    binom(g+l−1,l) ≤ p−1.

This is stronger near l comparable to m than the earlier bound by ordered tuples divided by l!, which is not sharp when repeated primes are frequent.

Let k~α log n for fixed α>0 and log p~s n/log n for fixed s>0, so l/m→αs. If g/m→w>0, Stirling gives

    (w+αs)log(w+αs) − w log w − αs log(αs) ≤ s.

Thus if s<S_α, where S_α is the positive root of
    (1+αs)log(1+αs) − αs log(αs) = s,
every class omits a fixed positive fraction of the literal primes (uniformly for s bounded within a compact subinterval of (0,S_α)). The root is unique since the left-hand function is strictly concave, zero at s=0, its right derivative tends to infinity and its slope tends to zero. For α=1, numerical brentq gives S_1≈1.84429903834 (α=2 gives 2.81066526745); no decimal certification needed. For s→0 the previous tilted concentration gives max fraction o(1), so the uniform conclusion holds for all n<p≤exp((S_α−ε)n/log n): at least positive fraction of literal q have λ_k(q)≠0, equivalently d_q≤k. In particular the level k~log n endpoint of exp((1−ε)n/log n) improves to exp((1.844…−ε)n/log n), without additional analytic input.

More generally the exact binomial bound useful even very large k. For α→∞, root S_α=log α+loglog α+1+o(1) by expansion (1+x)log(1+x)−x log x=log x+1+O(1/x). If k=(log n)^{1+δ}, δ fixed positive, then α=(log n)^δ, log p=s m with s≈(δ−ε)loglog n, and l/m≈α s. For g≥w m with fixed w>0, log binom(g+l−1,l) ~ w m log(l/g) ~ w δ m loglog n, via elementary product or Stirling; thus g/m≤s/(δ loglog n)+o(1). In particular any k=(log n)^{1+δ} gives a positive nonzero fraction through log p≤(δ−ε)(n/log n)loglog n; if log p=o((n/log n)loglog n), almost all q have d_q≤k (low-height handled by prior theorem). Similarly k=n^δ, log p≤(δ−ε)n gives positive nonzero fraction and log p=o(n) gives almost-all conclusion; when l/m enormous, use lower bound binom(g+l−1,l)≥l^{g−1}/(g−1)! to avoid uniform Stirling errors at huge l. All bounds are pointwise and feed directly into maximal source-split genus formula, but still not owner-rarity, and higher k have increasing depth allowances.


Uniform small-height bookkeeping: for the growing-k corollaries split off log p=o(m), use prior k'≈log n concentration and containment of level-k classes inside level-k' classes (k≥k'). Otherwise pass to subsequences log p≥c m; then l/m≥c k/log n, so the indicated logarithmic lower bound using product of l powers is uniform even when s varies. This avoids assuming l/m large at the smallest p. For fixed α, when k~α log n the original tilted bound directly handles log p=o(m).

For completeness at every actual exterior factorial height log p≤O(n log n), take k=⌈exp((log n)^3)⌉. If log p≥c m, then l/m≥c k/log n and log(l/m)∼log k; for g a positive fraction of m the product lower bound gives log binom(g+l−1,l)≫m (log n)^3 whereas log p=O(m(log n)^2). Thus g/m=o(1) uniformly; for log p=o(m) use level k'≈log n containment as above. In particular at that very large radical level almost every literal prime has d_q≤k, even at every actual exterior prime height. This is a large-level capacity statement only.
