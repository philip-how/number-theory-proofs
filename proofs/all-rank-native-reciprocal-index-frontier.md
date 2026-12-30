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
