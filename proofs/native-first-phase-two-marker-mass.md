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

## 5. Unit first phases: reciprocal least phase, small quotient, and the low-index prime graph

This is a different sector from the nonunit two-marker budget of §1. It uses actual reciprocal contacts and does not assume an order index factorization, a native-bank count, or an equidistribution theorem for discrete logarithms. Generic unit phases remain outside the new conclusions.

Retain the squarefree seed, fixed anchor H, and native providers of the main note. Put A=a^H and b=−c/a^n0. Suppose the actual first positive parameter phase t is a unit modulo its compressed period s. Then ord_(p²)(A)=ord_(p²)(b)=s, because b≡A^t and gcd(t,s)=1. Write r∈[1,s−1] for the inverse of t modulo s (the reciprocal least positive phase). These are genuine simultaneous square contacts:
    p² | num(A^t−b),    p² | num(b^r−A).
If t=1 or r=1 both equal1, and such p divide the one fixed nonzero numerator A−b and may be omitted. For the remaining t,r≥2 define
    λ=(tr−1)/s ∈ N.
Both t,r are strictly less than s. The assignment of p to (t,r,λ) is uniquely determined by its actual phases and period.

### Reciprocal pair moment without a height or index restriction

Let t,r range in fixed sets with dyadic counting bounds
    # {t∼T allowed} ≪ T/(log T)^γ,
    # {r∼R allowed} ≪ R/(log R)^δ,
where γ,δ≥0 fixed. Write z=(γ+δ)/2. For every ε>0,
    Σ_p (log t)^z/[tr (loglog t)^(1+ε)] < ∞.              (9)
In particular Σ_p 1/(tr)<∞ whenever z>0, for example when at least one actual least phase is prime. With the named quantitative rational ABC input the exponent 1+ε in (9) improves to ε.

Proof: the total log p weight in a (T,R) dyad is
    ≪ min(T²/(log T)^γ, R²/(log R)^δ),                    (10)
by the two distinct actual markers. The named ABC radical-deficit bound for signed fixed rational S-unit differences improves each marker budget by the corresponding 1/loglog T or 1/loglog R. To see that no new variable-support premise is needed, clear the denominator of b in the first marker; in the second write b=B1/B2 in lowest terms and clear B2^r. The gcd of the first two signed terms in each additive triple is bounded by a fixed constant (divide it out), their prime support is fixed, and the logarithm of their largest magnitude is O(t) or O(r). The same checked rational ABC parameter conversion as in §§1–2 applies. The original square divisors outside finitely many fixed primes contribute to the radical-deficit log mass. No number-field ABC is being used.

Every relevant p≥s+1>max(t,r), so its log weight can be divided by at least c log(max(T,R)). On the middle range T^(1/2)≤R≤T², both log heights are comparable to log T. Summing (10)/(TR log T) over dyadic R and using the geometric sum with crossover at R≈T (log T)^((δ−γ)/2) gives
    Σ_(p,t∼T,R in middle) 1/(tr) ≪ 1/(log T)^(1+z).
Explicitly, on this range sum min(F,R²/(log T)^δ)/R, with F=T²/(log T)^γ; it is O(sqrt F/(log T)^(δ/2)). The outer ranges use min≤R² for small R and min≤T² for large R and cost O(T^(−1/2)) up to fixed log factors by geometric summation. Bounded phases contribute finitely many p. With ABC the middle bound has an additional factor 1/loglog T. Multiplying by the weight in (9) and summing over dyadic T proves both versions.

Consequently the reciprocal-totient mass Σ_p 1/φ(s) converges on the same actual sparse-phase pair sector whenever
    λ ≤ (log t)^(z−η)   for some fixed η>0.                (11)
One may instead take λ≤(log t)^z/(loglog t)^(2+ε) unconditionally, improving the denominator exponent to 1+ε under the named ABC input. Constant factors are harmless. Indeed 1/φ(s)≪λ loglog(3tr)/(tr) from s=(tr−1)/λ, and the middle-R dyad calculation above adds only loglog T to the corresponding weight. The outer ranges still have a power saving even after this polylogarithmic λ factor: loglog(3TR)/log(max(T,R)) is bounded there by O(loglog T/log T) for R≥T, and similarly for R≤T because log p≥log T. This gives the assertions directly by summation or (9) on the middle range. In particular for one prime least phase and the other unrestricted z=1/2; for both prime phases z=1. The quotient λ is the exact positive integer from the reciprocal pair, not an arbitrary tolerated difference of exponents.

### Sharper low-index unit sector from a prime graph relation

