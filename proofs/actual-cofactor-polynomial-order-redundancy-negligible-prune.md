# Actual small-cofactor polynomial order redundancy, with negligible-prime prune

1 January 2027. A direct structural restriction on the surviving high-factor-count small-M branch: not only many primes, but polynomial redundancy among their actual multiplicative orders, hence a polynomially depressed Carmichael exponent. Uses no H, no bound on factor count, no ELP strip. Does not by itself eliminate the high-overlap branch.

## 1. Order overlap moments by Euler product

Fix independent A,T modulo sign, support-coprime primes. For any squarefree d let D_q be joint order of A,T modq, D(d)=lcm_{q|d} D_q, and define

    O(d)= (prod_{q|d} D_q)/D(d),  O(1)=1.

This is integral and monotone under divisibility because appending q multiplies O by gcd(D(d),D_q). For actual d|A^n−T, T=A^n modd, D(d)=ord_d A, and all prime phases compatible.

Rank-two collision inventory #q~P,D_q≤H≪H^{3/2} gives
    Σ_{q∼P} 1/D_q ≪P^{1/3},    Σ D_q^−1/2≪P^{2/3}.
Thus Euler products ∏_q(1+q^−σ/D_q^s) converge when s=1, σ>1/3 or s=1/2, σ>2/3. Hence (for absolute cap X^κ and d≤P with P≤X^O)
    Σ_{d≤P squarefree,O(d)≤X^κ} D(d)^−1 ≪_ε X^κ P^{1/3+ε},
    Σ_{d≤P squarefree,O(d)≤X^κ} D(d)^−1/2 ≪_ε X^{κ/2}P^{2/3+ε}.       (1)
Indeed D(d)^−s=O(d)^s∏ D_q^−s and apply Rankin to the convergent Euler product. No compatibility condition needed, so valid for actual compatible upper tuples too.

## 2. Negligible-prime prune and tiny-power cross-graph enumeration

Let n∼X, L=log X, l=log L, m=log l. Put a_X=m/(2l)>0, K=2^{a_X}, and choose
    Y0=ceil(max(3,(K/(K−1))^(1/a_X)))=L^{2+o(1)}.
On density-one integer rows and relative-density-one prime rows the product of distinct actual p≤Y0 dividing A^n−T has log o(L): by phase count (BT on prime rows since D_p≤p≤Y0 polylog and the prime phase is reduced or absent), expected log mass is
    ≪Σ_{p≤Y0} logp/φ(D_p) ≪Y0^{1/3+o(1)}=L^{2/3+o(1)}.
For integer rows same with D_p and additive error negligible. Markov e.g. threshold L^.9 gives deleted mass ≤exp(L^.9)=X^o outside o(X/log X) prime rows. All small supports finite excluded. Thus remove these primes from simple actual S without polynomial mass loss.

Consider any selected squarefree d from remaining primes>Y0, with X^α≤d≤X^γ, fixed 0<α≤γ<1. Cross graph direct p→q if p|D_q; upper primes have no outgoing edge, lower all reachable backwards. Upper product U, lower W, D_up upper lcm. Upper gcd(u,D_all)=1, lower product divides D_all, so actual phase fixes n modW and j=(aV−β)/n in one residue class modW (all lower p>Y0>|β|). This is prior cross argument but no stretched-log roughness assumption is needed.

For fixed upper prime roots unfold a rooted forest with children all odd primes >Y0 dividing each D_p. Each child divides p−1, is ≤(p−1)/2, and product of distinct children ≤(p−1)/2. Actual lower sets embed into rooted connected subforests by choosing one parent for each lower vertex. Let F(p)=#rooted connected subtrees containing p; recursion F(p)=∏_{child q}(1+F(q)). Inductively F(p)≤p^{a_X}/K: true leaf as p>Y0; for each child q, q^{a_X}≥K/(K−1), so 1+q^{a_X}/K≤q^{a_X}; product ≤((p−1)/2)^{a_X}≤p^{a_X}/K. Hence all lower tuples ≤U^{a_X}. Root occurrence duplicates overcount harmlessly. Furthermore per forest layer sum of log weights ≤log U by child product bound; depth ≤O(log U) since children at most half parent. Thus log d≤O((log U)^2), giving log U≥c_α√L. This lower bound is used only in low j-choice sector.

