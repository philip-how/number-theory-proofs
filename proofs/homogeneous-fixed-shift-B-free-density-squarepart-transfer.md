# Exact B-free density, prime-power reduction and squarepart amplification for the fixed shifts +1 and −1

1 January 2027. This is a direct actual fixed-shift reduction, not a varying-shift or finite-cover inference. The special homogeneity of ±1 removes the unbounded high-period rounding term in general shifted-power criteria. Positive density conclusions under the stated reciprocal-transversal hypotheses are conditional; the necessary large squarepart consequences under eventual nonsquarefreeness are unconditional implications. Neither proves the unrestricted fixed-shift case of Erdős #1102.

## 1. Actual squarefreeness is a literal divisibility ideal in each color

For each nonnegative integer s, write n=2^s m with m positive odd, and define F_s=2^(2^s)+1. For odd primes p put D_p=ord_(p²)(2), and write D_p=2^u d with d odd. Define
    B_s^+={d : D_p=2^(s+1)d for some odd p},
    B_s^-={d : D_p=2^u d, u≤s, for some odd p}.
For positive sign, p²|2^n+1 iff 2^n=−1 modp², equivalently D_p even and n≡D_p/2 modD_p (unique order-two unit). In the s-color this is exactly u=s+1 and d|m. For negative sign, p²|2^n−1 iff D_p|n, equivalently u≤s,d|m. The shifted values are odd, so no prime 2 need be considered. Thus the exact positive, negative, or simultaneous squarefree multiplier set is
    S_s={m odd: no b∈B_s divides m},
where B_s is respectively B_s^+, B_s^−, or their union. All statements are exact at every positive n, including 2^1−1=1. One may discard every forbidden modulus divisible by another (and deduplicate), without changing the set. In particular S_s is downward closed among odd divisors, and is empty iff 1∈B_s, which for plus is exactly F_s nonsquarefree (or negative seed 2^(2^s)−1, or either for simultaneous).

For an ordinary p, D_p=p ord_p2, hence its odd forbidden modulus in a color, when eligible, is p times the odd part of ord_p2. Since the 2-primary part is fixed or bounded in that color, the reciprocal sum over ordinary moduli is finite:
    Σ_ordinary 1/b ≤ 2^(s+1) Σ_(p odd) 1/[p ord_p2]
                    ≤ O_s(Σ_p 1/[p log p])<∞.
The order lower bound follows p|2^ord−1, and Chebyshev prime counting suffices for convergence. Only genuine base-two Wieferich moduli D_p=ord_p2 can cause divergent reciprocal mass. One need not count a prime more than once and can instead use distinct minimal moduli. This is qualitatively different from arbitrary independent c: an actual square contact is at a multiple of its exact period, not a translated phase, so for every period b even above X its contribution through X is EXACTLY zero rather than an uncontrolled +1.

## 2. Exact logarithmic and upper natural densities, and a weaker sufficient reciprocal-transversal criterion

Let B be any of the above odd forbidden sets. For each finite truncation B_Y={b∈B:b≤Y}, write δ_Y for the density of integers avoiding all those multiples; it equals the relative density among odd integers, because B_Y contains only odd integers. It is a finite CRT density: the geometric prime valuations v_l(U) in the profinite Haar integer for distinct odd l are independent with P(v_l≥j)=l^−j. Put δ=lim_Y δ_Y, which exists by monotonicity. The classical Davenport–Erdős theorem on sets of multiples states their lower natural density and logarithmic density both equal the increasing limit of finite-subset multiple densities. Primary proof: H. Davenport and P. Erdős, "On sequences of positive integers", Acta Arith. 2 (1936), 147–151, https://www.renyi.hu/~p_erdos/1936-04.pdf ; elementary alternative in their 1951 paper of same title, https://combinatorica.hu/~p_erdos/1951-07.pdf . Apply it to B (not to translated progressions) and complement, giving logarithmic density δ and upper natural density δ for all integer B-free multipliers.