There is a stronger unconditional conclusion when t is prime and the residual index is small. Let k=(p−1)/d as in the earlier all-rank frontier, g=gcd(d,H), so d=gs and g divides the fixed H. Let δ=0 if the inverse phase r is unrestricted, or δ=1 if r must also be prime. For every fixed ε>0 the sector
    t prime,   k λ ≤ (log t)^(1+δ−ε)                     (12)
(with the stated choice of δ) has convergent Σ_p 1/φ(s). This is a genuine unit-phase, moderate low-index screen: it improves (11) to a larger λ range at small k. No conditions on the factors of d or k are imposed beyond (12). Constant-factor bounds in (12) are equivalent for this conclusion.

Proof. Set M=(log T)^(1+δ−ε); we may assume the exponent nonnegative, the other case being eventually empty. For t∼T the permitted products kλ are at most C M. Since both factors are positive, both are polylogarithmic in T. First omit inverse-phase dyads R<T/(log T)^4 or R>T(log T)^4 by (10) and geometric summation. Indeed λ≤C M gives 
    1/φ(s)≪ M loglog(3TR)/(TR),
while log p≥log(max(T,R)). For lower R the total mass over these dyads is O(M loglog T/(log T)^5); for upper R it is O(M loglog T/(log T)^6) using the prime t row budget T²/log T. Both bounds are summable since M≤(log T)^2. Thus only O(loglog T) middle R-dyads remain.

For fixed k,λ,g,t in the middle range, the actual relation between primes and phases is
    p=gk(tr−1)/λ+1.
The case λ=gk is impossible because it gives p=tr with t,r≥2. Otherwise t,λ are coprime since t is prime and λ is polylogarithmic. Write r=r0+λ j with 1≤r0≤λ the inverse of t modulo λ, using r0=1 when λ=1. Then on each such dyad j runs over an interval of length Y≈R/λ, and
    p=gkt j+C,    C=gk(tr0−1)/λ+1 ∈ Z.
For δ=1 we require also that r0+λ j is prime. The two forms have determinant λC−gkt r0=λ−gk≠0. For δ=0 only the first prime form is needed. Both forms are positive in the interval and all actual prime values exceed Y^η for any fixed sufficiently small η>0, since r≥R and p>s>r. The mere existence of such a prime pair bounds the provider count; we impose no additional order or native conditions in this upper bound.

The standard dimension-(1+δ) Selberg upper sieve gives, uniformly for these coefficients,
    # admissible j ≪ (R/λ)(loglog T)^C/(log T)^(1+δ),    (13)
