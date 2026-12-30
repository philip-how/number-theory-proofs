# Actual first-phase reciprocal mass from two different marker families

30 December 2026. AI-assisted partial result. Companion to [prime-parameter unit-coordinate survivors](shifted-power-prime-parameter-unit-coordinate-survivors.md), especially §§6–7, and [all-rank native reciprocal-index frontier](all-rank-native-reciprocal-index-frontier.md). The former already disposes of native nonunit phases in the formal unit measure and screens moderate actual nonunit periods on prime samples; it does not assert reciprocal-period convergence over all actual nonunit prime first phases. Here we prove that convergence, more generally for sparse first-phase menus, by combining actual row and target-order marker budgets. We also remove a high-active-coordinate early-phase sector by a one-marker argument. No residual-index factorization, prime-height restriction, or upper count assumption on Wieferich primes is used. Generic unit phases, arbitrary early singleton counts and fixed-shift squarefree infinitude remain open.

Fix coprime integers a≥2,c≠0, a positive exponent n0 for which |a^n0+c| is nonzero squarefree, and a fixed positive integer H. Let b=−c/a^n0∈Q×, so |b|≠1. Consider actual native square-contact primes p odd, p∤ac, with v_p(a^(p−1)−1)≥2, having at least one square contact on n=n0+Ht. Put d=ord_p(a), g=gcd(d,H), s=d/g (the true compressed square period). The hits are exactly one residue class modulo s, and because the seed is squarefree that class is nonzero. Denote its least positive representative by t=t_p∈[1,s−1]. Put h=gcd(s,t), u=t/h, τ=s/h.

By LTE, ord_(p²)(a)=d. Thus b≡a^(Ht) modulo p² and its order there as well as modulo p is τ=d/gcd(d,Ht)=s/h; the reduction on the prime-to-p subgroup is injective. In particular τ≥2. Thus two genuine divisibilities hold:
    p² | a^(n0+Ht)+c,
    p² | num(b^τ−1),                                     (1)
where num denotes the numerator in lowest terms. Both markers are nonzero. The assignment of p to its t and τ is unique; arbitrary additional hit exponents are not counted.

## 1. The two-marker inventory estimate

Let A⊂N be any fixed set and A(T)=#{t∈A:T≤t<2T}. In a dyad T≤t<2T, U≤τ<2U, summing log p over the actual providers with t∈A costs at most
    O_(a,c,H,n0)(min(T A(T), U²)).                         (2)
Indeed the first family of markers in (1) has log absolute values O(T), one per selected t, and the second has log absolute values O(U), at most U different integers τ. For either family, the sum of log p over distinct square divisors of one nonzero integer is bounded by its log absolute value. Fixed small markers are harmless. This uses actual prime-square divisibility, not conjectural distribution of phases.

Suppose on this dyad h≥m(T), with m(T) a positive function. Then s≥m(T)U and p≥s+1. The standard bound 1/φ(s)≪loglog(3s)/s and eventual monotonicity of loglog(3s)/(s log(2s)) turn (2) into
    Σ 1/φ(s) ≪ [loglog(3m(T)U)/(m(T)U log(2m(T)U))]
                         · min(T A(T), U²).                (3)
All uses below have m(T)≥T^δ for some fixed δ>0; bounded T contributes only finitely many primes because each actual first-phase row has finitely many prime factors.

### Sparse parameter menus and small normalized first phases

Assume A(T)≪T/(log T)^γ for fixed γ>0. For any η>0, the native sector
    t∈A,  u=t/gcd(s,t) ≤ (log t)^(γ/2−η)                   (4)
has a convergent sum Σ 1/φ(s). Constant factors on the right are harmless. If γ/2−η<0 the sector is eventually empty unless a constant-factor finite exception, so assume the exponent nonnegative.

Write V=(log T)^(γ/2−η), so h≥cT/V. Set F=T²/(log T)^γ. For U<T^(1/2), use min(F,U²)≤U² in (3); the geometrically summed mass is O(V T^(−1/2) loglog T), harmless. For U>T², min(F,U²)≤F and the geometric sum is O(V/T) up to fixed log factors. On the middle range log(m(T)U)≍log T, loglog(3m(T)U)≪loglog T. Summing over dyadic U, the elementary geometric estimate
    Σ_(U dyadic) min(F,U²)/U ≪ sqrt(F)
gives per T-dyad mass
    ≪ V loglog T/(log T)^(1+γ/2)
      = loglog T/(log T)^(1+η).
This is summable for T=2^j. In particular for prime first phases t, A(T)≪T/log T and nonunit t means gcd(s,t)=t, hence u=1. Every genuine nonunit prime first-phase native provider has Σ 1/φ(s)<∞ over the entire sector, with no restriction on residual index or actual p size. Its formal Haar unit mass was already zero; the new result concerns integer-period mass and applies to all genuine such providers.