Low D_up<4X/U: CRT on u and phase D_up, count O((1+J/W)(1+X/(U D_up))) per tuple (J=O(X^δ), bounded gcd(j,u)|β). Small-order additive absorbed through reciprocal sum and threshold D_up<4X/U. If J/W≥1 and selected d has O(d)≤X^κ, use (1) on upper tuple (O(u)≤O(d)) and lower multiplicity U^{a_X}, yielding
    ≪ X^{1+o} J X^κ (UW)^−2/3
because W≥1 and U^{a_X}=X^o, with fixed ε margins. If J/W<1, ignore overlap cap and use previously verified general rank-two joint reciprocal-order mean, valid for all moduli:
    Σ_{u≤z}1/D(u) ≪ z exp(−c B(z)), c<2/3, B(z)=log z log_3 z/log_2 z.
[See proofs/rank-sensitive-joint-order-reciprocal-average.md.] Taking c=.6 gives total ≪X U^{a_X} exp(−.6 B(U))≤X exp(−.09 B(U)) for large X, since logU between cα√L and L, hence B(U)/logU≥(1−o(1))m/l and a_X=.5m/l. This is o(X/logX), even polylog band summation, as B(U)≫√L m/l. No polynomial-saving claim in this sector.

High D_up≥4X/U: ignore lower vertices and their j residue restriction, use composite hyperbola on u, gcd(u,D_up)=1, D_up≤u<X. This gives per upper tuple X^o(1+J√(X/(U D_up))). Sum (1) and U^{a_X} lower multiplicity:
    ≪X^o [U + J√X X^{κ/2} U^{1/6+ε}].                        (2)
When using fixed k prefix with compatible moments instead, replace low exponent 2/3−κ/logP by a_m≥a_k, high exponent1/6+κ/2 by c_m≤c_k, and use no X^κ factors; constants o relative U because m bounded. The low no-J sector still handled either by these moments or generic mean above. Group U,W in dyads (bounded-k prime bands for fixed prefixes); all band counts polynomial in log X. This handles internal cross-order edges without ELP.

## 3. Actual singleton order-overlap necessity

Fix any δ0<1/3 and ε>0. Actual rational residue V|A^n−T, aV≡β modn, aV≠β, V≤n^(1+δ0), with fixed finite rational residue menu. Assume either V squarefree, or V has only one repeated prime q^h, h≥2; let S be squarefree simple part (equal V if squarefree). On density-one prime rows we prove
    O(S)>n^[(2−5δ0)/3−ε].                                      (3)
For squarefree V proof also on density-one integer rows; sole repeated screen valid integer rows too with tame bound and no primality used, so same conclusion possible there. State prime rows sufficient.

Partition j into small fixed exponent bins upper δ and lower j≳X^{δ−η}, δ≤δ0+O(η)<1/3, so actual V≫X^{1+δ−η}. Prior all-status repeated screen q^h≤X^(6δ/5+small) (proof in proofs/actual-repeated-anchor-compatible-rough-simple-cofactor.md) gives S≫X^{1−δ/5−small}; squarefree S larger. Remove primes≤Y0 by §2, mass X^o loss only. Prior prime smoothness (proofs/bilinear-hyperbola-actual-divisor-polynomial-smoothness.md) q|V⇒q≤X^(1.5δ+small) holds because δ<1/3.

Suppose O(S)≤X^κ, where κ is fixed slightly below (2−5δ)/3. Choose κ so κ>(2/9)δ (possible uniformly δ<1/3 since upper threshold≥1/9 and (2/9)δ<.0741), and with fixed slack below upper threshold. For larger requested ε can use a smaller ε first. Set generic α slightly above (3/2)(δ+κ), fixed K0 large, and prefix thresholds α_k slightly above δ/a_k (k≤K0) with a1=2/3, a_k=(6k+2)/(11k). Then α>all α_k because κ>(2/9)δ. Moreover α approaches below 1−δ, hence <1 and <1−δ/5; selected full simple product after negligible prune certainly crosses X^α.