with a fixed exponent C (fixed anchor and ε). For precision this is the ordinary linear-form upper-bound sieve used in the earlier [all-rank reciprocal-index frontier, §5](all-rank-native-reciprocal-index-frontier.md#5-low-index-rank-graph-with-subexponentially-smooth-cofactor-of-the-largest-prime) and [reciprocal-rank graph cutoffs](fermat-reciprocal-rank-cutoffs.md), here applied to two general affine linear forms rather than q and kmq+1. One can see its uniformity as follows. Ignore primes dividing B=6λgkt(λ−gk) and sieve with other primes ℓ≤Z=Y^η. There are exactly ν=1+δ forbidden residue classes modulo ℓ, distinct when ν=2 by the nonzero determinant, and local density ν/ℓ. For squarefree d supported on these good primes their Chinese-remainder solution count in the interval has main term Y ν^ω(d)/d and error O(ν^ω(d)). The classical Selberg quadratic upper-bound weights supported on d≤D=Y^(1/16) give main Y/G(D), with G(D)=Σ_(allowed d≤D)∏_(ℓ|d) ν/(ℓ−ν). Its lower bound is ≫(log Z)^ν ∏_(ℓ|B,ℓ>3)(1−ν/ℓ): in the full product normalize the divisor weights, whose mean log d is Σ_(ℓ≤Z) (ν/ℓ)logℓ≪log Z. For small fixed η, Markov keeps at least half the product below D. The usual minimizing Selberg coefficients satisfy |weight_d|≤∏_(ℓ|d)(1−ν/ℓ)^−1≤d, by the truncated positive-sum formula for those coefficients. Thus the quadratic rounding error is O(D^6) using ν^ω([d,e])≤de, negligible. The omitted-prime inverse product is ≪(loglog T)^C because |B|≤T^C': split its primes at log T and use Mertens below, while above the number of divisors is O(log T/loglog T). Finally log Z≈log Y≈log T in the middle R range; (13) follows. This proof never presumes the prime-pair asymptotic.

There are O(T/log T) prime choices of t, and only finitely many g|H. Multiply (13) by this t count, and then the reciprocal-totient weight ≪λ loglog T/(TR); the λ factor cancels. The number of positive integer pairs k,λ with kλ≤C M is O(M log(2M)), by summing floor(C M/k). Thus after summing those pairs and the O(loglog T) middle R-dyads, the whole reciprocal mass in a T-dyad is at most
    O( M (loglog T)^C/(log T)^(2+δ) )
with a possibly larger fixed C. Since M=(log T)^(1+δ−ε), the dyadic sum converges. This proves (12).

All three conclusions concern actual least phases and actual native square providers, not formal unconstrained discrete logs. For (12) no named ERH or ABC is required. They do not bound the number of actual first-hit primes covering the prime parameter sample. In particular the generic unit phase with reciprocal quotient λ of order t is not controlled, even at small index k. No fixed-shift squarefree-infinitude or general Wieferich count claim follows.

## 6. Direct actual-row deletion for small reciprocal/target phases, at arbitrary square-divisor depth

Unlike the formal reciprocal-mass estimates above, the following counts the **genuine prime parameter rows actually hit** by the specified small-direction sector. It is valid for both ordinary and native owners at arbitrary depths e≥2, without a fixed upper bound on e. It also extends the prior [nonunit native small-target-order screen](shifted-power-prime-parameter-unit-coordinate-survivors.md#7-additional-nonunit-first-phase-period-and-height-screen) to all actual depths and to the genuine reciprocal direction in the unit branch.

Keep the fixed squarefree seed n0, anchor H, A=a^H and b=−c/a^n0. For any actual p^e contact on n0+Ht, e≥2, p odd, p∤ac, not necessarily native, put s=ord_(p^e)(A) (the true compressed period at this depth). The hits are a unique residue class modulo s, with nonzero least positive representative t∈[1,s−1] since the seed avoids p². Thus b≡A^t modulo p^e. Consider only witnesses for which this least positive representative t is a prime in N/2≤t≤N. Define a genuine direction index j≥1 as follows:

* If gcd(t,s)=1, let j be the inverse of t modulo s in [1,s−1]. Then b^j≡A modulo p^e, so p^e divides the numerator of b^j−A.
* Otherwise, primality of t gives gcd(t,s)=t. Put j=s/t≥2; this is the exact order of b modulo p^e, and p^e divides the numerator of b^j−1.

Both rational marker families have nonzero numerators for all positive j. Indeed |b|≠1 by coprimality of a,c and positivity of n0; and b^j=A would imply |c|^j=a^(n0 j+H), again impossible by coprimality. Their log absolute numerator sizes are O_(a,c,H,n0)(j) after clearing fixed rational denominators (or their j-th powers).

For Y≥2, the number of distinct prime parameters t∈[N/2,N] admitting **any** such actual p^e witness with direction j≤Y is at most
    O(Y²/log N).                                         (14)
If we count only witnesses whose direction j is itself prime, the bound improves to
    O(Y²/[log(2Y) log N]).                               (15)
Both are unconditional. With the named independently verified quantitative rational ABC input already used in the signed rational marker budget in §5, these improve respectively to
    O(Y²/[loglog(3Y) log N]),
    O(Y²/[log(2Y) loglog(3Y) log N]).                     (16)
The constants depend only on fixed bases and anchor, not on p,e,Y,N.

**Why the count is uniform over arbitrary depths.** For a fixed p, all contact classes at varying depths are nested whenever both are nonempty. If two depths have two least positive representatives t1,t2∈[N/2,N], take the lower depth, whose period exceeds its own least representative and hence exceeds or is strictly greater than N/2. Both representatives solve that lower-depth congruence; their separation at most N/2 forces equality. Thus each p can hit at most one distinct first-phase parameter in this dyad even across all depths. Select one witnessing depth and direction per prime p among the relevant witnesses. At that depth
    p^e ≥ s+1 > t ≥ N/2,
since the group order modulo p^e is less than p^e. Therefore e log p≥log(N/2). Charge this full weight to the corresponding actual nonzero numerator marker above; each chosen p occurs once. Over j≤Y the total available log weight of the two marker families is O(Y²), or O(Y²/log(2Y)) if only prime j is used. This proves (14)–(15). Under named ABC, the contribution of each selected p to the radical deficit of its marker is at least (e−1)log p≥(e/2)log p. The marker bound is uniformly O(j/loglog(3j)) by the fixed signed rational primitive-triple conversion in §5: after clearing denominators the gcd of the first two terms is bounded by a constant and their prime support fixed. Summing (ordinary or prime) j up to Y gives (16); fixed bounded j gives finitely many candidate primes and no large first phases at selected depths typical of these bounds. More precisely bounded j markers are fixed nonzero integers, so e log p is bounded by their log sizes, precluding the inequalities at large N. This also removes any concern over the finitely many denominators used by ABC.

**Density-one actual restriction.** Choose any sufficiently slowly diverging f(N), for example log_3 N, with log f=o(log N). By (14)–(15), on all but o(N/log N) prime parameters in [N/2,N], every actual witness for which the parameter is its least first phase obeys
    j > sqrt(N)/f(N),
and if the direction j is prime then
    j > sqrt(N log N)/f(N).
With the named ABC input (16) these two lower bounds improve by the extra factor sqrt(loglog N). We may impose both types of deletion simultaneously. The assertion is about all actual depths e≥2 and includes ordinary high-p first lifts when their true period exceeds N (then the actual parameter t≤N is necessarily its least phase). It makes no claim about arbitrary hits at small periods for which t is not the first phase.

A further actual harmonic deletion follows: for any ε>0, the set of prime least-phase parameters t admitting such witnesses with j≤sqrt(t)/(log t)^(1/2+ε) has convergent Σ_t log t/t, by (14) on dyads. If j is prime the threshold improves to sqrt(t)/(log t)^ε by (15). Named ABC again multiplies both thresholds by sqrt(loglog t). In each case the dyadic count is O(N/(log N)^(2+2ε)); multiplying by O(log N/N) gives a summable series over N=2^k.

In the nonunit branch s=tj, so this recovers a direct true-period lower bound of order N^(3/2)/f(N) on the same prime survivor sample (improved as above), regardless of native depth. In the unit branch the exact quotient λ=(tj−1)/s of §5 gives s=(tj−1)/λ, so, for instance, if λ≤(log N)^C for any fixed C, the true period there must exceed a constant times N^(3/2)/[f(N)(log N)^C] on that sample. This does not give such a period bound for generic large λ or arbitrary ordinary/natural phase hits, and it does not exclude large reciprocal/target indices. No squarefree-infinitude conclusion follows.

## 7. Actual reciprocal root extraction on growing exponent anchors

This is an extra arithmetic reduction of the unit direction from §6, including uniformly varying exponent anchors. A large common factor with the available anchor power can make the *reduced* reciprocal direction short even when the original inverse direction is large. The theorem counts actual prime parameter rows and arbitrary square-divisor depths, not a formal periodic mass. It is not an all-phase or generic high-index exclusion.

Fix the same coprime a≥2,c≠0 and fixed positive squarefree-seed exponent n0, and put b=−c/a^n0. The positive integer H specifying the anchor n=n0+Ht is now allowed to depend on the window size N. In each window it is fixed. At an actual p^e contact, odd p∤ac, e≥2 arbitrary, let
    D=ord_(p^e)(a),  g=gcd(D,H),  s=D/g=ord_(p^e)(a^H).
Suppose the least positive parameter phase t is a unit modulo s and is prime in N/2≤t≤N. Let r be its inverse in [1,s−1], so b^r≡a^H mod p^e. Define
    j=gcd(r,H/g),    u=r/j.                                (17)
The crucial exact root-extraction identity is
                 b^u ≡ a^(H/j) mod p^e.                  (18)
Indeed j|H/g, hence g|H/j and a^(H/j) belongs to the subgroup <a^g>=<a^H> of exact order s modulo p^e. Also b∈<a^H> and gcd(j,s)=1 since j|r and r is a unit modulo s. The j-th powers of both sides of (18) are equal; taking a j-th root in that finite cyclic subgroup is injective, proving (18). No assumption is made about p being ordinary, native, or prime to the anchor H.

The actual marker in (18) is the nonzero integer
    F_(j,u)=num(b^u−a^(H/j))
           = (−c)^u − a^(n0 u+H/j),                       (19)
whose logarithmic absolute size is O_(a,c,n0)(u+H/j). The numerator equality holds because the rational denominator is a^(n0 u), coprime to c, and the marker cannot vanish: |c|^u=a^(n0 u+H/j)>1 would contradict gcd(a,c)=1. If c=±1 the magnitudes also immediately differ. This uniform nonvanishing is important since H and j can vary.

Write τ_div(H) for the number of positive divisors of H and σ_{−1}(H)=Σ_(j|H) 1/j. For any real Y≥2, the number of distinct prime parameters t∈[N/2,N] admitting any actual witness in this unit branch, at any depth e≥2, with reduced reciprocal u≤Y is
    O_(a,c,n0)((τ_div(H) Y²+H σ_{−1}(H)Y)/log N).         (20)
If we count only witnesses for which the reduced direction u is itself prime, the bound improves to
    O_(a,c,n0)((τ_div(H) Y²+H σ_{−1}(H)Y)/
                   (log(2Y) log N)).                     (21)
The constants are uniform in H,e,p,Y,N. With the named quantitative rational ABC input used in §§5–6, there is a further divisor loglog(3Y) in both upper bounds, still uniformly in H.

Proof: the nested-class argument in §6 remains valid for each fixed H within the window, so each actual p has at most one distinct least first phase t∈[N/2,N] over all depths. Choose one witnessing depth and reduced marker pair per p. Since s≤p^e and s>t, its selected logarithmic weight e log p≥log(N/2) is charged to (19). For one j|H, sum the logarithmic marker size O(u+H/j) over integers u≤Y or over primes u≤Y. This gives O(Y²+(H/j)Y), respectively that bound divided by log(2Y). Sum over all divisors j, enlarging the menu beyond those actually admissible in (17). No upper bound on the prime height or depth is used.

For the ABC variant the two additive summands in (19) have gcd 1 and fixed rational-prime support, even though H/j now varies; the same explicit parameter conversion for rational S-unit differences bounds the radical deficit by O((u+H/j)/loglog(3(u+H/j))) uniformly. Each selected e≥2 contributes at least (e/2)log p. On u≥sqrt Y the denominator is ≫loglog(3Y); on u<sqrt Y use the trivial sum O(Y+(H/j)sqrt Y), which is smaller than the requisite upper bound even after dividing by log(2Y) and loglog(3Y). This proves the claimed ABC refinement.

For example, if H≤N^θ with fixed 0≤θ<1, then for every ε>0 all but o(N/log N) prime least-phase parameters have, for **every** actual unit witness at any depth,
    r/gcd(r,H/g) > N^{min(1/2,1−θ)−ε}.                   (22)
The assertion is nontrivial when the exponent is positive; otherwise it is a vacuous small-direction bound. Indeed the elementary divisor estimate τ_div(H)≤N^o(1) uniformly for H≤N^θ, and σ_{−1}(H)≤τ_div(H)≤N^o(1), make both terms in (20) O(N^{1−ε+o(1)}) (or better). The same power saving yields a convergent sum of log t/t over these exceptional first-phase prime parameters on dyadic windows, for any fixed choice of H=H(N) satisfying this bound. For a menu of several anchors per window, union-bound the corresponding quantities in (20) or (21); no automatic simultaneous density assertion over all H is inferred. For θ<1/2, (22) gives a near-root cutoff on the reduced direction even when r itself is substantially larger than sqrt N.

There is also a flexible bound without a polynomial restriction on the anchor size. Count just those actual unit first-phase witnesses for which the absorption divisor j in (17) satisfies j≥J≥1 and original reciprocal r≤R (R≥2). Then u≤R/j, and j≤R, so the same actual marker budget yields
    # exceptional prime t
      ≪ (R²+HR)/log N · Σ_(j|H, J≤j≤R) j^(−2)
      ≪ (R²+HR)/log N · min(τ_div(H)/J², 1/J).            (23)
The last inequality uses the sum over all integers j≥J (adjusting an absolute constant when J=1). In particular this supplies polynomial-height absorption sectors even for H larger than sqrt N: if H≤N^θ, R≤N^β, J≥N^α with fixed positive exponents and max(2β,θ+β)−2α<1, then outside o(N/log N) prime first phases there is no such actual witness. For example H≤N^(3/4), r≤N, j≥N^(3/5) gives a power saving, despite an original reciprocal direction potentially as large as N. Constant factors in the exponents' bounds are immaterial. A separate count can even ignore the full divisor menu when H/j is bounded: enumerate only the possible remaining exponents H/j in (19); this is a consequence of the exact arithmetic identity, not an assertion about how frequently absorption occurs.

This extension uses the available anchor power at the **actual lifted order**, not its tame order alone. It also applies to ordinary high-p first lifts if the true compressed period exceeds the row horizon, making the positive parameter its least phase. For bounded H it reduces to constant-factor versions of the earlier small-inverse screen. It does not show that generic reduced reciprocal directions are small, does not bound all compatible p, and does not establish fixed-shift squarefree infinitude.