### Prime-power first phases and large common component

Fix integers j≥1 and i with (j+1)/2≤i≤j. The sector
    t=r^j, r prime,  gcd(s,t)≥r^i                         (5)
also has convergent Σ 1/φ(s), entirely unconditionally. Here A(T)≪T^(1/j)/log T, m(T)=T^(i/j), and F=T^(1+1/j)/log T. The argument for (3) now uses U<T^(i/(2j)) and U>T³ as power-saving geometric tails. On the middle range sum min(F,U²)/U as above to give
    ≪ T^((j+1−2i)/(2j)) loglog T/(log T)^(3/2).
This is summable including exact endpoint i=(j+1)/2. No assertion is made for weaker common components or for a prime-power parameter survivor theorem.

## 2. Large active coordinates at actual early first phases

For a remaining genuine provider whose phase has gcd h=gcd(s,t), call a prime q|s active if v_q(t)<v_q(s). On an active coordinate the actual forbidden cylinder is t mod q^(1+v_q(t)), avoiding zero. In the sectors below q>t for large t so every such q is automatically active and the cylinder modulus is q itself. For each actual provider select any one such q satisfying the indicated lower bound; providers with no such q are outside this sector.

Let A(T)≪T/(log T)^γ with γ=0 or γ=1 (e.g. all positive integer first phases or prime first phases). For every fixed ε>0 we have unconditionally
    Σ log(2q)/(q−1) < ∞
over the actual selected high-coordinate sector
    t∈A, q≥t² (log t)^(1−γ) (loglog t)^(1+ε).             (6)
With the named independently verified quantitative rational ABC input from [ABC-accelerated strict-singleton demand](shifted-power-abc-accelerated-strict-singleton-demand.md), the exponent 1+ε on loglog t improves to ε. This ABC form gives uniform radical-deficit O(t/loglog t) in fixed shifted-power rows a^(n0+Ht)+c, exactly by the parameter conversion in that note. Each actual square divisor contributes log p to that deficit, so the first-marker log budget is O(T A(T)/loglog T), in place of O(T A(T)).

Proof: on one T-dyad, q≤s≤p−1 makes log(2q)/(q−1)≪log p/q. Divide the first-marker log budget by the lower bound on q in (6), or its ABC version. In both cases the resulting sum is O(1/[log T (loglog T)^(1+ε)]). Sum T=2^k. Bounded t gives finitely many providers. Thus the weighted coordinate-tail premise used in the prime-unit local theorem holds for this subbank alone. One can freeze finitely many of its assigned active cylinders through the squarefree seed by making H a multiple of the relevant coordinate periods, if desired; this does not assert that all remaining native classes can be covered by such cylinders.

## 3. Full-period tail rate for early large periods

Let A(T)≪T/(log T)^γ, γ=0 or 1, and let f(t)→∞ be arbitrary positive (not assumed monotone). On the actual first-phase sector
    t∈A, s≥t² (log t)^(1−γ) (loglog t) f(t)               (7)
we have unconditionally
    (log Y) Σ_(p in sector, s_p>Y) 1/φ(s_p) →0.
The named quantitative ABC input allows omitting loglog t from the lower bound in (7); the conclusion is unchanged. For γ=1 this is precisely a nearly quadratic first-prime-phase cutoff with an arbitrary diverging factor (and without the extra loglog t under ABC). It is a sufficient reciprocal-totient tail condition of the kind in §6 of the prior prime-unit local theorem, for this high-period actual subbank only.

Proof. Use the first-marker bound O(T² w(T)/(log T)^γ), with w(T)=1 unconditionally and w(T)=1/loglog T under ABC. Put V(T)=loglog T unconditionally and V(T)=1 under ABC. Fix M≥1 and discard bounded phases until f(t)≥M. For large Y let T0 solve
    M T0²(log T0)^(1−γ) V(T0)=Y.
This function is eventually strictly increasing and log T0∼(log Y)/2 for each fixed M. On dyads T≤T0, use s>Y, log p≥log s and the decreasing factor loglog(3s)/(s log(2s)); invoking the first-marker budget and summing geometrically up to T0 yields
    O(loglog Y/(Y log Y) · T0² w(T0)/(log T0)^γ)
      = O(1/[M (log Y)²]),
using w(T0)/V(T0)=1/loglog T0. Dyads straddling T0 may be included here with constant factor and same asymptotic bound. On dyads T>T0 use s≥M T²(log T)^(1−γ)V(T) and the same decreasing factor to get per-dyad mass O(1/[M (log T)²]); here `loglog s/log s` at the lower threshold is comparable to loglog T/log T for T sufficiently large relative to fixed M. Summing these dyads costs O(1/[M log Y]). The constants in these asymptotic bounds are independent of M (the starting point of the asymptotics may depend on fixed M). Finitely many discarded phases supply finitely many p and hence no tail. Multiply by log Y, take Y→∞ then M→∞, proving the result.

