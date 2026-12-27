# A counting-function and rank-spectrum criterion for a fixed shifted power to have infinitely many squarefree values

*AI-assisted conditional partial result. It supplies sufficient conditions for squarefree infinitude of one genuine fixed shift, and an equivalent obstruction that an eventual-nonsquarefree cover with a sublinear actual prefix-owner subsequence must evade. The hypotheses on the global Wieferich count and target-rank spectrum are not proved here, so the unrestricted Erdős #1102 cases remain open.*

## 1. Setup and elementary anchored criterion

Fix integers a≥2,c≠0, gcd(a,c)=1, and suppose some positive n0 has a^{n0}+c squarefree in absolute value. Let u=−c/a^{n0}=A/B in reduced rational form; u≠±1 by the seed. We may use absolute values for a finite initial negative part, and omit initial zero terms if any. Let C(N) be the number of distinct primes p having some actual square contact p²|a^n+c with 1≤n≤N. Let W_c be the set of odd base-a Wieferich primes with an actual square contact at some positive exponent. For p∈W_c, put

    q_p=ord_p(u)=ord_{p²}(u)>1,
    d_a(p)=ord_p(a),
    k_p=d_a(p)/q_p.

The equal target orders follow because u equals some power of a modulo p², whose subgroup has prime-to-p order at a native Wieferich prime. The seed gives q_p>1. In particular p∤q_p. For each p in this set,

    p² | Φ_{q_p}(A,B),

the homogeneous cyclotomic factor: p divides no earlier proper-order factor of A^{q_p}−B^{q_p}. Uniformly log|Φ_q(A,B)|≤h_* φ(q)+O_{a,c,n0}(1), h_*=log max(|A|,|B|), by the absolutely summable smaller-base correction in the cyclotomic product.

