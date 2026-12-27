# Actual depth-two square-root angular separation and source-product precision

AI-assisted partial research note, 27 December 2026; internally checked, not externally refereed. Scope: same-parity +3 rows in fixed imaginary quadratic field, actual square-owner factors. These are exact restrictions on multiplicative angular relations, not an exclusion of arbitrary singleton owners or a proof of fixed-shift squarefree infinitude.

## 1. Actual cross-owner angular separation with the square-root height

Fix d=3 or6, w=sqrt(-d), y=2^e. Let actual distinct same-parity rows have source values z_i=2^(e+i) + w for distinct nonnegative integer offsets i (even dyadic exponents n_i=2(e+i) if d=3, odd n_i=2(e+i)−1 if d=6). For each selected row choose an actual prime p_i≥5 with p_i²|2^(n_i)+3; assume the p_i are pairwise distinct. This is automatic for ordinary p_i greater than the total exponent span, since the ordinary p_i² period is p_i ord_{p_i}(2). Choose the actual integral norm decomposition z_i=ρ_i Γ_i as in the previous +3 cofactor paper:
- d=3 or the principal d=6 branch: ρ_i=θ_i², θ_i=a_i+b_iw, norm θ_i=p_i;
- nonprincipal d=6 branch: ρ_i=θ_i²/2, θ_i=2a_i+b_iw, norm θ_i=2p_i.
Each ρ_i has ideal (P_i²) for one of the split primes above p_i. If the chosen ρ differs by an integral-coordinate unit ±1, the ratio ρ/barρ is unchanged. In d=3, a norm-odd integer-coordinate element has its coordinates of opposite parity, so multiplying by a nonintegral Eisenstein unit produces noninteger coordinates; the integral-coordinate choice in the preceding construction has the displayed square form.

For integer coefficients k_i not all zero define
    K=sum_i |k_i|,   W=sum_i |k_i| log p_i,
    Z=prod_i (z_i/bar z_i)^k_i,
    Q=prod_i (ρ_i/barρ_i)^k_i,
    G=prod_i (Γ_i/barΓ_i)^k_i = Z/Q.
Then the exact lower bound is
    |G−1| ≥ 2 exp(−W/2) − 2 sqrt(d) K/y.             (1)
In particular if K exp(W/2)≤ y/(2 sqrt(d)), then
    |G−1| ≥ exp(−W/2).                               (2)

Proof. The p_i are distinct, and in Q the valuation at the selected split prime P_i is 2k_i. Hence Q≠1. Each term ρ_i/barρ_i equals (θ_i/barθ_i)^2. Let B be the product of θ_i for positive coefficients and barθ_i for negative coefficients, with powers |k_i|, so Q=(B/barB)^2. Its norm is 2^a exp(W), where a=sum of |k_i| over nonprincipal d=6 terms (a=0 for d=3). In d=6 the prime over2 is ramified with (2)=P_2², and the norm-2p_i terms each have exact P_2 valuation one; all other terms have no such valuation. Therefore B0=B/2^floor(a/2) is integral in Z[w], and norm B0=2^(a mod2) exp(W). For d=3 B already has integer coordinates, so no division needed. The rational division does not change Q.

Write B0=x+bw with x,b integers. Neither can vanish because Q≠1. With |B0|²=x²+d b², compute |Q−1|=4|x|sqrt(d)|b|/|B0|². Both factors |x| and sqrt(d)|b| are at least1, and their maximum is at least |B0|/sqrt2. Thus |Q−1|≥2 sqrt2/|B0|≥2 exp(−W/2). This is where genuine depth-two norm factors, rather than arbitrary integral norm divisors, give the square-root exponent. On the source side each ratio z_i/bar z_i has argument 2 arctan(sqrt(d)/(2^i y)), so |Z−1|≤2 sqrt(d) K/y using triangle inequality for angles. Since |Q|=1, |G−1|=|Z−Q|≥|Q−1|−|Z−1|, proving (1)–(2).

There is no assumption on the cofactors being squarefree, only on actual depth≥2 factors and distinct selected primes. This excludes especially close cross-owner angular relations up to weighted log budget W≈2 log y (as long as log K is smaller), twice the naive integral norm height bound. It does not force existence of such a relation. For example when the available T=O(e) labels all have p_i≫e, then every k with W≤2 e log2 has sum |k_i|=O(e/log e). The count of such signed vectors is at most sum_{k≤O(e/log e)} 2^k binom(T+k−1,k)=exp(O(e loglog e/log e))=exp(o(e)), using stars-and-bars and binomial estimates. Thus a plain circle pigeonhole on these candidates cannot guarantee accuracy at the exp(−e) scale needed to contradict (1).