The proofs do not upper-bound the number of actual first-hit primes. Even a subbank of summably small formal phase mass could hit one genuine early row for every large parameter; no large-modulus rounding transfer is inferred. Generic low-index unit phases and all other unrestricted singletons remain unresolved.

## 4. Arbitrary residual index at very high first-phase owner height

Suppose additionally that a and |c| are multiplicatively independent (so in particular |c|>1). There is a second unrestricted-height sector, with no condition on h or the factorization of either d or residual index (p−1)/d. The only scale is the actual least positive parameter phase t. For A(T)≪T/(log T)^γ, γ=0 or 1, we have
    Σ 1/φ(s)<∞
over the actual native providers with t∈A and
    log p ≥ t^(2/3) (log t)^β,     γ+3β>1                 (8)
unconditionally. Fixed constant factors in the lower bound do not matter. The named independently verified quantitative rational ABC input strengthens the inequality on exponents to γ+3β≥1, including equality. In particular at prime first phases the entire sector log p≥t^(2/3) is reciprocal-summable under the named ABC input. The stronger polynomial exponent sector log p≥t^(2/3+δ), δ>0, has a reciprocal-totient tail of power-saving size as s→∞, unconditionally. None of these bounds assumes that the rank is prime, that the phase is a unit or nonunit, or that the index has a moderate divisor.

For clarity, we reproduce the rank argument. At an actual native contact, a^n≡−c mod p² for n=n0+Ht, and the subgroup generated by a,c modulo p² has size at most 2d, because c lies in the group generated by a and −1 there. Considering all a^u c^v with 0≤u,v≤⌈sqrt(2d)⌉ supplies two equal residues and a nonzero relation with |u|,|v|≤⌈sqrt(2d)⌉. Written a^u c^v=A'/B' in coprime signed numerator and positive denominator, its height log max(|A'|,B') is O(sqrt d), and A'−B'≠0 by independence. Then p²|A'−B'. This gives log p≪sqrt d, hence
    s=d/g ≫ (log p)².                                    (9)
With named quantitative ABC, A' and B' have prime support in the fixed prime divisors of ac, and the radical-deficit bound for the primitive additive triple A',−B',B'−A' gives log p≪sqrt d/loglog d (the signed fixed-rational marker conversion is detailed in [explicit signed-depth ranks](shifted-powers-explicit-abc-signed-depth-ranks.md) and [short-relation lattice branch](plus-three-prime-rank-reciprocal-index-frontier.md#6-short-relation-lattice-branch-at-unrestricted-provider-height)). To apply it uniformly when the chosen relation is shorter than sqrt d, use the increasing bound h/loglog h at its actual logarithmic height h≤C sqrt d; bounded h supplies only finitely many primes. Rearranging gives
    s ≫ (log p)² (logloglog p)²                           (10)
for large p, since d≥c(log p)² already. The fixed g≤H does not affect the lower bound.

For a T-dyad in (8) put L=T^(2/3)(log T)^β. Then log p≫L, and (9) supplies s≫L². The first-marker log budget in §1 is O(T²/(log T)^γ). Using 1/φ(s)≪loglog(3s)/s and the eventual monotone decrease of that bound, then dividing by log p≥cL, gives
    Σ_(p, t∼T) 1/φ(s) ≪ loglog T/(log T)^(γ+3β).
This is summable under the strict condition in (8). Under named ABC the row log budget is smaller by 1/loglog T, while (10) makes the s-lower-bound larger by (loglog T)² because logloglog p≥loglog L=loglog T+O(1). The same weight estimate now gives
    ≪ 1/[(log T)^(γ+3β) (loglog T)²],
summable including equality.

For the power-saving tail claim take 0<δ<1/3 (larger δ gives a subfamily). The lower bounds log p≫T^(2/3+δ) and s≫T^(4/3+2δ) are unconditional. For s>Y and T≤Y^(1/(4/3+2δ)), use s>Y in the weight estimate and log p≫T^(2/3+δ), obtaining per-dyad contribution O(T^(4/3−δ) loglog Y/Y), even using the all-integer row log budget O(T²). Sum geometrically up to that T cutoff. For larger T use the lower bound s≫T^(4/3+2δ) itself, yielding per-dyad mass O(T^(−3δ) loglog T). Summing both ranges gives
    Σ_(p in power sector, s_p>Y) 1/φ(s_p)
      ≪ Y^(−3δ/(4/3+2δ)) loglog(3Y).
This also implies the local tail rate of §3. The argument treats actual very high owner height relative to first phase; it does not assert that every actual owner lies there, nor does small formal periodic mass control their strict-singleton hit count.
