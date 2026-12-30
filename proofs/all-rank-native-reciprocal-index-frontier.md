# All-rank reciprocal-totient frontier for native shifted-power contact primes

30 Dec 2026. AI-assisted partial result using the named independently verified Dedekind ERH. This extends the [prime-rank +3 frontier](plus-three-prime-rank-reciprocal-index-frontier.md) to arbitrary composite ranks and independent fixed bases in several residual-index ranges; the graph sieve at low index is replaced by two-sided rank-factor large deviations. This is summability of actual native phase mass, not full squarefree recurrence.

Fix multiplicatively independent positive integers a,c≥2 and sign ε∈{−1,+1}, put b=−εc. Omit p|2ac. For every tame support prime p (b mod p∈<a mod p>), put d=ord_p(a), k=(p−1)/d. Each p counted once. Native square contacts p²|a^n+εc with v_p(a^(p−1)−1)≥2 are a subfamily.

**Theorem.** Σ 1/φ(d) over support primes converges in each sector:
1. For fixed γ>0,A>0, (log d)^γ≤k≤d^(1/3)/(log d)^A, with arbitrary factorization of d.
2. In dyads R≤d<2R,K≤k<2K:
(a) some m|k satisfies sqrt(K)(log R)^e≤m≤sqrt(R/K)/(log R)^B, fixed e>1/2,B>2;
(b) k≤R^α, P^+(k)≤R^β, fixed α,β>0, α+β<1/2, and k≥(log R)^γ (the latter essential, no prime-rank graph used);
(c) some perfect j-th power m=u^j|k, j≥2 fixed, with m≥K^(j/(3j−1))(log R)^e, e>1/(3−1/j), and K≤R^(j/(j+2))/(log R)^A, A>2j/(j+2).
3. For fixed γ>0,0<η<1, k≤(log p)^γ and either ω(d)≤(1−η)loglog p OR ω(d)≥(1+η)loglog p, ω counting distinct prime factors.

