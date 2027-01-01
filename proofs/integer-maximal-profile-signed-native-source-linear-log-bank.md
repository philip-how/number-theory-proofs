# Maximal integer repeat profile forces a signed linear-log native-only bank

1 January 2027. Integer-exponent strengthening of prime-index-maximal-frozen-profile-private-source-mass.md. In the integer case the rank-drop and target-native simplex escape directions disappear entirely as compatible ordinary lifts do not require a reduced exponent. No native sparseness, reciprocal sparseness, GRH or abc input in sections 1–3.

## 1. Frozen maximal exact profile: every new factor is native to the original base only

For the fixed A_n=2^n+3, suppose there is a finite eventual global upper bound B on the number of distinct repeated odd prime factors, and take a sufficiently late actual row n0 attaining B. (If the actual count is bounded, take B to be its eventual maximal value so such rows exist.) Let the repeated primes be p_i at exact depths e_i≥2, i=1,...,B, freeze
    D=lcm_i ord_{p_i^(e_i+1)}(2),
and consider all signed integer n≡n0 modD. For n<0 replace A_n by its positive odd numerator
    A_n^*=3·2^|n|+1.
For n≥0 take A_n^*=2^n+3; all values have log A_n^*=|n|log2+O(1). This denominator clearing changes no odd prime valuations. The old exact p_i depths are therefore retained throughout the signed AP. Let the fixed palette P contain the p_i and all odd prime divisors of D (plus any fixed exceptional primes). The latter primes may occur at varying depths, but only exact1 outside the old owner set: another repeated prime would transfer with its old depth to arbitrarily late positive n in the same old AP by CRT/order periodicity, violating the global cap.

Now let q∉P be any prime factor of any signed A_n^* in this AP. It is a genuine actual positive supporting prime, because the tame congruence 2^n≡−3 modq can be translated to arbitrarily large positive exponents; q≠2,3. It has exact depth1 by the same transfer argument. If q is ordinary to base2 then q∤D permits the usual CRT/lift augmentation of the frozen old profile: retain n modD and n mod d_q, where d_q=ord_q(2), and choose one suitable wild digit modulo q (then avoid the next digit) to make the actual new repeat have any desired exact depth. This works also if n is negative or nonreduced, and supplies arbitrarily late positive exponents. Contradiction. Hence Q_q(2)=0.

If also Q_q(3)=0 then the tame contact would already be a square contact: raise 2^n and −3 to q−1 modulo q². Their reductions modq agree, and both (q−1)-st powers 1 modulo q² force equality modulo q² by the unique Teichmüller lift (equivalently divide the two and use binomial expansion). This also holds for negative exponent n because 2 is a q-unit. Another contradiction. Thus EVERY nonpalette factor is genuinely native2-only with Q_q(2)=0, Q_q(3)≠0, and exact depth1. This removes both other escape branches of the reduced prime-index theorem without a count assumption.

The same conclusion follows directly from a fixed signed exact-profile AP on which no new compatible integer repeat can be adjoined; it does not require global boundedness if one assumes that exact nonaugmentability instead. For global boundedness the nonaugmentability is automatic at an attained maximum.

## 2. Unconditional rank-two mass extraction on all signed exponents

Let V(Y) count ALL actual positive supporting primes q≤Y with Q_q(2)=0 and Q_q(3)≠0, not just the bilateral subset. We prove
    liminf_(Y→∞) V(Y)/logY ≥ 2/(D log2),                  (1)
    liminf_(Y→∞) [Σ_(q in this bank,q≤Y) logq]/(logY)^2 ≥ 1/(D log2).         (2)

The elementary rank-two supporting inventory, already used in the prime-index source mass argument, says for all supporting q
    Σ_(d_q≤T) logq ≪ T^(3/2).
For completeness, 2 and −3 belong to the cyclic group <2 modq> of size d_q. The (L+1)^2 residues 2^i(−3)^j for 0≤i,j≤L, L=⌈sqrt T⌉, must collide when d_q≤T. Thus q divides a nonzero integer difference 2^u(−3)^v−2^s(−3)^t with exponents bounded by L and multiplicative independence; after factoring units, q divides one of O(L²) fixed nonzero integers of the form 2^i 3^j±1 or 2^i±3^j with nonnegative i,j≤L, each log absolute value O(L). Their full product has log O(L³), proving the distinct-prime inventory. Dyadic partial summation yields
    Σ_(d_q≤T) logq/d_q ≪ sqrt T.

Consider all n in the signed AP with |n|≤X. For each q∉P of d_q≤2X, a single tame class mod d_q gives at most 2X/d_q+1≤4X/d_q occurrences in this entire signed interval. Its depth is exactly one. Hence total low-order nonpalette logmass, summed over all these rows, is O(X^(3/2)); this uses no V count hypothesis. The old owner profile is frozen, and palette primes outside it are at most exact1, so total palette mass is O_P(X).