Recall the exact [all-integer privacy and prefix criterion](dyadic-all-integer-privacy-growth-alternative.md#2-a-fixed-anchor-density-and-prefix-owner-criterion): if

    Σ_{p∈W_c} 1/q_p <∞,                                    (1)

then for every η>0 there is one fixed admissible anchor H (depending on η and the sequence) such that the number F(N) of genuine squarefree values through N satisfies

    F(N) ≥ (1−η) floor((N−n0)/H) − C(N)                     (2)

for sufficiently large N. For clarity the proof freezes all primes up to a fixed Q with H containing their exact lifted orders; all prime factors of H can be chosen ≤Q. Every remaining ordinary owner p has p>Q, p∤H, and its compatible multiplier period is divisible by p ord_p(u). Their reciprocal sum is O(1/(sqrt Q log Q)) by the fixed rational numerator product. Every remaining Wieferich owner has period divisible by q_p; the sum of those reciprocals can be made small by (1). The +1 rounding terms charge actual prefix owners, not all hypothetical primes. This proves (2). Thus liminf C(N)/N=0 suffices for positive upper density, and C(N)=o(N) suffices for positive lower density. In particular, under eventual nonsquarefreeness and a sublinear-prefix subsequence, the reciprocal series (1) must diverge.

We replace (1) by explicit count/spectrum conditions. These do not themselves assert sublinear prefix growth.

## 2. A general global counting and rank-spectrum criterion

Write, for t≥1 and dyadic Q=2^j≥2,

    N_W(t)=#{p∈W_c : log p≤t},
    K(Q)=#{q_p : p∈W_c, Q≤q_p<2Q},
    M(Q)=#{p∈W_c : Q≤q_p<2Q}.

These use actual square-owner primes and exact target ranks, with no truncation of exponents. As remarked above, grouping by the distinct ranks in a band gives

    Σ_{p∈W_c, Q≤q_p<2Q}log p ≪_{a,c,n0} Q K(Q).            (3)

The p² factor permits the constant 1/2 in front of the sum of log cyclotomic norms, though it is not needed for the criterion. Thus for every real T≥1,

    M(Q) ≤ N_W(T)+C Q K(Q)/T,
    Σ_{p∈W_c, Q≤q_p<2Q}1/q_p
       ≤ N_W(T)/Q+C K(Q)/T,                              (4)

where C is fixed: split according as log p≤T or log p>T and apply (3) to the latter. It follows at once that (1) holds under the general condition

    Σ_{j≥1} inf_{T≥1} [N_W(T)/2^j + K(2^j)/T] <∞.        (5)

The fixed constant C in (4) can be absorbed into this criterion, and each infimum may be approximated within 2^{-j} if not attained. Any fixed finite set of exceptional owners or ranks is immaterial. One may bound N_W by the global count of all base-a Wieferich primes, whether or not they actually own the shift.

### Polynomial-logarithmic counting and power-sparse rank support

Assume N_W(t)≪(1+t)^α for fixed α>0. For K(Q)>0 choose T=(Q K(Q))^{1/(α+1)} in (4). This gives

    M(Q) ≪ (Q K(Q))^{α/(α+1)},                          (6)
    Σ_{p in band}1/q_p ≪ K(Q)^{α/(α+1)}/Q^{1/(α+1)}.   (7)

Consequently if K(Q)≪Q^β for some β<1/α, the reciprocal series converges by geometric summation. More sharply the support bound

    K(Q) ≪ Q^{1/α}/(log Q)^{(α+1)/α+ε}

for any fixed ε>0 also suffices, by summing (7) over dyadic Q. In particular a global logarithmic Wieferich bound W_a(X)=O(log X), much weaker than many familiar heuristics, together with either power-sparse target-rank support or

    K(Q)≪Q/(log Q)^{2+ε},

implies the fixed-anchor density result (2). Under the additional sublinear-prefix assumption this proves infinitely many genuinely squarefree values of the specified fixed shift. For α<1 the crude K(Q)≤Q is already sufficient; this is the immediate familiar consequence of logp≪q_p and a power-sublogarithmic owner count.

Conversely, if the shift is eventually nonsquarefree, liminf C(N)/N=0, and N_W(t)=O(t^α), then

    Σ_{j≥1} K(2^j)^{α/(α+1)} / 2^{j/(α+1)}=∞.          (8)

In the logarithmic case α=1, this forces infinitely many dyadic rank bands with K(Q)>Q/(log Q)^{2+ε} for each ε>0. In particular the logarithmic growth exponent of the actual distinct native target-rank spectrum must be full, limsup_{K(Q)>0}log K(Q)/log Q=1. This is a global rank-spectrum restriction under eventual nonsquarefreeness, not the distinct-rank-by-prefix adaptive anchor lower bounds previously proved.

### Smooth target ranks under stretched-log counting

Suppose the actual native target ranks have prime factors in one fixed finite set S of r primes (a finite union of such sets is equivalent to using their union). Then

    K(2^j) = O_S((1+j)^{r−1}).                            (9)

To see this, write q as the product of powers of the r fixed primes. In a log-interval of length log 2, choosing r−1 exponents leaves O(1) choices for the last, and each chosen exponent is O_S(j+1). This includes one-prime support with K(Q)=O(1).

Assume only the global stretched-log bound

    N_W(t) ≪ exp(C_0 t^γ),     0<γ<1/r,

for a fixed positive constant C_0 (thus this can be substantially weaker than any power of log prime height). Choose T=(c_0 log Q)^{1/γ} with fixed c_0>0 small enough that C_0 c_0<1/2. Then the two terms in (4) are O(Q^{−1/2}) and O((log Q)^{r−1−1/γ}), respectively. The latter exponent is less than −1, hence both are summable over dyadic bands. This proves (1). More generally the same argument applies to any rank spectrum with K(2^j)≪j^σ and γ<1/(σ+1). In particular for target ranks that are all powers of a fixed prime, a bound W_a(X)≪exp(C_0(log X)^γ) for any γ<1, plus the sublinear prefix-owner condition, suffices for squarefree infinitude. No such bound on W_a or rank-spectrum restriction is asserted for arbitrary fixed shifts.

## 3. A direct small-order-drop reciprocal summability criterion

Assume now a and |c| are multiplicatively independent, so a and |u| are too. For W_c, the subgroup generated by a,u modulo p² lies inside <a> (by the actual square contact), and its order is d_a(p). The short-relation numerator product argument of the [aggregate native-depth inventory](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md#2-the-aggregate-native-depth-rank-two-inventory) proves

    Σ_{p∈W_c, d_a(p)≤V} log p ≪ V^{3/2}.                (10)

Indeed choose ceil(sqrt V) for the box of independent powers of a,u; one collision mod p² gives a nonzero rational a^i u^j−1 whose numerator is divisible by p². Its logheight is O(sqrt V); there are O(V) such exponent pairs including negative exponents (u may be negative, but independence of the absolute values makes the relations nonzero). Multiplying all numerator magnitudes proves (10). Coprimality with p ensures denominators cause no issue.

Fix a dyadic target-rank band Q≤q_p<2Q, and a subfamily of owners whose tame order-drop ratio satisfies k_p≤G(Q). Each then has d_a(p)≤2Q G(Q). By (10) the total logp mass of this subfamily is O((Q G(Q))^{3/2}). The same height-splitting argument as (4), or combining this mass bound with N_W(T)≪T^α, gives their reciprocal contribution

    ≪ (Q G(Q))^{3α/[2(α+1)]}/Q.                           (11)

In particular for α=1, the contribution is O(G(Q)^{3/4} Q^{−1/4}). Thus the subfamily with

    k_p ≤ q_p^{1/3−δ} (fixed δ>0)

has a convergent reciprocal target-rank sum, even if its distinct q spectrum has full power density. More sharply, for α=1, the critical logarithmic threshold

    k_p ≤ q_p^{1/3}/(log q_p)^{A_0},       A_0>4/3         (12)

also gives summability, since (11) is then O((log Q)^{−3A_0/4}). In forming G(Q) on a dyadic band, changing q to Q alters only fixed multiplicative constants (finite small bands can be omitted).

For general α<2 the critical power is (2−α)/(3α): the small-drop family k_p≤q_p^{(2−α)/(3α)−δ} is summable, and so is the logarithmically attenuated endpoint k_p≤q_p^{(2−α)/(3α)}/(log q_p)^{A_0} if A_0>2(α+1)/(3α). If α≥2 no useful positive power threshold is asserted from (11).

These are all-height results using actual square contacts, not formal Kummer rank distributions. Notice the different order roles: q_p is target order modulo p² (equal to tame target order here), d_a is original base order, and k_p=d_a/q_p is the actual order loss from the contact exponent before any new anchor selection.

Combining this with §2 permits a disjunctive hypothesis. For example suppose N_W(t)=O(t), and outside (12) the actual target-rank spectrum is power sparse; then the small-drop part has a summable reciprocal sum by (11), and the large-drop part by (7) with its own restricted K(Q), so the full series converges. With sublinear actual prefix growth this proves squarefree infinitude of the fixed shift. Conversely under eventual-nonsquarefreeness, N_W(t)=O(t), and sublinear prefix growth along a subsequence, the **large-drop W subfamily**, k_p>q_p^{1/3}/(log q_p)^{A_0}, must itself have a divergent reciprocal target-rank sum and hence a nearly full target-rank spectrum on infinitely many dyadic scales as in (8) for that restricted spectrum. Bounded drops or equal base-target orders alone cannot supply the required recurrent Wieferich cover under these hypotheses.

## 4. Scope and a limitation on further conclusions

The global counting functions in §§2–3 are functions of prime height, not the prefix exponent count C(N). In particular a bound on C(N) does not automatically bound N_W(t), since a prime can have its first square contact at an exponent much larger than its logarithmic height. Conversely N_W(t) only counts native Wieferich owners, not ordinary square owners. Thus we keep the additional prefix condition exactly as in (2).

When (1) is proved by one of the explicit criteria, the fixed-anchor density conclusion is for **actual integer exponents** and fully squarefree values, not just Haar survival or an ordinary-only sieve. The squarefree seed is used to screen all low primes at that anchor. Still none of the stipulated global counting and rank-spectrum conditions is established here for the entire actual owner set of an unrestricted dyadic shift, and no theorem of fixed-shift squarefree infinitude is claimed. The new point is to separate rank-count capacity (a cyclotomic height bound) from total prime-height growth, making it possible to disprove an eventual-bad cover in broad sparse-rank or restricted-drop situations without assuming a reciprocal series outright.

## 5. Prefix pruning by independent height and tame-rank floors

We can replace the separate prefix condition in the direct criterion by a structural condition on ordinary owners. Continue to assume a squarefree seed, multiplicative independence of a and |c|, and the convergent W reciprocal series (1) (for example from §§2–3). Let C_W(N) count native base-a Wieferich primes with a square contact through N. Assume C_W(N)=o(N). Two sufficient global height conditions for this last assumption are:

* N_W(t)=O((1+t)^α), α<1, since log p≤(N log a+O(1))/2 for each prefix square owner.
* N_W(t)=O(1+t), **conditional additionally on the named rational ABC* inequality** in [§9 of the valuation-one matching note](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md#9-conditional-on-the-named-checked-rational-abc-statement-actual-valuation-one-matching-without-recurrence-premises). That exact tower statement gives log(|a^n+c|/rad(|a^n+c|))≪_{a,c}n/loglog(n+exp(exp(1))) by the primitive fixed-coefficient triple. A square contact contributes at least log p to this deficit, hence log p≪_{a,c}N/loglog(N+exp(exp(1))) uniformly for prefix contacts. (The bound is eventually increasing; fixed initial rows can be absorbed.) Thus C_W(N)=O(N/loglog N)=o(N). This second sufficient condition is explicitly conditional on ABC* as well as the stipulated logarithmic native count.

For every actual square owner p, excluding the fixed primes dividing 2ac, retain d_p=ord_p(a) and q_p=ord_p(u) with u=A/B=−c/a^{n0}. We have q_p|d_p, since an actual square contact gives u≡a^{n−n0} mod p². The squarefree seed excludes q_p=1 for W, but an ordinary owner can have q_p=1; include that bounded target rank here.

The same short-relation proof as (10), now using the subgroup modulo p rather than modulo p², shows unconditionally

    Σ_{p actual owner, d_p≤D} log p ≪_{a,c,n0} D^{3/2}.

Indeed the jointly generated group <a,u> modulo p is <a> of order d_p, and a square box of side ceil(sqrt D)+1 gives one nonzero rational relation numerator divisible by p; multiply O(D) nonzero numerator magnitudes of logheight O(sqrt D). Independence of the absolute bases is used here. Also

    Σ_{p actual owner, q_p≤Q} log p ≪_{a,c,n0} Q²,

by the nonzero product of |A^j−B^j| for 1≤j≤floor Q, all having logheight O(j). These two inventories are over all actual owners, not only prefix owners, and each distinct prime is charged once.

Now choose η=1/8 and the fixed anchor H from the proof of (2), freezing a sufficiently large finite set of primes so that the sum of remaining compatible reciprocal periods on that progression is ≤η. Write L=floor((N−n0)/H) for the number of its positive multipliers. In particular for *any subset* of remaining owner primes with at most R distinct actual prefix owners, the number of its square-contact rows on this progression is at most

    η L+R,

using the same union bound: each compatible prime contributes at most L/period+1 and all incompatible primes contribute zero. All frozen primes give no square contact there. This union bound applies even if the subset is chosen anew for each N.

Fix small positive constants κ, κ_d, κ_q depending on H and the sequence. Call an ordinary owner unwanted through N if it has any of

    p≤κ N log N,
    d_p≤κ_d (N log N)^{2/3},
    q_p≤κ_q sqrt(N log N).

By Chebyshev's estimate π(Y)≪Y/log Y, the first class has O(κ N) distinct primes for every sufficiently large N (κ fixed). After pruning this class, each remaining p has log p≥log N for large N. The two displayed inventory bounds then give at most O(κ_d^{3/2}N) and O(κ_q² N) distinct primes in the second and third classes, respectively. Fixed exceptional primes can be included at O(1) cost. Add all native owners through the prefix to the unwanted set, at cost C_W(N)=o(N). Choosing κ, κ_d, κ_q sufficiently small makes the combined distinct count ≤L/4 for all sufficiently large N, because H is fixed.

Therefore at least 5L/8 of the anchored rows are free of *all unwanted* square contacts. If the shift is eventually nonsquarefree, after discarding the finitely many early squarefree exceptions, at least L/2 such rows each have an actual ordinary square owner satisfying simultaneously

    p>κ N log N,
    d_p>κ_d (N log N)^{2/3},
    q_p>κ_q sqrt(N log N).

These are actual integer rows, not a local random model. For large N such p exceeds N+n0; since p is ordinary to a, its lifted order is p d_p>N, so it has at most one square-contact row in the entire prefix. Choosing one owner for each of the anchored rows supplies distinct primes.

There is also an exact lifted-rank distinction: if j=n−n0>0 is such an anchored hit, then j≤N<p and p∤j. By u≡a^j mod p²,

    ord_{p²}(u)=pd_p/gcd(pd_p,j)=p q_p.

Since p∤q_p, this says that v_p(A^{q_p}−B^{q_p})=1; the primitive factorization with q_p the tame exact target order then gives v_p(Φ_{q_p}(A,B))=1 as well. Thus the high ordinary square owners of actual rows have exactly valuation one at their primitive target cyclotomic contact, unlike the native owners in §1. No extra valuation conclusion about the actual shifted row beyond its square contact is asserted.

Conversely, suppose on an unbounded sequence N_i the whole ordinary prefix-owner set is covered by the union p≤f_1(N_i), d_p≤f_2(N_i), q_p≤f_3(N_i), where the functions satisfy f_1(N)=o(N log N), f_2(N)=o((N log N)^{2/3}), f_3(N)=o(sqrt(N log N)) along this sequence. This is a uniform prefix coverage assumption, and different owners may use different bounds. Then for the three fixed thresholds already chosen, every ordinary prefix owner is unwanted for large i. Every native owner is also unwanted. At least 5L/8 anchored rows are therefore genuinely squarefree through N_i, proving positive upper density (positive lower if coverage holds for all large N). In particular it proves fixed-shift squarefree infinitude under these stated hypotheses, without assuming C(N)/N has a zero subsequence. The prefix condition in (2) is recovered directly by the same three inventory prunings if desired.

No such uniform ordinary prefix coverage is currently established for a general fixed shift. The conclusion instead isolates an explicit high-prime, high-both-rank, ordinary-private square-owner obstruction on a positive proportion of one fixed anchored progression. The native-prefix hypotheses, and the optional ABC* condition to obtain one of them, must not be dropped.