For precision the odd restriction has the same RELATIVE logarithmic and upper natural densities δ: because B odd, the harmonic sum of even B-free integers through X is exactly half the unrestricted harmonic sum through X/2. Subtract to get odd harmonic sum (δ/2+o(1))log X. On the other hand finite truncation bounds the upper relative count of odd B-free integers by every δ_Y, hence by δ. Its upper relative count cannot be smaller than its relative logarithmic density by partial summation, proving equality. Thus unconditional logarithmic and upper natural densities for each physical color exist and equal δ (the latter is a limsup; ordinary natural density is not claimed unconditionally).

For positive or negative sign or both, let δ_s be these relative densities. The full sequence of exponent indicators has logarithmic density and upper natural density equal to
    Σ_(s≥0) 2^(-s−1) δ_s.                                     (1)
For each fixed s, scale the odd harmonic sum by 2^-s. Sum finitely many colors, and bound all s≥K by the multiples of 2^K, whose ordinary and logarithmic densities equal 2^-K. This proves existence and value of logarithmic density. The upper natural density is at most the same sum by finite-color upper bounds and the tail; it is at least the logarithmic density. If each fixed color has natural density, then the full natural density exists by the same tail bound and finite summation.

Here is a sufficient hypothesis significantly weaker than summability of the entire native rank reciprocal series. Assume seed squarefree (1∉B). Choose ANY set H of integers h≥2, not necessarily prime powers, with Σ_(h∈H)1/h<∞, such that
    Σ_{b∈B : no h∈H divides b} 1/b <∞.                       (2)
We may choose H solely to hit the nonsummable native portion, since ordinary reciprocal mass is finite; H numbers may be odd and arbitrary. To avoid H as well as the remaining B suffices to avoid all B. The combined forbidden set B' = H ∪ {b∈B: no h divides b} has reciprocal sum finite. Its B'-free density exists: the finite truncation tail through X has count ≤ X Σ_tail 1/b, with no rounding loss since these are multiples. Its density is positive by positive association for decreasing events on independent prime valuations:
    d(B'-free) ≥ ∏_(b∈B') (1−1/b)>0.                           (3)
For the finite product inequality, each event "b does not divide m" decreases separately in the ordered prime valuations. The usual Harris inequality for independent coordinates follows from the one-coordinate covariance identity E[(f(V)−f(V'))(g(V)−g(V'))]≥0 with an independent copy V', and induction conditioning on the last coordinate. Apply it repeatedly then take decreasing limits. If H includes 2, restrict odd as desired; choosing H odd suffices and gives the same relative density in the original color. Thus the original physical S_s has POSITIVE LOWER natural density even if its full natural density is not known. If H=∅, the natural density exists by the same multiple tail and strictly positive lower product. In particular a finite or summably reciprocal bank of prime-power divisibility blockers hitting the entire divergent native spectrum suffices for actual fixed-shift squarefree infinitude WITHOUT any prefix-owner sparsity premise. Every one of the count/spectrum hypotheses in prior proofs/dyadic-count-and-rank-spectrum-squarefree-criterion.md that implies reciprocal native summability consequently implies this stronger conclusion in these homogeneous colors, even if actual prefix-owner count is very large. Nothing here proves those hypotheses for base two.

## 3. Exact prime-power infinitude characterization

A nonempty downward-closed odd divisor set S_s is infinite iff either infinitely many odd primes belong to S_s, or for at least one fixed odd prime l EVERY power l^j belongs to S_s. Indeed if only finitely many primes are good, each element factors over that finite set; if allowed exponents are bounded at each such prime then there are only finitely many elements. Conversely either displayed condition gives explicit infinitely many elements. If a power l^j is forbidden, all higher powers are forbidden. Consequently the actual positive sequence 2^n+1 has infinitely many squarefree terms iff at least one of:
(a) infinitely many squarefree Fermat seeds F_s;
(b) one fixed squarefree seed color has infinitely many squarefree prime multipliers;
(c) one fixed squarefree seed color has an odd prime l for which all l^j multipliers are squarefree.
Necessity uses finite many nonempty colors if (a) fails; the sufficiency is immediate. Identical formulation holds separately for negative seeds and simultaneous both-sign seeds. This exact criterion is not a claim that any alternative is known in the unrestricted problem.

## 4. A direct density-one squarepart obstruction from eventual badness on prime multipliers