## 2. Low-cost signed products of sources cannot amplify angular precision

Let i range from0 to D (zero coefficients permitted), K=sum|k_i|>0, and P(T)=sum_{i=0}^D k_i T^i. Set r to be the largest number of initial vanishing odd inverse-power moments:
    P(2^(−1))=P(2^(−3))=...=P(2^(−(2r−1)))=0,
with r=0 permitted. Since P is nonzero, r≤D. Each root corresponds to primitive integral linear factor 2^(2j−1)T−1; Gauss lemma shows their product divides P in Z[T]. Its leading coefficient is 2^(r²), so K≥2^(r²). If r=1, also K≥3: K≤2 allows just one monomial or a two-term polynomial with coefficients ±1, neither has positive root1/2. Consequently K≥2r+1 for all r (with strong excess at r≥2).

Let Z=prod ((2^i y+w)/(2^i y−w))^k_i as above, without any ownership assumption. If e→∞, D²=o(e), log K=o(e), then
    h(Z)=(1+o(1)) K e log2,                          (3)
    −log|Z−1| ≤ (2r+1)(e+D)log2 + O(log(2r+2)),      (4)
so the ratio of angular precision to logarithmic Weil height satisfies
    (−log|Z−1|)/h(Z) ≤ (1+o(1))(2r+1)/K ≤1+o(1).    (5)
For r≥2 the upper factor is at most (2r+1)/2^(r²), decaying rapidly. Thus cancellation of higher inverse-power moments among genuine cross-row source elements costs too much height to improve their normalized approximation quality.

Proof of (3). Write Z=A/bar A where A is the product of the integral z_i or their conjugates to powers |k_i| according to sign. Norm A=prod (y²4^i+d)^|k_i|, with logarithm 2 K e log2+O(K(D+1)). Both archimedean conjugates of Z have absolute value1, so h(Z)=1/2 log Norm of the denominator ideal after canceling (A), (bar A). The gcd ideal loss is O(K(D+1)²) in log norm. To verify this, same-row conjugate ideal gcd divides (2w), fixed norm. For distinct i,j, any choice of conjugates has ideal gcd norm dividing gcd(y²4^i+d,y²4^j+d), which divides d(4^|i−j|−1). Weighting ideals by |k_i|,|k_j| multiplies the log-gcd upper bound by at most max(|k_i|,|k_j|). The gcd valuation of the two full products is at most the sum of all pairwise gcd valuations (for nonnegative numbers min(sum a_i,sum b_j)≤sum_{i,j} min(a_i,b_j)). Summing the bounds over the pairs gives O(K(D+1)²), as sum_{j=0}^D (1+|i−j|)=O((D+1)²). This proves (3).

Proof of (4). For large y, define the small analytic logarithm L of the product by the convergent sum of principal small logarithms for the individual factors:
    L = 2 sum_{j≥0} w^(2j+1) y^(−2j−1) P(2^(−2j−1))/(2j+1),
    exp(L)=Z.
All terms through j=r−1 vanish. The first nonzero rational value P(2^(−2r−1)) has absolute value at least 2^(−(2r+1)D), by clearing the explicit denominator. The leading term therefore has absolute value at least 2 d^(r+1/2) y^(−2r−1) 2^(−(2r+1)D)/(2r+1). The tail from j≥r+1 is bounded by C K d^(r+3/2) y^(−2r−3) since |P(t)|≤K for |t|≤1. Their ratio is O(K(2r+1)d·2^((2r+1)D)/y²)=o(1), using r≤D, D²=o(e), logK=o(e). Also |L|≪K/y=o(1). Hence |Z−1|=(1+o(1))|L|, the leading term dominates, and taking negative logarithms proves (4), discarding the favorable positive d factor. This also shows Z≠1 for sufficiently large e in the stated uniform regime.

The degree cost is tight in scale: P(T)=prod_{j=1}^r(2^(2j−1)T−1) has sum of absolute coefficients prod_{j=1}^r(2^(2j−1)+1)=2^(r²)·O(1), and next value P(2^(−2r−1))=(-1)^r prod_{k=1}^r(1−4^(−k)) is nonzero bounded away from zero. Thus higher cancellations are realizable but with the large coefficient cost above.

Both sections are method limitations/structural statements. No arbitrary high ordinary singleton is eliminated.