For any fixed 0<θ<1, there are (2(1−θ)/D)X+O(1) AP rows in θX≤|n|≤X, each log A_n^*≥θX log2+O(1). If a row has no nonpalette source q with d_q>2X, its full log size must be paid from the low-order/palette mass. Hence at most O_θ(√X) rows in this signed sample lack such a source. On every remaining row choose one such q. All chosen q are DISTINCT across the entire signed interval, not just within each sign, since any shared tame contact would require d_q dividing a nonzero difference of absolute value≤2X. They belong to V and have height ≤3·2^X+3. We deduce
    V(3·2^X+3) ≥ [2(1−θ)/D−o(1)] X.
Let θ→0, substitute arbitrary X=log_2((Y−3)/3), and obtain (1).

For (2), the sum of log A_n^* over all |n|≤X AP rows is (log2) X²/D+O_D(X); the low-order and palette contributions are o(X²). All the remaining high-order q count exactly once globally and have exact1 valuations. Therefore their total log mass is at least (1−o(1))(log2)X²/D, proving (2) at arbitrary large Y. This also shows that the bank cannot consist exclusively of tiny q in this prefix.

## 3. Finite union density, conditional unbounded repeat count, extremal rigidity

Exactly the same proof works for any finite union of frozen maximal signed APs with (possibly different) fixed profiles. Take the union of their finite palettes. Distinct physical rows are counted once, and the native2-only conclusion for outside this common palette still holds. If the union has periodic density η, the coefficients in (1) and (2) become 2η/log2 and η/log2 respectively. One may take the supremum of these densities over finite unions of all maximal-profile APs, because the bounds hold for each individual finite union. No claim this supremum equals a natural density of all maximal rows.

In particular V(Y)=o(logY) is incompatible with existence of ANY finite eventual global cap B on distinct repeat count of 2^n+3. Thus under that explicit sparseness premise, arbitrarily many distinct repeat primes coexist on arbitrarily late actual rows. This is not merely B=1 (which for +3 is already ruled out by simple finite witnesses 5²·7²|2^17+3 and their recurring AP). No conclusion the premise holds, nor squarefree infinitude.

If in the fixed-D case V(Y)∼(2/(D log2))logY, then the proof also gives an extremal rigidity statement: density-one of signed AP rows in θX≤|n|≤X have exactly one high-order native2-only source q>d_cut with d_q>2X, and this source satisfies logq=(1−o(1))log A_n^*. Indeed over the full signed prefix, all high-order sources are distinct, and their total number at most V(3·2^X+3)=(2/D+o(1))X, while at least (2/D−o(1))X rows have one (apply the previous conclusion for fixed θ→0). Hence any extra source beyond one per row costs o(X) exceptions; the low-order/palette total log mass o(X²) implies it is o(X) on density-one rows, by Markov with a slowly vanishing threshold. This yields the displayed near-full mass giant simplex outside the old repeats. No assertion of its impossibility.

## 4. Varying maximal profiles, named owner-height input

For a global finite cap B and arbitrary actual maximal positive rows n∈(X,2X] with no fixed palette, [cubic-deficit note](bilateral-maximal-repeat-cap-cubic-source-deficit.md) implies the product S_n of all ordinary2 simplex factors satisfies S_n≤∏p_i. The named classical rational abc radical estimate already used in repository implies
    Σ_i (e_i−1)log p_i=o(n)
uniformly over actual repeat owners, since rad(2^n+3)≥(2^n+3)^(1−o(1)). Therefore Σ_i e_i logp_i=o(n), log S_n=o(n). Every other factor of 2^n+3 is a native2-only exact-one prime: depth one is automatic outside repeated owners, and common native contradicts depth one. These carry (1−o(1))n log2 on every maximal row. The low-order V mass bound O(X^(3/2)) over the whole interval applies exactly as before, so all but O(√X) actual maximal rows have a V factor with d_q>X, all distinct across integer dyad. A corresponding full-prefix [θX,X] count yields liminf V(Y)/logY≥λ/log2 if maximal positive integer rows have lower natural density λ>0 (limsup with upper density). Signed profile AP version in sections 1–3 is unconditional and already doubles the coefficient for any fixed periodic union, whereas this varying-profile statement uses named abc and actual varying count.

The unrestricted private repeat branch on individual rows is not eliminated. All conclusions concern a finite global cap or exact nonaugmentability of a profile on a frozen AP, never the presence of a single repeated prime on an arbitrary row. No fixed-shift squarefree infinitude.