Fix a squarefree seed F_s. Suppose every sufficiently large odd prime r has 2^(2^s r)+1 nonsquarefree. This is a weaker premise than the target eventual nonsquarefreeness of 2^n+1. For each such r, choose one prime p_r with p_r² dividing the row. Apart from r dividing the fixed seed F_s, every such p_r is a genuine base-two Wieferich prime of exact tame order 2^(s+1)r. Indeed the only possible orders of 2 modulo p_r are 2^(s+1) and 2^(s+1)r, since the exponent is 2^s times odd prime r and the value is −1. In the former case p_r|F_s and LTE at the seed squarefree depth gives v_(p_r)(row)=1+v_(p_r)(r); square contact forces p_r=r, one of the finite exclusions. In the latter case p_r≥2^(s+1)r+1>r, so p_r² divides 2^(2^(s+1)r)−1 at a tame exponent prime to p_r, making it Wieferich. In particular p_r for different r are distinct. Choose fixed threshold R so this works for every odd prime r>R.

For every physical odd multiplier m, each r>R dividing m contributes the DISTINCT square factor p_r² to 2^(2^s m)+1, by the divisibility of the exact plus factors since m/r odd. Let Q_s(m)=product_p p^floor(v_p(2^(2^s m)+1)/2), the largest square-root divisor. Then pointwise
    Q_s(m) ≥ ∏_(r|m,r>R) p_r ≥ ∏_(r|m,r>R) r,              (4)
and its number of distinct prime divisors is at least ω(m)−π(R). The next refinement adds an explicit superpolylogarithmic but subpower factor above m in (4).

Use the prior unconditional all-color low-prime cutoff proofs/dyadic-all-color-native-prime-cutoffs.md: for each fixed s and each ε>0, for a relative-density-one set G of odd primes r the actual native divisors of exact order 2^(s+1)r exceed r(log r)^(1−ε) for all sufficiently large r. Only the simple unconditional two-linear-prime upper sieve is needed here (or the stronger prior all-color result); p=1+2^(s+1)kr and k≤(log r)^(1−ε) yields o(π(X)) candidates. No GRH. Thus
    log Q_s(m) ≥ ∑_(r|m,r>R) log r
                 +(1−ε)∑_(r|m,r∈G,r>R) loglog r.          (5)
The base weight deficit from log m has bounded expectation under uniform odd m≤X: the fixed small prime exponents and extra exponents at all other r contribute at most
    C_R+∑_r ∑_(j≥2) (log r) O(1/r^j)<∞.
Indeed the odd count of multiples r^j is ≤(X/r^j+1)/2 and for r^j≤X the probability is O(r^−j), zero otherwise. Markov makes the deficit o((loglog X)^2) on a density-one set (for example threshold (loglog X)^(3/2)). For the extra weight in (5), restrict r≤X^(1/10). Uniform odd m≤X has divisibility probabilities 1/r+O(1/X), and joint probabilities for distinct r,t exactly 1/(rt)+O(1/X), with r,t odd. Let Z=Σ_(R<r≤X^(.1),r∈G)1_{r|m} loglog r. By PNT/partial summation (or Mertens for primes),
    E Z = (1/2+o(1))(loglog X)^2,
since the omitted density-zero prime subset contributes o((loglog X)^2) by partial summation. More explicitly if its count ≤ηπ(t) for t≥T_η, the summed loglog r/r is at most O_η(1)+O(η)(loglog X)^2; let η tend to 0. Also restricting to X^(.1) changes the main term by O(loglog X). Its variance is O((loglog X)^3)+O(X^(-.8)(loglog X)^2), by summing independent diagonal weights Σ (loglog r)^2/r and the O(1/X) covariance errors over at most X^.2 pairs. Chebyshev gives Z≥(1/2−o(1))(loglog X)^2 on a density-one set. We may replace X by m in these claims since m≥X^.5 off a density-zero set, so the iterated logarithms differ by O(1).

Combining (5), for every fixed η>0, on a density-one set of actual odd m,
    Q_s(m) ≥ m exp[(1/2−η)(loglog m)^2],                     (6)
