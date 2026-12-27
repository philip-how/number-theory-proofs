# Largest tame-rank coordinate selection yields a quadratic log-log-squared prime-divisor corridor

This note strengthens the preceding full signed CRT anchor sieve by selecting forbidden coordinates through the **actual tame rank of the fixed target**. It yields absence of every new prime divisor, not merely square owners, through the larger height on the same prime-offset rows.

## 1. Statement

Retain the fixed affine-exponential menu F_i(n)=A_i a_i^n+B_i, common nonzero fully squarefree positive anchor n0, fixed anchor-safe local progression, fixed direction data and notation u_i,v_i,D0 from the preceding all-zero weighted CRT sieve. In particular the fixed coefficient/base exceptional primes have the local square-avoidance already ensured by the prescribed progression. For fixed 0<ε<1/4, put x=log X, z=log x, Z=ζ x with sufficiently small fixed ζ>0. For sufficiently small fixed κ>0, take

    Y=κ x² z².

For every large X some stride L≤X^ε respects the progression, with N=floor((X−n0)/L), and admits at least

    N exp(−C x/z)/log N

prime offsets r in (N/2,N] giving actual positive rows n=n0+Lr≤X with the following properties.

1. Every prime p≤Y outside the fixed coefficient/base exceptional set has exactly the same valuation in every F_i(n) as at the anchor F_i(n0). Thus **no new prime divisor p≤Y**, and in particular no square p²≤Y² with p≤Y, occurs. The fixed exceptional primes remain square-avoided.
2. Every new prime divisor has base rank >Z and all chosen direction ranks >Z/D0, outside the fixed exceptional set. No remaining square owner divides L, and the same global normalized Fermat-quotient ordinary/nonordinary reduction holds.
3. If all u_i≠±1, every ordinary square owner p≤K=N exp(−C' x/z) is absent for a sufficiently large fixed C'. The preceding primitive-residue branch exclusion p≡1 modr, p≤r^{3/2−δ}, holds for each fixed δ>0.

The proof is unconditional. This improves the all-prime height from κ x² z to κ x² z² and gives a stronger local prime-factor corridor. For generic fixed targets, unrestricted prime square owners above these heights are still uncontrolled.

## 2. Freeze complete small and Page coordinates

Use precisely the stride of the all-zero weighted CRT sieve, now with the larger Y. Choose ζ small enough for log L0≤ε x/2, where

    L0=∏_{q≤Z, q prime} q^{floor(log Y/log q)}.

Since Y^{1/3}=o(Z), log L0≤2ϑ(Z)+∑_{j≥3}ϑ(Y^{1/j})=O(Z) uniformly for fixed sufficiently small κ. Include the prescribed fixed progression. At the Page conductor/height cutoff exp(sqrt x) freeze all prime factors of the possible exceptional conductor f_* in (Z,Y*], Y*=x^20, and their complete descending p−1 closure for primes p>Y, imposing p(p−1)|L at every such closure prime. Double any newly frozen q>Z with q²≤Y to ensure q²|L. This is the same construction as before; total extra log cost O(sqrt x z)=o(x), so L≤X^ε. Thus all prime-power parts q^e≤Y for primes q≤Z or any newly frozen q|L are completely contained in L. Every p|L>Y is square-avoided at the anchor by its complete frozen order modulo p².

The fixed primes dividing any F_i(n0) outside the exceptional set are finite. For large X, L0 is divisible by p(p−1), so their value mod p² is preserved at the anchor, including its valuation exactly 1.

## 3. Select tame prime-divisor coordinates instead of square mismatches

For p≤Y outside fixed exceptional primes, the normalized ordinary congruence for a prime divisor is

    u_i ≡ (a_i^L)^r mod p.

Write D_p=ord_p(a_i^L). Since r>N/2>Y and r is prime, gcd(r,D_p)=1, so a necessary condition for any such contact is

    ord_p(u_i)=D_p.

Because L contains every small prime-power part of p−1 with primes q≤Z (and similarly frozen q|L), all prime factors of D_p exceed Z and are not frozen. As Z³>Y, the only possibilities are

    D_p=1, q, q², or q1 q2 with Z<q1<q2.

If D_p=1 and contact occurs then u_i≡1 modp, making p a fixed anchor prime divisor (u_i=1 as a rational number would contradict nonzero anchor). Its valuation is already exactly preserved by §2. If u_i=−1, then the necessary rank equals 2 for odd p, impossible here since every D_p>1 has factors exceeding Z. Thus the root-of-unity target case introduces no new prime contact constraints.

For a nonroot-of-unity rational u_i≠±1 and D_p>1 satisfying the necessary rank equality, the subgroup of order D_p in the cyclic group modulo p contains u_i as a generator. The congruence in r has a unique residue class modulo D_p, which is a unit because u_i is a generator. We exclude one reduced residue:
* if D_p=q, choose the coordinate modulo q;
* if D_p=q², choose modulo q²;
* if D_p=q1 q2, choose the **larger** q2 coordinate modulo q2.

All these coordinates necessarily mismatch the anchor r=0, and all are reduced. Avoidance suffices to remove the prime divisor itself. If a potential p fails the necessary equality it has no contact on these prime offsets and requires no exclusion. Note that p may itself divide L when p≤Y; the tame rank argument still applies, since the order divides p−1. No ordinary-lift assumption is used for this low-height step. Thus unknown nonordinary primes are included.

Combine these low forbidden sets and the same low direction constraints from the all-zero CRT note, modulo s_q=q² when q²≤Y and s_q=q otherwise; lift first-depth residues as necessary. Let b_q and w_q=b_q/φ(s_q) be the union counts and weights. Every selected q>Z is coprime to L and f_* and is at most Y*=x^20. We establish estimates on max w_q and λ=∑w_q below.

## 4. Uniform two-linear-prime sieve

We shall use, for even m≥2 and t≥3, the absolute uniform bound

    # {r≤t: r and mr+1 both prime}
      ≪ (t/(log t)^2) S(m) + t^{1/10}(1+log t)^5,
    S(m)=∏_{ℓ|m, ℓ>2 prime}(ℓ−1)/(ℓ−2).               (4.1)

For odd m, at most the prime r=2 can occur, which is immaterial whenever r>Z. This is the same proved estimate from the unconditional all-color native cutoff appendix. Here is its exact elementary sieve justification to record uniformity. Put s=t^{1/20}; pairs with r>s have r(mr+1) free of prime factors≤s. The forbidden count mod prime ℓ is ν_m(ℓ)=1 for ℓ|m and 2 otherwise; thus the count on any squarefree d is t ν_m(d)/d+O(ν_m(d)), with ν_m(d) multiplicative. By the [Selberg upper-bound sieve, Theorem 13.1](https://kskedlaya.org/ant/chap-selberg.html), with the bound |λ^+(d)|≤3^{ω(d)} and level s², the upper count is at most t/H_m(s)+O(s²(1+log s)^5), where

    H_m(s)=∑_{d<s} μ²(d) ∏_{ℓ|d} ν_m(ℓ)/(ℓ−ν_m(ℓ)).

The error follows by summing 3^{ω(d)}ν_m(d)≤6^{ω(d)} on squarefree d, bounded by the six-fold divisor function. Omitted r≤s cost ≤s. Relative to fixed m=2, the only local changes at odd ℓ|m are from 2/(ℓ−2) to 1/(ℓ−1), difference Δ_ℓ=ℓ/[(ℓ−2)(ℓ−1)]. Expanding local summands and dropping coprimality in the nonnegative convolution gives

    H_2(s)≤H_m(s)∏_{ℓ|m,ℓ>2}(1+Δ_ℓ)≪H_m(s) S(m),

since the ratio to the displayed S factor is 1+1/(ℓ−1)^2, with convergent product. The fixed dimension-two estimate H_2(s)≫(log s)^2 is standard (e.g. [Selberg sieve asymptotic, §14.2](https://kskedlaya.org/ant/chap-selberg2.html), with local densities 1/2 at 2 and 2/ℓ at odd ℓ). This proves (4.1) with constant independent of m.

For all k, S(k) as defined by the same product has mean bound

    ∑_{k≤H} S(k) ≪ H,    ∑_{k≤H} S(k)/sqrt k ≪ sqrt H,

and for 1≤H≤K,

    ∑_{H<k≤K} S(k)/k ≪ 1+log(K/H).

Indeed expand S(k)=∑_{d|k}g(d), where g multiplicative on squarefree odd d with g(ℓ)=1/(ℓ−2), and ∑ g(d)/d converges. This proves the first mean and the others by partial summation. For prime q>Z, S(kq)≤2 S(k) for large X.

In the applications here Z≤t≤Y/Z, so log t∼z uniformly. The error in (4.1) is then absorbed by t/z²: t^{1/10}(1+log t)^5=o(t/z²) uniformly for t≥Z∼x. Thus every even m=kq with q>Z has the simpler bound C S(k)t/z² over this entire range. Odd m yields no such pairs with the variable prime>Z.

## 5. Single and deep rank weights

For D_p=q, each eligible p has rank ord_p(u_i)=q and p≡1 modq. The nonzero numerator u_i^q−1 has log height O_i(q) and each such p≥q+1, so their number is O_i(q/log q). Hence the contribution to w_q is O_i(1/log q)=O_i(1/z) uniformly.

For the sum λ_single over q≤sqrt Y use this bound and π(sqrt Y)≪sqrt Y/log Y, obtaining O_i(sqrt Y/z²). For sqrt Y<q≤Y^{3/4}, apply Brun–Titchmarsh π(Y;q,1)≪Y/(q log Y), sum weight O(Y/(q² z)) using the reciprocal-prime-square tail to get the same O(sqrt Y/z²). For q>Y^{3/4}, use trivial count Y/q and sum weight O(Y/q²) to get O(Y^{1/4}/log Y), negligible. Thus

    λ_single ≪ sqrt Y/z² = sqrtκ x/z,

uniformly over the fixed menu (constant depends on target heights).

For D_p=q², eligible p≡1 modq², so at most Y/q² such primes. Each contributes weight ≤1/φ(q²), making max such weight O(Y/Z^4)=o(1) and total O(Y/Z³)=o(1) even summing over all integers q>Z. Direction weight estimates remain O(1) in sum and O(1/Z) individually, by the same logarithmic inventory and Mertens as in the preceding theorem.

## 6. Two distinct rank primes: use the larger coordinate

For D_p=q1 q2 with q1<q2, necessarily

    p=k q1 q2+1,  k≤Y/Z²=:K_*

with q1,q2,p prime and k even. We charge the coordinate q2 with weight at most 1/(q2−1)≪1/q2. Counting **all** such pairs, even without rank equality, is an upper bound.

For a fixed k let B=sqrt(Y/k). Then Z<q1≤B and q1<q2≤Y/(k q1). For each fixed q1, (4.1) and its simplified form give partial-summation bound

    ∑_{q1<q2≤Y/(k q1), q2,kq1q2+1 prime} 1/q2
      ≪ S(k)/z² · [1+log(Y/(k q1²))]
      = S(k)/z² · [1+2 log(B/q1)].

For q2 cutoff t in [q1,Y/(kq1)] we used the pair count ≤C S(k)t/z², then its endpoint and reciprocal integral; all t≥Z and ≤Y/Z. Summing over prime q1∈(Z,B], the factor [1+2log(B/q1)] sums to O(B/z), uniformly (prime counting plus partial summation, or dyadic intervals, using log q1≥log Z∼z). For B<Z the sum is empty. Thus the total k-th pair weight is O(S(k) sqrt(Y/k)/z³). Sum k≤K_* using the mean bound §4 to conclude

    λ_pair ≪ sqrt Y sqrt K_* / z³
            = Y/(Z z³) ≪ (κ/ζ) x/z.                   (6.1)

We also need the maximum individual q weight, not just the sum. Fix the chosen larger prime q>Z. Put H=Y/q² and J=Y/(q Z)≥H. For each integer k≤J, possible first prime q1 lies in (Z,min(q,Y/(kq))]. Again the simplified uniform pair count with m=kq gives O(S(k) min(q,Y/(kq))/z²) pairs when this interval is nonempty. Divide by q−1 and split at k≤H. When H≥1, the first contribution is O(H/z²) and the second O(H(1+log(J/H))/z²) by §4. When H<1, there is no first part and the second is O(H(1+log J)/z²) if J≥1 (otherwise none). Since J/H=q/Z and for H<1 we have J<q/Z, in both cases

    w_q^pair ≪ Y/(q² z²) · [1+log(q/Z)]
              ≪ Y/(Z² z²) = O(κ/ζ²),                  (6.2)

using that t^{-2}(1+log t) is bounded for t=q/Z≥1. Constants are uniform in X,q,k and independent of small fixed κ.

The choice of **larger** q coordinate is important: it produces (6.1) by the B/q1 weighted sum, without an extra harmonic log loss on k. This is legitimate because both tame coordinates mismatch whenever the target generates the subgroup.

## 7. Apply the full signed CRT theorem and conclude

Combining §§5–6 across the fixed menu and directions gives

    λ ≤ A sqrtκ x/z,
    max w_q ≤ A_1 κ/ζ² + o(1)

for fixed constants A≥1,A_1 and all large X, κ≤1; the constants are independent of sufficiently small fixed κ. Choose ζ as in §2 and then κ sufficiently small that max w_q≤1/4. Set deterministic R=2ceil(1000 A sqrtκ x/z), T=e^{100Rz}, U=2T, reducing κ again if necessary so U≤N^{1/1000}. This is possible because Rz∼2000A sqrtκ x. These are exactly the hypotheses of the preceding all-zero weighted CRT theorem, with only the weight bound changed from Aκ to A sqrtκ. Low modulus exponents are still≤2, selected q≤Y*, Page conductor is absent from their products, ∑b_q≪x^60, and fixed local progression is frozen in L.

For completeness, that theorem's analytic portion applies to arbitrary such sets: the weighted complete zero sum from Thorner–Zaman Corollary 6.1 is O(N) when U≤N^{1/1000}; full signed primitive-character coefficient relative to D_M factors by ∏ w_q/(1−w_q); replacing truncation at R or R−1 costs e^{-5R}/φ(M). The Page small-conductor/height gap and ≥sqrt x/(40z) distinct low factors for large conductors make the M=1 low prime log-weight (1+o(1))DN/2. Its conditional upper bound for every M≤exp(Rz) is O(D N M^{C_1/z}/φ(M) + N exp(−35Rz)), dropping low q dividing M for the upper count. These analytic estimates do not depend on how the low forbidden sets were chosen.

In our rank-selected sets, low avoidance means every new p≤Y is absent as a prime divisor, while every anchor prime p≤Y outside fixed exceptions retains its exact valuation by §2. All p|L≤Y thus have no square contact, and p|L>Y is already completely frozen. Complete high direction constraints by the same conditional q-count and inventory tail as in the preceding theorem; log-weight loss o(DN). Complete ordinary-prime square avoidance through K=N exp(−C'x/z) for u_i≠±1 using its weighted rational-rank tail for M=pD_p through exp(Rz/2), then raw Brun–Titchmarsh and integer class bounds, with loss o(DN). The change R∼sqrtκ x/z leaves all inequalities intact since D≥exp(−R/1000); choose C' large relative 2A sqrtκ. The exact Fermat-quotient and primitive-residue global reductions use only complete p|L avoidance, fixed targets and L≤X^ε, hence are unchanged. For ordinary p=r diagonal contacts, O(L/logN) exceptions remain negligible; primitive residue branch at p≤r^{3/2−δ} has O(N^{1−2δ}/logN) exceptions as before. Thus log-weight final count is at least (1+o(1))DN/2; D≥exp(−2A sqrtκ x/z) proves the stated lower count.

All statements on prime divisors are confined to the specified height, fixed exceptional primes retain their preceding square-avoidance, and unrestricted square owners remain. No full fixed-shift result follows.

## 8. Optional global rank corridor of height log X · loglog X

The same construction can increase the global base and chosen-direction tame-rank cutoff from Z=ζ x to a constant times xz, without changing the prime-divisor height Y=κ x² z² or the surviving count type. Put T_a=sqrtκ xz and T_d=T_a/D0. First suppose u_i≠±1. In addition to all preceding height constraints, for each prime Z<q≤T_a and **all primes p outside fixed exceptions, without any height restriction**, for which

    ord_p(u_i)=ord_p(a_i^L)=q,

exclude the unique reduced contact residue for r modq. Such p divide the nonzero fixed numerator u_i^q−1 and satisfy p≥q+1. There are O_i(q/log q) of them, so the added weight per q is O_i(1/log q)=O_i(1/z), and its sum over q≤T_a is O_i(T_a/z²)=O_i(sqrtκ x/z). Coincident residues only reduce this upper bound. The sets are coprime to f_* and L: if q|L and q≤T_a≤Y, the entire possible small rank below T_a is frozen; more generally for an unbounded p it is possible that q|L but q survives in ord_p(a_i^L) because the original rank has larger q-exponent than the frozen power. To avoid admitting any frozen q into the analytic low sieve, include in this extra inventory **only q∤L**. This suffices for the base rank conclusion below since an original rank d≤T_a has q-power fully frozen whenever q|L. If u_i=−1 there can be no such rank q>Z, and none of these extra constraints is needed.

Now suppose a new prime divisor p outside fixed exceptional primes has original base rank d=ord_p(a_i)≤T_a. The stride contains every prime-power part of d at primes q≤Z or q|L, since d≤T_a<Y. Its surviving order D_p=ord_p(a_i^L) is therefore 1 or a single prime q>Z not dividing L, because T_a<Z². Since r>N/2>T_a, gcd(r,D_p)=1 and its target order equals D_p. Rank one would force an anchor prime divisor, contrary to newness. Rank q is ruled out by the added low residue constraints, or is impossible for the target −1. This proves the upgraded global base-rank lower bound d>T_a for every new prime.

For each selected direction inventory now use T_d=T_a/D0. The logarithmic inventory remains O(T_d²)=O(x² z²). Its low-q weights have O(1) total as before (Mertens through T_d³; log T_d∼log Z) and max O(1/Z). The large direction-prime conditional sum after Y*=x^20 remains o(1) with this slightly larger inventory, and raw losses at q>exp(Rz) remain negligible. Repeating the exact gcd argument, a new p with ord_p(u_ij)≤T_d would have d≤|k_ij| T_d≤T_a, contradiction. Thus **all chosen direction ranks now exceed T_a/D0**, a logarithmic factor larger than the original cutoff.

The added low weight and enlarged direction inventories leave λ≤A' sqrtκ x/z for a fixed A' independent of small κ, max w≤A_1 κ/ζ²+o(1), and q≤Y*. Choose R=2ceil(1000 A' sqrtκ x/z) in the preceding theorem, shrinking κ as needed for U≤N^{1/1000}. All previous prime-divisor, ordinary-square and primitive-residue corridor conclusions remain unchanged.

A related normalized-target restriction is unconditional for nonroot u_i, but must be stated carefully. On any new prime contact with ord_p(u_i)≤T_a, if r divides D_p then p≡1 modr and p divides the nonzero numerator u_i^d−1 for some d≤T_a. The total logarithm of this fixed finite product is O(T_a²), and for each such prime p the number of possible prime offsets r>N/2 dividing p−1 is at most log p/log(N/2). Summing over distinct p gives at most O(T_a²/log N) prime offsets to delete, negligible relative DN/log N. This argument is valid even for unbounded p. On a remaining low-target-rank contact one has ord_p(a_i^L)=ord_p(u_i)≤T_a. If this rank is 1, the prime is not new. If all its prime factors exceeded Z and were nonfrozen, the rank must be a single q and has been excluded. Therefore any such remaining rank contains a prime q≤Z or a frozen q|L (which can exceed Z). Its original base rank has v_q(ord_p(a_i))>v_q(L), so it contains a prime power q^e>Y whenever q≤Z or q is newly frozen with q²≤Y; for frozen q>Z with q²>Y, q² divides the original rank and again q²>Y. Thus **a small normalized target rank can persist only with a very large power of a stride prime in the original base rank**, outside the direct base-rank corridor. We do not claim unrestricted global normalized-target rank >T_a, because an unbounded p can retain a small q factor in D_p despite a frozen small coordinate of L.

## 9. Multiplicatively independent base-target pairs: global ranks of order (log X)^{4/3}

For each family for which a_i and u_i are multiplicatively independent nonzero rational numbers (no nonzero pair of integer exponents j,k with a_i^j u_i^k=1), one can strengthen its global base and chosen-direction rank cutoff in §8 to T_i=τ x^{4/3}, T_{d,i}=T_i/D0, with fixed sufficiently small τ>0. In particular this applies to every dyadic shift 2^n+c with fixed odd |c|>1, since u=−c/2^{n0} has a nonzero valuation at an odd prime and 2 does not. For multiplicatively dependent families keep the §8 cutoff sqrtκ xz. The menu may contain both types.

For an independent family, consider the prospective new prime contacts p with d=ord_p(a_i)≤T_i, u_i∈<a_i> modulo p, and p outside fixed coefficient/base exceptions. The generated subgroup of the reductions of a_i,u_i has order at most T_i. Let H=ceil(sqrt T_i). Among the (H+1)^2>T_i elements a_i^j u_i^k modulo p, 0≤j,k≤H, two coincide. Their quotient gives a relation a_i^j u_i^k≡1 modp with |j|,|k|≤H, not both zero. By multiplicative independence every such rational difference a_i^j u_i^k−1 is nonzero. The log height of its numerator is O_i(H) including negative exponents. Thus the product of the absolute nonzero numerators for all these exponent pairs has log height O_i(H^3)=O_i(T_i^{3/2}), and every p with the prospective new contact of rank≤T_i divides this product.

Since T_i<Z² and T_i<Y for large X, the stride kills every small or frozen prime-power coordinate of d≤T_i. Its surviving order D_p=ord_p(a_i^L) is either 1 or a single prime q>Z with q∤L. On an actual contact the normalized target satisfies ord_p(u_i)=D_p, since r>N/2>T_i. Rank one would again force an anchor divisor. For prospective p with D_p=q and ord_p(u_i)=q, exclude the unique reduced residue of r mod q, as in §8, but now include only the prospective primes with d≤T_i. Every such p≥q+1>Z and divides the fixed short-relation numerator product just established. Hence there are O_i(T_i^{3/2}/log Z) distinct p across all selected q. Charging at most one reduced class per p, the **whole additional low weight** is

    ≪ T_i^{3/2}/(Z log Z) = O_i(τ^{3/2} x/z).

For any fixed q, the same elementary numerator u_i^q−1 bounds its p count by O_i(q/log q), so the maximum additional weight is still O_i(1/z), and lifting first-depth residues into q² if needed preserves weight. This is a strict improvement over summing the rank-q count across every q≤T_i separately.

The enlarged direction inventories for independent families have O(T_{d,i}²)=O(x^{8/3}) logarithmic mass, still polylogarithmic. Their low weights remain O(1) in sum by Mertens through T_{d,i}³, max O(1/Z), and high conditional sum via Y*=x^20 and raw exp(Rz) tail remain negligible. The precise same gcd argument from §7–8 proves ord_p(u_ij)>T_{d,i} for every chosen direction at a new prime, since ord_p(u_ij)≤T_{d,i} would imply d≤|k_ij|T_{d,i}≤T_i. No independence assumption on the directions themselves is needed beyond their already prescribed nontriviality; the improved base threshold uses only a_i,u_i independence.

Across the fixed menu the bound is now λ≤A_2(sqrtκ+τ^{3/2})x/z and max w≤A_1κ/ζ²+o(1), with constants independent of sufficiently small fixed κ,τ. Choose τ along with κ sufficiently small to keep R=2ceil(1000 A_2(sqrtκ+τ^{3/2})x/z) and U=2e^{100Rz}≤N^{1/1000}. The full all-zero weighted CRT theorem and subsequent conditional/rank-tail counts are unchanged. Thus the stronger unconditional global base and direction rank cutoffs coexist with the prime-divisor corridor Y=κ x²z² and near-linear ordinary cutoff. This is still partial: neither a minimum rank of this order nor the independence argument excludes arbitrary high singleton square owners.

## 10. A global normalized target-rank cutoff by selecting small stride valuations

For every fixed normalized rational target u_i≠±1 one can additionally ensure that **every new prime divisor p outside fixed exceptions has ord_p(u_i)>T_u**, where

    T_u=τ_u x^{2/3} z^{1/3}

and fixed τ_u>0 is sufficiently small. This supplies a genuine global lower bound for normalized target ranks, complementing the stronger base-rank cutoff. Root-of-unity targets are not covered by this particular assertion since their ranks are intrinsically bounded.

The stride is still chosen before the residue sieve. First build the stride from §2 (including prescribed progression and Page support). Then, before computing any of the actual a_i^L ranks or low constraints, choose the exponents of its small primes q≤T_u as follows. For large X,T_u<Z, so all these primes are already present in L0; only their exponents will be increased. The choice depends on the fixed targets and X, not the future offset r.

For each family with u_i≠±1, consider every prime p outside fixed exceptions with

    2≤d=ord_p(u_i)≤T_u.

This inventory is finite because for each d, p divides the nonzero numerator u_i^d−1. Assign such a tuple (i,p,d) to q=P^−(d), a prime ≤T_u. Since the offset r will be prime>N/2>T_u, q∤r. A contact u_i≡a_i^{Lr} modp necessarily implies

    v_q(d)=max(v_q(ord_p(a_i))−v_q(L),0).

As v_q(d)>0, this allows precisely one nonnegative bad stride exponent

    e=v_q(ord_p(a_i))−v_q(d)

if it is nonnegative, and no bad exponent otherwise. Avoiding this assigned bad exponent suffices to rule out that tuple, irrespective of all other stride exponent choices and of r. Each bad e has its corresponding tuple with

    log p ≥ (e+1) log q,

because q^{e+v_q(d)} divides ord_p(a_i) and hence p−1. Distinct e for a fixed q arise from distinct tuples (even if p is repeated across families).

For each q define B_q as the total of log p across all its assigned tuples, counting family multiplicity. The fixed numerator height estimate gives

    B_q ≪ ∑_{d≤T_u, P^−(d)=q} d,

with constant depending only on the fixed nonroot targets: for each i,d the primes of exact rank d form a subset of the prime factors of the numerator u_i^d−1, whose log absolute value is O_i(d). If h consecutive integers starting from any current nonnegative stride exponent e_0 are forbidden, choosing distinct tuples for them yields

    B_q ≥ log q ∑_{j=0}^{h−1}(e_0+j+1)
        ≥ h(h+1) log q/2.

It follows that there is an allowed exponent e≥e_0 with increment O(sqrt(B_q/log q)+1), and we may pick it independently for each q. Increase the stride to these chosen valuations. No new stride prime is introduced. Every originally frozen coordinate remains frozen, and every tuple with low normalized target rank d≥2 has now been excluded before the residue sieve.

The total extra log-stride cost is

    O(∑_{q≤T_u, q prime} [sqrt(B_q log q)+log q])
      = O(T_u^{3/2}/sqrt(log T_u)).

Indeed for q>sqrt(T_u), the only d≤T_u with least prime factor q is q itself, so B_q=O(q), and the sum of sqrt(q log q) is O(T_u^{3/2}/sqrt(log T_u)) by the prime count. For q≤sqrt(T_u), bound B_q by all multiples of q through T_u, giving O(T_u²/q). Their contribution is at most

    O(T_u ∑_{q≤sqrt(T_u)} sqrt(log q/q))
      = O(T_u^{5/4}/sqrt(log T_u)),

using the elementary prime partial-summation bound ∑_{q≤V} sqrt(log q/q)≪sqrt(V/log V). The remaining ∑ log q is O(T_u). Substituting T_u=τ_u x^{2/3} z^{1/3} makes the dominant extra cost O(τ_u^{3/2} x), so choose τ_u sufficiently small depending on the fixed targets and ε. The ζ choice for L0, the Page closure o(x) cost, and τ_u are chosen with fixed margin so L≤X^ε still holds. All modified primes are ≤T_u<Z, so no P−1 closure or new large stride prime is required. Increasing existing small exponents only strengthens the fully frozen prime-power parts used in the tame rank selection.

If d=1 then p divides the fixed numerator u_i−1, hence is an anchor divisor (the rational u_i=1 would contradict the nonzero anchor); it is not a new prime. Thus the preceding valuation choices imply the claimed normalized-target rank cutoff **for all new prime divisors, even unbounded p**, without the small-coordinate caveat in §8. The caveat there describes the unmodified stride; this new independent pre-freezing step removes it up to T_u.

The low sieve in §§3–7 and optional base/direction extensions §§8–9 are run with this final modified L from the outset. All their weight estimates were uniform in L subject to the small-coordinate and Page freezes, so remain valid. This additional global rank threshold coexists with every previous prime-divisor, ordinary square, and global reduction conclusion, but does not exclude unbounded singleton square owners.

## 11. Optional normalized-rank roughness profile

Fix any δ>0 and sufficiently small fixed σ>0. In the pre-freezing step of §10, additionally assign to each prime q the target ranks d with P^−(d)=q and

    d≤T(q)=σ x/q^{1/2+δ}.

Only q satisfying q≤T(q) occur, hence q≤(σ x)^{1/(3/2+δ)}=o(Z). The same numerator inventory bound for this additional collection of tuples is B'_q≪T(q)²/q by summing over all positive multiples of q through T(q). Combine both old and new bad exponents in each q, then select one allowed exponent at least the current stride valuation by the consecutive-bad-exponent argument of §10. Subadditivity sqrt(B_q+B'_q)≤sqrt B_q+sqrt B'_q shows that the extra log-stride cost is at most

    O(∑_{q prime} T(q) sqrt(log q/q)
        +∑_{q≤(σ x)^{1/(3/2+δ)}} log q)
      = O_δ(σ x) + o(x),

since ∑_{q prime}sqrt(log q)/q^{1+δ}<∞, even summing over all integers. Choose σ small with another fixed margin, after τ_u and ζ are selected. No new stride primes arise. All changes occur before evaluating actual tame ranks, so every previous sieve bound remains uniform.

Consequently every new prime divisor with a fixed nonroot normalized target u_i now has target rank d=ord_p(u_i) satisfying jointly

    d>T_u   and   d>σ log X/(P^−(d))^{1/2+δ}.

Equivalently, for example, if 2/3<θ<1 and such a rank d≤(log X)^θ, then its least prime factor must exceed σ^{1/(1/2+δ)} (log X)^{(1−θ)/(1/2+δ)}. This gives a global roughness profile at ranks between the universal T_u cutoff and linear-log scale, while all prior base/direction ranks, prime-divisor corridor and square-avoidance statements remain intact. It is not an exclusion of arbitrary large normalized target ranks or square owners.
