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