choosing ε small relative to η. A standard diagonal yields the 1/2−o(1) notation in relative density. Likewise ω(Q_s(m))≥(1−o(1))loglog m, from the classical density-one normal order of ω (or same truncated second moment with weights 1), by distinctness in (4). This is a genuine necessary restriction on the ACTUAL squarepart of the fixed shift +1, not a synthetic cofactor model. Contrapositive: if for any such fixed color there is a positive-upper-density set of odd m with square-root divisor ≤ m exp[(1/2−η)(loglog m)^2] for some η>0, there must be infinitely many genuinely squarefree prime multiplier rows. No such squarepart upper bound established here; the result makes precise a route from arbitrary integer exponents back to prime multiplier SF. In particular the general high-height branch remains possible.

## 5. Additive global Wieferich-count obstruction to eventual nonsquarefreeness of this single shift

Under eventual nonsquarefreeness of 2^n+1, §4 applies to EVERY fixed squarefree color seed. Let W(X)=# odd genuine base-two Wieferich primes ≤X. For each fixed finite menu of squarefree seed colors S, all sufficiently large prime r supply p_r with exact rank 2^(s+1)r, distinct across all pairs (s,r), because that rank specifies both s and r. Its height obeys
    log p_r ≤ 2^(s−1)r log2+o(1).
Hence for each s and η>0 count all odd primes R<r≤(1−η)2^(1−s)log X/log2. PNT gives at least [(1−η)2^(1−s)/log2+o(1)]log X/loglog X distinct W primes ≤X from this one color. There is an elementary bonus for s=1: at odd r,
    2^(2r)+1=(2^r+1−2^((r+1)/2))(2^r+1+2^((r+1)/2)).
The two odd factors have gcd 1, since their difference is a power of 2. Thus p_r² divides one factor of size 2^r+O(2^(r/2)), and log p_r≤(r/2)log2+o(1), doubling that color's coefficient. Sum over the fixed menu and then let η→0 to obtain the exact necessary bound
    liminf_(X→∞) W(X) loglog X/log X
      ≥ [∑_(s∈S)2^(1−s)+1_{1∈S}]/log2.                   (7)
No hypothesis about ordinary prime density or high index. This is in the eventual-BAD direction and only concerns one fixed c=1; it is different from earlier universal recurrence banks that allow ordinary contacts.

The known squarefree seed colors s=0,1,...,6 give the unconditional exact numerical threshold 7.168390984... under this premise, since F0=3,F1=5,F2=17,F3=257,F4=65537 are prime, F5=641·6700417 and F6=274177·67280421310721 with distinct prime factors. All these small certificates can be replayed by trial division to square root (largest listed factor <2^47); factor product exact in integer arithmetic. For example:
    factors = [3,5,17,257,65537,641,6700417,274177,67280421310721]
    for p in factors:
        assert p>=2 and all(p%d for d in range(2,isqrt(p)+1))
    assert 641*6700417 == 2**32+1
    assert 274177*67280421310721 == 2**64+1
The factor rank count is across distinct p, not repeated row occurrences. The explicit coefficient is (4·(1−2^-7)+1)/log2=7.168390984... . If the global W liminf were smaller than this, 2^n+1 would have infinitely many squarefree values, so property P for the dyadic sequence would fail. No such W upper bound is proved, and this must not be conflated with the known census of W primes through a finite height.

Exact scope: the density identities, B-free conditional criteria and all arithmetic reductions above are unconditional statements (implications). The unresolved issue is proving positive δ or infinitude in some color, or proving a squarepart upper sector or a global W upper count defeating the eventual-bad necessary conditions. No closure or novelty of the classical set-of-multiples theorem is asserted.

## 6. Named GRH refinement: near-polynomial excess squarepart at density one and polynomial excess at arbitrarily high density