All sectors control formal unit-phase mass of the genuine native square contacts on any fixed anchor n=n_0+Ht: the projected modulus d'=d/gcd(d,H) of a compatible square phase has φ(d)/φ(d')≤H. Its Haar mass is zero if nonunit or 1/φ(d') otherwise. Integer local masses likewise summable. Does not establish positive full squarefree density: unresolved native sectors, compatibility and arbitrary early ordinary singleton phases remain.

The prior prime-rank frontier already handles low polylog index if d prime by a two-linear graph sieve. The prior [mixed-index period summability](plus-three-mixed-index-period-summability.md) handles +3 target rank ord_p(−3), especially small TARGET index (p−1)/ord_p(−3); its lower-tail sieve is credited and invoked. Additions here are all actual BASE ranks d (no order equality assumption), unrestricted logarithmic endpoint for composite ranks, both atypical low-index tails (upper tail new).

## 1. Fixed-base Kummer fields

For m≥1 put K_m=Q(ζ_m,a^(1/m),b^(1/m)). Use the existing smoothed complete-split estimate from [unrestricted higher lift cutoffs](shifted-powers-smooth-index-lifted-order-cutoffs.md), equation (1), under the [independently verified Dedekind ERH](https://math.mit.edu/~drew/erh/):
    # {p∼P: p completely splits in K_m}
        << P/(m²φ(m)log P)+sqrt P,                        (1)
uniformly m≤P^C for fixed C, constants depending on fixed bases and C.

Degree/discriminant hypotheses hold for arbitrary fixed independent a,c. A radical dependency over Q(ζ_m) implies an m-th root of a^i b^j there. Multiplying by its complex conjugate gives the positive radical a^(2i/m)c^(2j/m) in the abelian field. A positive pure rational radical in lowest exponent denominator of degree≥3 generates a real nonnormal field: the primitive valuation vector at that denominator gives binomial irreducibility and there are nonreal conjugates for degree≥3. Thus its square is rational, so m divides 4(i v_l(a)+j v_l(c)) for every prime l. Choose two valuation rows with nonzero determinant Δ (independence guarantees two); adjugate gives m|4Δi, m|4Δj, bounding dependencies modulo m by (4Δ)^2. Hence [K_m:Q]≫_(a,c)m²φ(m). Log root discriminant O_(a,c)(log(2m)): primes ramifying divide mac, normalized local different at most 1+v_l(e_l) (Eisenstein uniformizer derivative over maximal unramified field), e_l dividing field degree≤m²φ(m). These are the hypotheses in the previous smoothed estimate, obtained by dividing prime-ideal count by degree times log P.

Every tame provider with m|k splits in K_m: p≡1 modm and a,b are m-th power residues. For dyads d∼R,k∼K use P∼RK (fixed number of prime dyads), log P≍log R in polynomial sectors. Standard sums
    Σ_(m≥Z)1/(m²φ(m)) << Z^(−2),
    Σ_(prime m≥Z)1/(m²φ(m)) << Z^(−2)/log(2Z)               (2)
follow from Σ_(n≤X)n/φ(n)≪X via divisor expansion, and prime count for the second.

## 2. All-rank intermediate/structured indices

On dyad K≥(log R)^γ sum (1) over m=k, cost
    O(R/(K log R)+sqrt R K^(3/2)).                         (3)
Geometric summation through K≤R^(1/3)/(log R)^C for C>max(2/3,A) gives O(R/log^(1+γ)R+R/log^(3C/2)R). Divide by R and multiply loglog R to bound reciprocal-totient mass; summable over dyadic R.

For O(loglog R) boundary dyads to O(R^(1/3)/(log R)^A), put L=sqrt K/(log R)^b0,Z=sqrt K(log R)^a0, 0<a0<b0<1/2. If k has a prime divisor m≥L choose it, sum (1),(2) over primes L≤m≤2K. Count
    O(R/log^(2−2b0)R+R/log^(1+3A/2)R).
Otherwise multiply prime factors until crossing Z, possible since K≫Z. Selected divisor m=v q, v<Z,q<L prime, Z≤m<ZL, at most Zπ(L)≪K(log R)^(a0−b0−1) candidates. Count
    O(R/log^(1+2a0)R+R/log^(1+3A/2+b0−a0)R).
Every power exceeds one; extra boundary loglog and reciprocal-totient loglog factors harmless. Proves sector 1 using prior greedy split without prime d.

For 2(a), integer menu m from sqrt K(log R)^e to sqrt(R/K)/(log R)^B has count ≪R/log^(1+2e)R+R/log^B R. There are O(log R) dyads, both resulting log powers >1. For 2(b), choose e>1/2, greedily select divisor m in [M,M R^β], M=sqrt K(log R)^e. For K≤(log R)^(2e+1), use (3) with lower cutoff log^γ R. Else k≥M. Main ≪R/log^(1+2e)R, error O(sqrt(RK) M R^β)=O(R^(1/2+α+β)(log R)^e). Sum O(log R) dyads. For 2(c), power menu m=u^j≥M=K^(j/(3j−1))(log R)^e contributes reciprocal-degree sum ≪(loglog R)M^(1/j−3), and O(K^(1/j)) candidates. Count ≪R(loglog R)/log^(1+e(3−1/j))R+sqrt R K^(1/2+1/j). Summing O(log R) dyads first, geometrically up to given cutoff second, yields reciprocal-totient convergence because e(3−1/j)>1 and A(1/2+1/j)>1. These proofs are the checked prior prime-rank estimates without primality.

## 3. Low index: both atypical factor-count tails

Work p∼P, k≤(log P)^γ with fixed constant multipliers harmless. Bound split primes of K_k where d'=(p−1)/k has stated factor count; actual index-k providers have d'=d. For squarefree f coprime to 2ack, f|d' equivalent to p≡1 modf. Mixed field K_k(ζ_f) has degree [K_k:Q]φ(f): K_k unramified at primes dividing f, and inertia at such primes generates whole Gal(Q(ζ_f)/Q), so any nontrivial subfield ramifies at some. Log root disc O_(a,c)(log(2kf)). The exact split count main term (li(2P)−li(P))/([K_k:Q]φ(f)) and error O(sqrt P(log P)^C) uniformly k,f≤P^C follow from the same named ERH prime-ideal theorem and exclusion of higher residue degrees, as in the prior mixed-index sieve. Smoothed upper (1) also holds with φ(f) extra main denominator.

### Lower tail

Choose c1 in (1−η,1), L=loglog P. The target ω(d')≤(1−η)loglog p implies ω(d')≤c1L eventually. Use random-subset Selberg from [mixed-index period summability](plus-three-mixed-index-period-summability.md), §2, applied to d' rather than target order. Take D=P^δ with fixed 0<δ<1/8, z=D^(1/C0) for sufficiently large fixed C0. For any selected subset Q of primes≤z coprime to 2ack, local split mass g(l)=1/(l−1). The Selberg denominator is truncated sum of ∏ g(l)/(1−g(l)) over d≤D supported on Q. Normalizing the full product, mean log d is O(log z); Markov retains at least half the product below D. Quadratic weights bounded by ∏(1−g(l))^(−1)≪(log P)^C; expanding gives remainder O(P^(1/2+2δ)(log P)^C). Thus count of split primes with no selected divisor of d' is
    << P/[k²φ(k)log P] ∏_(l in Q)(1−1/(l−1)) + P^(1/2+2δ)(log P)^C.
Select each eligible prime independently with probability θ=1−c1. Any target ω(d')≤c1L survives with probability ≥(1−θ)^(c1L). Expected product ≪_(a,c) (k/φ(k))^θ(log P)^(−θ) by Mertens. Divide by survival probability; count
    << P(k/φ(k))^θ/[k²φ(k)(log P)^(1+Δ)] + P^(1/2+2δ)(log P)^(C'),
    Δ=1−c1+c1 log c1>0.
Multiply O(k loglog P/P), dominating 1/φ(d), sum polylog k. Σ_(k≥1)(k/φ(k))^θ/(kφ(k))<∞, error saves fixed power. Dyadic mass ≪loglog P/log^(1+Δ)P + power saving, summable.

### Upper tail (new moment argument)

Choose fixed C1>4/η and z=P^(C1/L). Distinct prime factors >z of d'≤2P number at most (1/C1+o(1))L. Uniformly k≤log^γ P, ω(k)=o(L) since a product of r distinct primes ≥r!, so ω(k)logω(k)≪log k=O(L). Fixed primes dividing 2ac cost O(1). On ω(d')≥(1+η)loglog p, at least c2 L eligible primes ≤z coprime to 2ack divide d', c2=1+η/2>1.

Choose fixed σ>0, σ<(c2−1)/2 and C1σ<1/4, R0=floor(σ L). Each such p has at least binom(floor(c2 L),R0) eligible squarefree divisors f|d' of exactly R0 prime factors, each f≤z^R0≤P^(C1σ). Sum smoothed split bound for K_k(ζ_f) over all eligible f, divide by this binomial. Main coefficient ≤
    [Σ_(l≤z prime)1/(l−1)]^R0 / [floor(c2 L)]_(R0),
denominator falling factorial; distinct prime products cost ≤power of sum divided by R0! which cancels binomial denominator. By Mertens sum ≤(1+o(1))L, all denominator factors ≥(c2−σ−o(1))L. Ratio ≤(1/(c2−σ)+o(1))^R0 ≤(log P)^(−Δ') for some Δ'>0. At most P^(C1σ) candidate f; even omitting binomial divisor in error gives O(P^(1/2+C1σ)). Thus count per k
    << P/[k²φ(k)(log P)^(1+Δ')] + P^(1/2+C1σ).
Multiply O(k loglog P/P), sum polylog k; main Σ1/(kφ(k)) converges, errors save a power. This proves upper tail and all sector 3.

## 4. Actual phase scope

At a genuine native p² contact, LTE gives order modp² exactly d. On n=n0+Ht its compatible solution is one class modulo d'=d/gcd(d,H), with formal unit measure zero or 1/φ(d'); integer measure 1/d'. Since φ(d)/φ(d')≤d/d'≤H, all sectors have summable masses. Normal-order low-index ranks, arbitrary high structurally unrestricted indices, early ordinary singleton contacts and local compatibility remain unresolved. No full phase positivity or Erdős #1102 squarefree-infinitude result is asserted.


## 5. Low-index rank graph with subexponentially smooth cofactor of the largest prime

Write any d>1 as d=m q with q=P^+(d) prime (allow q|m). Fix γ>0 and 0≤θ<1. Restrict k≤(log d)^γ and suppose either

    P^+(m)≤exp((log d)^θ)     (P^+(1)=1),

or the stronger size condition m≤exp((log d)^θ). Then the tame support primes of every fixed independent pair a,c have summable Σ1/φ(d) under the same named ERH. If γ+θ<1 the conclusion is unconditional and holds even for all prime pairs p=1+kd,d=mq satisfying these shape constraints, without an order or lift test. This is an all-rank cofactor criterion rather than a fixed bound on the number of factors. It also includes arbitrary multiplicity within m. Actual native phase transfer is the same as §4.

We credit the prior [reciprocal-rank graph sieve](fermat-reciprocal-rank-cutoffs.md), §1 (formula (2)) for two linear forms at fixed or sparse-factor rank; §2 there uses a one-base mixed cyclotomic sieve with reciprocal-totient index menus and a fixed dyadic color. Here the general two-base split condition improves the summable k-weight and covers subexponentially smooth cofactors without any Ω restriction. The following includes the details to track the log-saving.

Work on d∼R, k≤L=(log(2R))^γ, y=exp((log(2R))^θ). Use the elementary bounds
  Σ_(m≤Y) (m/φ(m))/m ≪ log(2Y),
  Σ_(P^+(m)≤y) (m/φ(m))/m ≪ log(2y).
The first follows by mean-value bound for m/φ(m) and summation by parts. The second follows Euler product ∏_(q≤y)(1+q/(q−1)^2)≪log(2y). The same products also describe m/φ(m)^2, which is at most an extra loglog loss in the first display and still ≪log(2y) in the smooth sum, since its local prime-power sum equals 1+q²/(q−1)^3=1+1/q+O(q^−2). In fact the unrestricted truncated sum of m/φ(m)^2 is likewise ≪log(2Y), by the mean-value bound for (m/φ(m))² using its multiplicative divisor expansion with local O(1/q) jumps. Thus either smooth or size condition on m gives both reciprocal weighted sums O((log R)^θ), with constants in fixed θ.

Also for any fixed δ>0,
  Σ_(m>R^δ, P^+(m)≤y) 1/m ≪ log(2y) exp(−δ log R/(2 log y)).         (17)
Indeed with λ=1/(2 log y)≤1/2, Rankin gives R^(−δλ)∏_(q≤y)(1−q^(−1+λ))^−1. Its ratio to the ordinary Mertens product is bounded: log ratio ≪Σ_(q≤y)(q^λ−1)/q≪λ exp(1/2)Σ_(q≤y)log q/q≪1. The constant is absolute. For m>R^δ the trivial count of q≤2R/m per m and k≤L gives ≤2RL times (17), negligible after division by R and multiplication by loglog R. In the size-restricted case this large-m branch is empty eventually. So we may restrict to m≤R^δ for any chosen small fixed δ>0.

### Unconditional graph sum

Take δ=1/2. For fixed k,m, q lies in an interval of length Y≈R/m≥R^(1/2), and both q and kmq+1 must be prime. The standard two-linear upper-bound sieve as in the cited earlier proof bounds this by
  O( R/(m log² R) · km/φ(km)).
For clarity, if km is odd both cannot be odd primes, otherwise omit the prime 2; local forbidden classes at each odd prime number two except at prime divisors of km where one. The usual Selberg denominator and error bound at small fixed power of Y gives O(Y(km/φ(km))/log²Y) uniformly, since the local singular factor differs by a bounded constant times km/φ(km) and logY≥(1/2)logR. We only require the ordinary upper bound, not a prime-pair conjecture.

Use km/φ(km)≤(k/φ(k))(m/φ(m)), and Σ_(k≤L)k/φ(k)≪L. The total count on the rank dyad is O(R (log R)^(γ+θ−2)) plus negligible large-m tail. Thus weighted reciprocal-totient mass ≪(log R)^(γ+θ−2)loglog R plus summable error, proving unconditional assertion when γ+θ<1.

### Independent-base ERH graph sum, stronger k-weight

Take δ=1/8 for m≤R^δ; k≤L remains polylogarithmic. For fixed k,m, every tame support prime with p=1+kmq and q prime splits in
  L_(k,m)=Q(ζ_(km), a^(1/k), b^(1/k)).
The radical dependency argument of §1 over this larger abelian cyclotomic base gives degree≫k²φ(km) and log root discriminant O_(a,c)(log(2km)). For squarefree sieve divisor f coprime to 2kmac, the condition f|q=(p−1)/(km) is complete splitting in L_(k,m)(ζ_f), with additional degree φ(f) by inertia disjointness as in §3. The same exact ERH split count gives main term O(Rk/([L_(k,m):Q]φ(f) log R)) on p∼Rk and uniform error O(sqrt(Rk)(log R)^C). The candidate q is ≥R^(1−δ), so none is lost by sieving with primes ≤z0=D^(1/C0), D=R^σ, say σ=1/16, C0 fixed large.

Use dimension-one Selberg upper weights with local g(λ)=1/(λ−1) for λ∤2kmac. The denominator bound is the same truncated product estimate from §3 (normalize full product, mean log divider O(log z0), Markov). Mertens gives product ∏(1−g(λ))≪_(a,c)(km/φ(km))/log R, omitting fixed ramified/coefficient primes and primes dividing km. The standard squared-weight expansion gives error O(D² sqrt(Rk)(log R)^C), as in §3. Therefore count per k,m bounded by
  O_(a,c)( R(km/φ(km))/[k φ(km)(log R)^2] + D² sqrt(Rk)(log R)^C ).
Use φ(km)≥φ(k)φ(m) and km/φ(km)≤(k/φ(k))(m/φ(m)). The main sum factors into Σ_k1/φ(k)^2<∞ and the eligible-cofactor sum Σ_m m/φ(m)^2 ≪log(2y). The error, summed over k≤L,m≤R^δ, has power saving relative to R since 1/2+δ+2σ<1. After reciprocal-totient weighting the main mass is ≪(log R)^(θ−2)loglog R, summable for every θ<1 independently of γ. This proves the stronger ERH graph assertion. More generally one may take any cofactor menu whose corresponding weighted reciprocal sums are O((log R)^θ), with a fixed power-small m bound for the ERH remainder or fixed power-large q bound in the unconditional argument. No prime-rank or bounded Ω restriction is necessary.

Ranks with several large prime factors not covered by the prescribed smooth/size cofactor, at low residual indices and typical ω(d), remain unsummed. The arguments do not evaluate native lift probabilities and give no singleton squarefree recurrence conclusion.


## 6. Low-index graph criterion for atypical LOG-LOG factor location (unconditional)

This strengthens the factor-count tail criterion to any fixed log-log prime-size interval, including ranks with normal total number of distinct prime factors but atypical locations. No Kummer or lift test is needed for its low-index assertion.

Fix 0≤u<v≤1, τ=v−u>0, and a fixed c>0 with c≠1. Let I(d) be the interval of primes satisfying
   exp((log d)^u)<l≤exp((log d)^v).
Write ω_I(d) for their number dividing d, counted distinctly. Define Δ=τ(1−c+c log c)>0. Then for every fixed 0<γ<Δ the sum Σ1/φ(d) converges over **ALL prime pairs** p=1+kd with d>1, k≤(log d)^γ and satisfying either
   ω_I(d)≤c τ loglog d    if c<1,
or ω_I(d)≥c τ loglog d    if c>1.
No multiplicative-order condition is imposed for this part. In particular, combined with the conditional all-rank intermediate sector (§2), for any fixed such factor-location deviation all native square-phase mass with k≤d^(1/3)/(log d)^A is summable under the named ERH, even when d has normal total prime-factor count. The same holds for a finite union of deviations (choose one sufficiently small γ).

Proof. Put d∼R, T=log R, L=loglog R and k≤O(T^γ). Write d=mq with q=P^+(d). First discard q≤y0=exp(T/(A0 L)), with A0>2(γ+3) fixed. Then d is y0-smooth, and the Rankin estimate (17), now applied to d>R and y0, gives
   Σ_(d>R, P^+(d)≤y0) 1/d ≪ log y0 · exp(−T/(2 log y0))
      ≪ T^(1−A0/2).
Thus at most O(R T^(1−A0/2)) such d in [R,2R], and at most O(T^γ) possible k per d, ignoring primality. Division by R and multiplication loglog R yields a summable contribution by choice of A0.

Otherwise q>y0 and, for fixed k,m, q lies in interval of length Y≈R/m with log Y≫T/(A0L). The same uniform upper-bound sieve for two primes q,kmq+1 as in §5 costs
   O( R L²/(m T²) · km/φ(km) )
choices of q (constants can depend on A0). Even though Y need not be a fixed power of R here, it is at least a constant times y0→∞, and the usual residue-count error at a small fixed power of Y is absorbed uniformly in coefficient km. This uses only the classical two-linear upper bound, not a pair conjecture.

To sum m, choose a fixed c' strictly between c and1 and close enough to c that
   Δ'=τ(1−c'+c' log c')>γ.
On each dyad d∼R choose a fixed prime interval J: for c<1 use the subinterval exp((log(2R))^u)<l≤exp((log R)^v) of every I(d); for c>1 use the superset exp((log R)^u)<l≤exp((log(2R))^v). Both intervals are nonempty eventually and by Mertens obey Σ_(l∈J)1/l=τ L+O(1) (θ=0 endpoint gives e and harmless bounded change; v=1 endpoint R or2R). All J primes are between 2 and2R. Passing from d to m removes at most one distinct prime divisor and loglog d=L+o(1); hence in the respective cases
   ω_J(m) ≤ c' τ L,     or     ω_J(m) ≥ c' τ L
for all large R, after accounting for the bounded ±1 difference. This holds even if q|m. We may drop the remaining rank-size and primality conditions on m and bound by m≤2R.

For z=c', use weighted Euler sums
   Σ_(m≤2R) [z^ω_J(m)/φ(m)]
       ≤ ∏_(l≤2R prime) (1+w_l l/(l−1)^2)
       ≪ T exp((z−1)τ L)=T^(1+(z−1)τ),
where w_l=z for l∈J and w_l=1 otherwise. The local factor uses Σ_(j≥1)1/φ(l^j)=l/(l−1)^2. Its logarithm is w_l/l+O_z(l^−2), giving the Mertens evaluation and constant. On the retained inequality for ω_J(m), z^ω_J(m)≥z^(c'τ L), since z<1 for the lower-tail and z>1 for the upper-tail. Thus the cofactor reciprocal sum in that tail is O(T^(1−Δ')). Using km/φ(km)≤(k/φ(k))(m/φ(m)) and Σ_(k≤O(T^γ)) k/φ(k)≪T^γ, the total graph count across the rank dyad is
   O(R L² T^(γ−1−Δ')).
Multiply by O(loglog R/R) for reciprocal-totient weight: the dyadic mass is O(L³/T^(1+Δ'−γ)), summable. This proves the low-index claim.

Under the named ERH, the rest of the indices from (log d)^γ to d^(1/3)/(log d)^A are already summable by §2, irrespective of factor count. Thus every fixed anomalous factor-location bin supplies a summable sector throughout the full intermediate range. The argument does NOT control a typical composite rank whose factor locations have normal proportions in all such fixed intervals, nor the high residual-index branch. A convergent sum for these restricted actual native providers is not a global phase-cover exclusion or squarefree-infinitude theorem.


## 7. A normal-location residual sector after summable deletion

Fix A>0 and consider only tame providers with k≤d^(1/3)/(log d)^A. Under the same named ERH, one can delete a subbank of convergent reciprocal-totient sum leaving only providers with both of the following eventual asymptotics as d→∞:
    log k/loglog d →0,
    ω_{I(d)}(d)/loglog d →v−u
for every fixed 0≤u<v≤1, where I(d) is as in §6.

To see this, for each positive rational γ the sector k≥(log d)^γ inside this whole range is summable by §2. For every rational pair u<v and rational relative deviation from the positive expected coefficient v−u, the exceptional low-index ranks are summable by §6 (choose γ sufficiently small for that deviation), while its remaining intermediate-index part is again summable by §2. Enumerate these countably many exceptional sectors. For the j-th choose a rank threshold D_j so its tail reciprocal-totient mass is at most 2^(-j), possible by convergence. Delete the union of those tails; its mass is at most Σ 2^(-j)<∞. A surviving provider with large d avoids each fixed exception eventually, giving both asserted limits on rational intervals. For real u,v, sandwich between slightly smaller/larger rational intervals and use monotonicity of the counts, proving the limit on every fixed interval (the endpoints 0,1 are already rational).

In particular any divergent actual native phase mass within this residual-index height range must come from the surviving normal-location sector: subpolynomial-log residual index, and typical proportion of distinct prime factors in every fixed log-logarithmic prime-size interval. The deletion is from a tame superset so applies to native square providers. This is a necessary arithmetic localization, not a model of their phases; the high residual-index range and actual squarefree infinitude remain unresolved.


## 8. Sharper polylog-log index cutoff and mesoscopic rank-factor profile

The low/intermediate residual branch can be narrowed further by removing the reciprocal-totient loss from the direct split count. This also makes it possible to control shrinking log-log factor-location windows. Use the same notation and named ERH as above, and fix A>0, ε>0. Put T=log R,L=loglog R on rank dyads.

**Sharpened intermediate index.** Σ1/φ(d) converges over support primes with
    (loglog d)(logloglog d)^(1+ε) ≤ k ≤ d^(1/3)/(log d)^A             (18)
(omit bounded d). This improves the earlier lower polylog d endpoint.

Proof. For any integer v≤2P let f(v)=v/φ(v)=Σ_(t|v) μ²(t)/φ(t). Under normalized product weights on squarefree divisors t of v the expected log t is Σ_(l|v) log l/l ≪loglog P uniformly: primes l≤log P cost O(loglog P) by the prime number estimate, while the rest cost ≤(1/log P)Σ_(l|v)log l≪1. Thus by Markov there is a fixed absolute C0 such that
    f(v) ≤2 Σ_(t|v, t≤(log P)^C0) μ²(t)/φ(t).
For p∼P split K_k, apply this to v=p−1. Write squarefree t=t0 t1 with t0|rad(2ack) and (t1,2ack)=1. Drop condition t0|p−1 and use splitting in K_k(ζ_t1) for t1|p−1. By the rank-two Kummer degree and cyclotomic disjointness, weighted smoothed bound (1) applies with extra φ(t1) in the main denominator, error O(sqrt P) uniformly k≤P^C and t1 polylog P. Summing gives
    Σ_(p∼P, split K_k) f(p−1)
      << P(k/φ(k))/[k²φ(k)log P] + sqrt P loglog P.            (19)
Indeed Σ_(t0|rad(2ack))1/φ(t0)=(2ack)/φ(2ack)≪_(a,c)k/φ(k), and Σ_(t1≥1)1/φ(t1)^2<∞. The weighted error is O(sqrt P Σ_(t≤log^C0 P)1/φ(t))=O(sqrt P loglog P) by the standard mean n/φ(n). Constants uniform in poly-sized k.

Now in R≤d<2R,K≤k<2K, P∼RK, the reciprocal-totient weight is 1/φ(d)=f(d)/d≤f(p−1)/R. Summing (19) over k directly, using mean-square Σ_(k≤Y)(k/φ(k))²≪Y (multiplicative divisor expansion), gives weighted bound
   O( 1/(K T) + K^(3/2) L/sqrt R ).
Sum geometrically from K_min≈L(log L)^(1+ε) through R^(1/3)/T^C for fixed C>max(A,2/3). Main O(1/[T L(log L)^(1+ε)]) is summable over dyadic R (integral substitution L=log T). Error O(L/T^(3C/2)) likewise. Boundary dyads already handled in §2 whenever rank unrestricted. This proves (18) independent of d's factorization.

**Uniform mesoscopic profile for the residual low branch.** Fix α,β>0 with α+2β<1. For each dyadic rank window R≤d<2R set M=ceil(L^α) and partition log-log prime-factor locations by j/M≤loglog l/loglog d≤(j+1)/M, j=0,...,M−1, using half-open convention except at the last endpoint (and omitting the fixed prime 2 if necessary). In the low index range k≤L(log L)^(1+ε) up to fixed harmless factors, the prime pairs p=1+kd for which ANY of these bins contains a number of distinct prime factors differing from L/M by more than L^(−β) L/M have summable reciprocal-totient mass. This part is unconditional. Consequently, after a summable deletion in the named ERH intermediate height range of (18), the remaining bank has k below the displayed polylog-log cutoff and simultaneously satisfies all these growing-mesh estimates. No control of arbitrary high residual indices is claimed.

Proof. Apply the argument of §6 uniformly. First discard largest prime q≤exp(T/(A0 L)) with fixed A0 sufficiently large, by the same smooth Rankin estimate. There are O(R T^(1−A0/2)) possible d, multiply the low-index polylog-log bound and loglog R/R for reciprocal weights; this is summable (e.g. A0=10 suffices). Otherwise graph sieve costs O(R L²/(m T²) · km/φ(km)) for d=mq, q largest. Put τ=1/M. For each bin, replace d-dependent endpoints by the fixed inner interval or outer interval over d∈[R,2R] (lower or upper deviation). Its prime reciprocal sum is τ L+O(1) uniformly in j by Mertens, including bottom/top endpoints. Deleting q changes count by at most one. Also loglog d=L+o(1). Since τ L^(1−β)→∞ by α+2β<1, a deviation as stated implies a lower or upper cofactor count beyond (1∓ρ)τ L respectively, ρ=(1/2)L^(-β), for sufficiently large R uniformly in bin.

Use Euler weight z=1−ρ or z=1+ρ in the appropriate fixed interval. The weighted cofactor sum Σ_(m≤2R) z^ω_interval(m)/φ(m) is ≪T exp((z−1)τ L), with uniform absolute implied constant since z∈[1/2,3/2] for large L (local Euler logarithms differ by O(1/l²), Mertens error O(1)). Markov on the indicated deviation gives cofactor reciprocal weight
   << T exp(−τ L[1−z+z log z]) << T exp(−c τ L ρ²)
for an absolute c>0, by Taylor bound near z=1. Since τ L ρ²≫L^(1−α−2β), this is T times a stretched-exponential saving in L. The graph sieve after summing k up to the polylog-log cutoff, adding the factors L², reciprocal-totient L, and M=O(L^α) bins with two tails, gives total weighted mass per rank dyad
   << T^(−1) poly(L) exp(−c' L^(1−α−2β)).
This is summable over dyadic R by ∫poly(L)exp(−c'L^δ)dL<∞ for δ>0. The proof includes arbitrary composite d and any fixed independent bases (the low-index graph part in fact ignores support and lifting). Actual native phase transfer unchanged.

The mesoscopic normality condition is a stronger necessary localization of the unsummed low-index sector, not a universal scarcity estimate for native owners. Typical ranks remain, as do arbitrary early singleton phases.