Sort primes decreasingly, stop first prefix reaching X^α_k if k≤K0. Use fixed-k compatible moments and graph as in proofs/phase-compatible-rough-order-moments-actual-cofactor.md, all low/high bounds as in no-strip theorem: γ_k≤1.5δ (k1), ≤3δ (k2), ≤11kδ/(6k−4) (k≥3), plus tiny margins, so γ_k<1, δ+c_k γ_k<1/2, α_k a_k>δ. For no-J low sector use §2 generic mean. If no crossing through K0, continue until first prefix reaching X^α, length>K0, modulus exponent γ≤α(1+1/K0). The generic overlap moments (1), graph §2 apply. Low J/W≥1 bound X^{1+δ+κ-(2/3)α+o}=o(X) by strict α. Low J/W<1 always negligible by generic mean and lower U floor. High exponent δ+κ/2+γ/6 approaches δ+κ/2+(δ+κ)/4=5δ/4+3κ/4<1/2 precisely κ<(2−5δ)/3. Also γ<1. Choose finite K0 large and tiny margins. Thus all hypothetical overlap-capped S excluded off negligible density prime rows. Finite bins and exponent slack convert to (3).

For +3 fixed (or odd C>1, A=−2,T=C), M_r full actual nonprivate part ≡C+2 modr and >C+2 on fixed mismatch AP. At true singleton, M is either squarefree (repeated prime private) or sole repeated nonprivate. Hence on relative-density-one prime rows,

    M_r≤r^(4/3−η)  and true singleton  ⇒  O(S_r)>r^(1/9−ε)

for every fixed η,ε>0 (even stronger with δ0=1/3−η). S_r is its simple part. This necessity is factor-count independent, substantially stronger arithmetic profile than merely ω(S)>log^1/4 r.

Let Carmichael exponent λ_C(S)=lcm_{q|S}(q−1) for squarefree S. At each rational prime ℓ the exponent of O(S) is Σ_q v_ℓ(D_q)−max_q v_ℓ(D_q). Since D_q|q−1, and sum-minus-maximum is monotone in each coordinate, O(S) divides ∏(q−1)/λ_C(S). Thus λ_C(S)≤φ(S)/O(S)<S/O(S): true small singleton nonprivate simple cofactor necessarily has a polynomially depressed universal exponent.

This is actual multiplicative order redundancy necessity, not proof that such profiles cannot occur. Pollack, Small values of Carmichael's λ-function, arXiv:2606.19132, Theorem1.1 table1 (primary https://arxiv.org/html/2606.19132v1, lines 62–85), provides a generic subpower rarity bound for λ(s)≤s^{1−constant}, insufficient to offset polynomial candidate inflation X^δ. No claim that H follows, or fixed-shift squarefree infinitude.

## 4. Whole nonprivate mass recurs at a sublinear earlier same-shift and reciprocal index

Specialize to fixed odd C>1, A=−2,T=C, odd prime row r on mismatch AP, M=M_r actual full nonprivate part. Every p|M has A in <T> modp, and T=A^r, so gcd(r,D_p)=1 (otherwise order of A^r would be smaller). Also p≠r for all large r because 2^r+C≡2+C≠0 modr then. Therefore gcd(r,ord_(p^h) A)=1 at every actual depth, since lifted order differs from D_p only by a p-power. Thus gcd(r,D_M)=1 for D_M=ord_M A. At true singleton, either M squarefree with S=M, or sole repeated prime q^h in M and simple S=M/q^h. Then

    D_M ≤ D(S) q^h ≤ M/O(S)

(the q^h factor omitted if squarefree; order mod q^h≤φ(q^h)≤q^h and prod D_p≤S). Apply (3): for fixed δ<1/4, any such M≤r^(1+δ) off negligible prime-row sets has

    D_M < r^[(1+8δ)/3+ε] < r/2

with ε sufficiently small. D_M>1 for large r since order 1 would force M|A−1 fixed, incompatible with M≫r. Reduce r modulo D_M; choose positive odd representative r0≤2D_M (if D_M even the first representative is already odd; if D_M odd adjust by D_M when needed). Then r0<r and A^{r0}≡A^r=T modM, hence ENTIRE original actual M_r divides 2^{r0}+C, including every simple factor and full repeated power if owner nonprivate. No assertion that those valuations stay exact or that r0 prime. Likewise inverse exponent 1≤m<D_M satisfying rm≡1 modD_M gives T^m≡A modM; thus M divides reciprocal C^m+2 at sublinear positive m. This is a direct common-modulus recurrence of the whole actual nonprivate mass (rather than separately recurring primes with unrelated periods), not just a congruence projection. It is stronger than the earlier q^h-only recurrence (which separately followed from repeated-power smallness), and says the entire small M profile cannot be new as a simultaneous contact at the original row. For a true private singleton the owner is outside M and not transferred. Neither earlier row is claimed to have the same full nonprivate part, and this recurrence does not itself imply rarity or squarefreeness.