This section alone uses the named GRH hypothesis in proofs/dyadic-all-color-native-prime-cutoffs.md, §§2–3: GRH for the radical cyclotomic fields Q(2^(1/j),ζ_m), j|m, with the Murata–Pomerance (2004), Lemmas 4–5 analytic sieve as stated there (primary https://math.dartmouth.edu/~carlp/PDF/murata4.pdf). It upgrades §4 conditional on the same eventual-bad prime-multiplier premise, not a new unconditional squarepart estimate.

For a FIXED seed color s or fixed finite menu of colors, deduce a stronger cutoff than the simultaneous-all-colors one. The cited fixed-D bound (2), with D=2^(s+1), uniformly for j≤X^(1/10), has summed main term through J bounded O_s(X(1+log J)/log²X), using Σ_(j≤J) j/φ(j)^2≪1+log J; its total Chebotarev/sieve error through X^(1/10) is O(X^(3/4+o(1))). Thus for any K(r)≥1 satisfying log K(r)=o(log r), sum over j≤max_(r≤X)K(r)=X^o(1); the number of prime ranks with some native p≤r K(r) is o(π(X)). Monotonicity of K is not needed, since the finite prefix maximum has the same subpower bound. This holds for any fixed finite color menu. The all-color extra factor log K from summing powers of two is absent. In particular, for any nondecreasing function T(t)→∞,
    K(r)=exp(log r/T(r))
is allowed; on a relative-density-one prime set G, all actual chosen p_r in §4 obey p_r>r K(r).

Fix now an arbitrary nondecreasing target function H(t)→∞. Take T(t)=min(sqrt(H(t)), sqrt(log t)) for large t, nondecreasing with H/T→∞. On a density-one set of odd m the base deficit in (5) from log m is o(sqrt(log m)), by its bounded expectation. We claim that for every fixed η>0, all but O(η) upper relative density of odd m have an actual prime factor r∈G with r≥m^η. To see this first on [1,X], the expected log of the part of m supported on primes ≤X^η is ≤O(∑_(r≤X^η) log r/(r−1))=O(η log X+1), using the same valuation probability bound and Mertens. If m≥X^.5 and every prime factor is ≤X^η, this log is ≥.5log X; Markov bounds such m by O(η), and m<X^.5 are negligible. Among m with a prime factor r>X^η, those divisible by a prime r∉G in (X^η,X] have relative density at most
    O(Σ_(X^η<r≤X,r∉G) 1/r)+O(π(X)/X)=o(1)
for each fixed η, by partial summation of the relative-density-zero prime complement over this fixed-power band (its total prime reciprocal sum is O(log(1/η))). Thus the desired prime r≥X^η≥m^η exists on all but O(η) upper density, as claimed.

For such an m the corresponding p_r contributes excess log(p_r/r)>log r/T(r)≥η log m/T(m). Since T(m)≤sqrt(log m), the base deficit o(sqrt(log m)) is negligible versus this excess for each fixed η. Moreover H(m)/T(m)→∞, so eventually half this excess exceeds log m/H(m). Consequently
    Q_s(m) ≥ exp[(1+1/H(m))log m] = m^(1+1/H(m))            (8)
off a set of upper relative density O(η). The target bound does not depend on η, so letting η→0 shows that (8) holds on a density-one set of actual odd m. This holds for every fixed prescribed nondecreasing H→∞, under GRH and the bad prime-multiplier premise. For example it implies excess exp((log m)^(1−ε)) at density one for every fixed ε>0. The statement cannot be upgraded to a fixed positive power gain at density one by this argument.

A complementary fixed positive exponent version: with K(r)=r^ε the cited fixed-D proof gives upper relative density at most C_s ε of bad primes, for sufficiently small fixed ε>0. Given any target τ>0, choose fixed η>0 small enough that the smooth exclusion above has upper density ≤τ/3. Choose ε>0 sufficiently small that C_s ε times the bounded reciprocal mass log(1/η) of the power band is ≤τ/3 (the partial summation uniform upper density estimate gives this bound). Then at least 1−τ lower relative density of actual odd m have some prime r≥m^η with p_r>r^(1+ε). Its one excess ε log r≥εη log m and the base deficit o(log m) give
    Q_s(m) ≥ m^(1+εη/2).
Thus for every target density arbitrarily close to one, a sufficiently small fixed positive power improvement holds on a set of at least that lower relative density, under the same named hypotheses. In particular a fixed positive-density polynomial gain needs only the existing fixed-menu GRH cutoff. Both are actual transfers from prime-rank height to composite exponent squareparts; neither establishes an unconditional squarepart upper bound or original squarefree infinitude.


## 7. Exact prime-power caps and a weighted composite-spectrum sufficient condition

Still for a fixed seed color with 1∉B, let
    k_l=min{j≥1:l^j∈B},  k_l=∞ if absent,
for each odd prime l. These are exact actual prime-power forbidden thresholds; any higher forbidden power is redundant. Under the product law of §2, simultaneous avoidance of all these powers has probability
    P0=∏_(l:k_l<∞)(1−l^−k_l).
Consequently δ≤P0 unconditionally. If Σ_l l^−k_l diverges then δ=0 (log and upper relative density zero), irrespective of any other owner periods. In particular positive upper density of genuine squarefree multipliers requires a convergent reciprocal sum over all bad prime multipliers. For the plus seed colors, apart from the fixed finite seed factors, those bad prime multipliers are EXACTLY the odd-prime native ranks d of genuine base-two Wieferich owners in the color, by §4. Hence positive upper density of a fixed homogeneous color would imply a logarithmically negligible bad-prime-rank spectrum, far stronger than merely infinitely many good prime ranks. Conversely any divergent reciprocal set of bad prime ranks drives the actual color density to zero; it does not force finite good rows.

Suppose P0>0. Conditional on simultaneously v_l<k_l for all finite k_l, the prime valuation coordinates remain independent, now truncated geometric laws. This is exact by finite conditioning and then decreasing limits (the event has positive probability); coordinates with k_l=∞ unchanged. Remove every b∈B divisible by any of the excluded prime powers. For remaining composite b=∏l^a, a<k_l at every factor with finite cap, put
    w(b)=∏_(l^a||b) (l^−a−l^−k_l)/(1−l^−k_l),
where l^−∞=0. This is the exact CONDITIONAL probability that b divides the multiplier. Each factor is at most l^−a, and can be appreciably smaller when a is just below the cap. Applying the decreasing-event Harris inequality to the truncated product law and taking limits gives the unconditional inequality
    δ ≥ P0 ∏_(remaining b)(1−w(b)).                         (9)
This version is worth distinguishing from a crude summability of the unconditioned rank periods: if Σ_l l^−k_l<∞ and Σ_remaining w(b)<∞, then δ>0, proving infinitely many actual squarefree rows of the fixed shift. Natural lower density is not asserted from this weighted series alone (the Davenport–Erdős theorem gives logarithmic and upper density); if the stronger unweighted residual reciprocal series converges, §2 gives positive lower density. Extra optional prime-power caps not in B can also be imposed provided their reciprocal sum is finite; the lower product remains valid for the subset they define.

Equivalently δ=0 forces either divergent exact prime-power reciprocal mass or, after the exact all-cap conditioning, divergent conditional composite-period mass. This supplies a direct actual W-rank spectral dichotomy for the homogeneous fixed shifts, requires no actual prefix-owner count, and permits much more concentrated native period spectra than unconditional reciprocal summability. Neither divergence alternative is excluded here.


For clarity the thresholds k_l in §7 have an explicit arithmetic interpretation (no general translated progression issue). For a squarefree PLUS seed F_s, if l|F_s then k_l=1: the ordinary seed prime l lifts when the multiplier contains l by LTE. If l∤F_s, then k_l is exactly the smallest j≥1 for which a genuine base-two Wieferich prime p has tame rank 2^(s+1)l^j, or ∞. An ordinary p whose forbidden modulus is a pure prime power l^j has p=l (its lifted period contributes p); its odd tame part divides p−1 and is simultaneously an l-power, hence equals 1. Thus j=1 and p divides the seed, as above. The negative seed color has the analogous criterion with 2-primary tame rank ≤s instead of exactly s+1; union the two for simultaneous signs. In particular finiteness of the good multipliers of a fixed squarefree plus color is EXACTLY equivalent to:
(i) every sufficiently large odd prime l has a W prime of rank 2^(s+1)l; and
(ii) every odd prime l not dividing F_s has at least one W prime of rank 2^(s+1)l^j for some j≥1.
For necessity apply the exact downward-closed prime-power criterion. Conversely (i) leaves finitely many possible multiplier primes, and (ii), together with the seed factors, caps their exponents, leaving finitely many possible m. This specializes the abstract criterion to actual W rank support and is consistent with the distinct-height counting obstruction of §5. It is not known whether these rank demands hold.
