# Phase-overlap weighted order occupancy on actual small cofactors

2 January 2027. A genuine improvement of the actual order-LCM entropy restriction using the same overlap that the earlier necessary-profile theorem forces. It concerns a fixed multiplicatively independent signed pair A,T, not arbitrary singleton exclusion.

## 1. A phase-weighted exact-order group bound

For compatible squarefree d (there is n with A^n=T mod d), write e_q=ord_q A, D(d)=lcm_{q|d} e_q and O(d)=prod e_q/D(d). Fix 1/2<σ<1, t=2σ−1 and λ=(1−σ)/2>0. For e fixed, prefix phase c mod its current LCM D0, and g=gcd(e,D0), the number of eligible q∼P with e_q=e and matching c mod g is O(min(e/√g,P/e)). Indeed there is a nonzero integer pair (u,v) of height O(√g) with u+cv≡0 mod g, so each such q divides the nonzero rational numerator of A^{(e/g)u} T^{(e/g)v}−1, whose logarithmic height is O(e/√g); the AP bound is q≡1 mod e. This is the fixed-order phase marker from the earlier compatible moments proof.

Splitting the dyadic reciprocal-power sum at P=e²/√g gives

    W_{e,g}(c):=Σ q^{-σ} ≪ e^{1−2σ} g^{−(1−σ)/2}=e^{-t}g^{-λ}.       (1)

The geometric sums converge uniformly. For e=1 all bounds are constants (finite prime inventory), and the phase condition is vacuous.

For inserting a NONEMPTY group of distinct primes of one exact order e into a compatible prefix, the overlap O multiplies by g e^{k−1} for a group of k primes. Choose the first prime q in the group: its phase mod e is then fixed for all subsequent primes in that group. The sum of weights (product q^{-σ}) times (g e^{k−1})^λ over eligible groups is at most

    g^λ W_{e,g}(c) exp(e^λ sup_{c'} W_{e,e}(c')) ≪ e^{-t}.            (2)

The first-prime choice overcounts, which is harmless; after it, the order-e phase is fixed and the remaining distinct primes can be counted by the unrestricted Euler product. Both (1) and the bound e^λ W_{e,e}≪e^{-t} are essential.

Fix a positive integer D and an upper occupied-order count k. Insert distinct exact-order groups e|D in all possible orders. The weight d^{-σ}O(d)^λ is independent of this group ordering because successive gcd multipliers telescope. Every compatible d with h occupied orders is counted h! times, exactly once for each group ordering if groups are unordered (first-prime choice above was only a bound). Thus

    Σ_{d compatible squarefree, D(d)|D, K(d)≤k} d^{-σ} O(d)^λ
       ≤ Σ_{h=0}^k (C σ_{−t}(D))^h/h!,                            (3)

where K(d) is number of occupied exact orders. Restricting all q>Y and e>E replaces σ_{−t}(D) by Σ_{e|D,e>E}e^{-t}, since deletion cannot increase any insertion sum. This is a phase-coherent analogue of the earlier unweighted occupancy. It keeps the full polynomial reward for actual overlap. In particular a fixed-D high-overlap catalogue with d∼P, O(d)≥X^κ, and all q>(log X)^{3−ζ}, e_q>(log X)^{2−ζ}, D(d)=D, σ_{−t0}(D)≤(log X)^B has

    #d ≪ P^σ X^{-λκ+o(1)}                                          (4)

provided 0<t0<t and B−(2−ζ)(t−t0)<1. Here k≤ω(d)≤log(2P)/((3−ζ)loglog X); indeed even dropping this cap, the sum in (3) is ≤exp(C(log X)^b)=X^{o(1)} with b=B−(2−ζ)(t−t0)<1. The statement is uniform P between any fixed positive powers of X. We shall only need this strict b<1 form. Same argument with B<1 and t0=t requires no order-height prune, but the following application uses order-height prune.

## 2. Actual high-overlap half-height subproduct

Use the small-cofactor setup from the preceding actual order-redundancy and entropy theorems. Fix finite rational residue menu aV≡β mod n with fixed nonzero integer a,β after clearing denominators, aV≠β, actual V|A^n−T, V≤n^{1+δ}, and V squarefree or with precisely one repeated prime q^h. Let S be its simple-prime product. Work on relative-density-one prime rows n∼X and 0<δ<4/27. Write L=log X.

The earlier polynomial-redundancy theorem gives log O(S)≥((2−5δ)/3−ε)L. The preceding exact repeated-power screen in finite j exponent bins, j=(aV−β)/n, gives log S≥(1−δ/5−ε)L. In particular this uses bins rather than applying the worst repeated-power exponent to the smallest possible V. ELP gcd screen strips G=gcd(rad V,φ(rad V))≤X^{δ+ε}; let R=S/gcd(S,G). Then gcd(R,D(R))=1 and log removed mass≤(δ+ε)L.

For any fixed λ_r<6/11 sufficiently close to 6/11, the actual rough compatible prefix theorem (Part II, §3 of phase-compatible-rough-order-moments-actual-cofactor) permits fixed ν<1 sufficiently close to 1, such that the product of q>exp(L^ν) in R is ≤X^{δ/λ_r+ε} outside negligible prime rows. This is exactly the intermediate stripped assertion in the proof: if the stripped rough product crosses X^α with αλ_r>δ, apply its adaptive prefix contradiction. It does not cost the ELP strip a second time. The result applies to the simple part R as a subset of the stripped radical; exponent thresholds in its proof concern V and all its actual compatible divisors. Removing these rough primes costs ≤(11δ/6+ε)L after choosing λ_r with a strict margin. Remove also actual q≤L^{3−ζ} or e_q≤L^{2−ζ} from R; the earlier phase/BT rank-two prune bounds their total log mass as o(L) on density-one prime rows. All these fixed choices can be made simultaneously.

Let U be the retained product. Since removing a group reduces log O by at most log of the removed prime product (e_q≤q), we obtain

    log U ≥ (1−91δ/30−ε')L > L/2,
    log O(U) ≥ (κ0−ε')L,                 κ0=(4−27δ)/6>0.           (5)

Both inequalities hold with fixed strict margins by taking ε' small. Every q|U has log q≤L^ν, gcd(U,D(U))=1, and the two polylog lower bounds. The exact loss identity O(Uq)=O(U)gcd(D(U),e_q)≤O(U)q justifies the overlap statement regardless of shared order factors. Also log U≤(1+δ+o(1))L.

Choose independent Bernoulli inclusion of each prime q|U with probability θ=(L/2)/log U. Then θ≤1−constant and θ≥1/(2(1+δ+o(1))). Let d be selected product. Its mean log d=L/2 and variance ≤Σ(log q)^2 ≤L^ν log U=o(L²). For overlap, for each order prime ℓ and level a≥1 let m_{ℓ,a}=#{q|U:ℓ^a|e_q}; contribution to log O(U) is (m−1)_+ logℓ. Under Bernoulli selection the contribution becomes (B−1)_+ logℓ where B∼Binomial(m,θ). Ordering the m eligible primes, every selected prime except the first selected gives one unit; for each index i≥2 its expected contribution θ(1−(1−θ)^{i−1})≥θ². Hence E log O(d)≥θ² log O(U).

For every fixed

    0<κ<κ0/[4(1+δ)^2]                                               (6)

and every fixed η>0, there exists such d with

    X^{1/2−η}≤d≤X^{1/2+η},    O(d)≥X^κ.                            (7)

Indeed by (5) and (6) the mean overlap exceeds (κ+c)L for some c>0. Off the log-product event the probability is o(1), and always log O(d)≤log U=O(L), so its contribution to the mean is o(L). If every product in the event had log O(d)<κL then the mean would be ≤κL+o(L), contradiction. This supplies an actual high-overlap subproduct centered exactly at the balanced exponent 1/2, without any greedy prefix-order correlation assumptions.

## 3. Stronger quantitative entropy obstruction

For any κ as in (6), fix t0 and B satisfying

    0<t0< 1−4δ/(1+κ),
    0≤B<3−8δ/(1+κ)−2t0.                                          (8)

Then on relative-density-one prime rows every actual V in the stated setup necessarily has σ_{−t0}(D(S))>(log n)^B. This enlarges both admissible range of t0 and the explicit lower powers near its endpoint; compare earlier 1−4δ and 3−8δ−2t0.

Suppose otherwise. Choose fixed t0<t<1−4δ/(1+κ) sufficiently near the upper endpoint so B−2(t−t0)<1, then ζ sufficiently small that b=B−(2−ζ)(t−t0)<1. The subproduct from (7) inherits D(d)|D(S), so its divisor-sigma is at most O(L^B), and (4) applies. Summing over D≤2P with reciprocal respective inverse-square-root weights gives

    Σ 1/D(d) ≪ P^σ X^{-λκ+o(1)},
    Σ 1/√D(d) ≪ P^{σ+1/2} X^{-λκ+o(1)}.                          (9)

Use dyadic P in the range (7); logarithms absorbed. Phase guarantees n≡c_d mod D(d) and gcd(d,D(d))=1 from the strip. With |j|≤J≪X^δ and gcd(j,d)|β, the prior ordinary CRT bound at D(d)<4X/P yields O(XJ P^{σ−1}X^{-λκ+o(1)}) possible rows, absorbing the additive term at this cutoff. For D(d)≥4X/P use the established asymmetric modular hyperbola; summing per-d X^{o(1)}(1+J√(X/(dD(d)))) using (9) and trivial candidate count O(P) gives O(X^{o(1)}[P+J√X P^σ X^{-λκ}]). As η→0 both nontrivial normalized exponents are δ−(1−σ)/2−λκ = δ−(1−σ)(1+κ)/2. This is strictly negative by the choice of t (since 1−σ=(1−t)/2). Choose η fixed and sufficiently small to retain both strict margins, and to keep P<X. Summing product dyads and finite j strata gives o(X/log X), contradiction on remaining rows. All earlier exceptions are also o(X/log X); the argument is made uniformly over a finite residue menu.

Thus the high polynomial overlap forced by the actual owner theorem is itself quantitatively costly to sustain under a modest joint-order entropy. It cannot be counted as an unconstrained bonus of arbitrary order tuples. This is still a necessary profile, not a proof eliminating the remaining large-entropy singleton branch. No fixed-shift squarefree infinitude or H claimed.

Inputs: earlier public proofs actual-cofactor-polynomial-order-redundancy-negligible-prune, actual-small-cofactor-order-divisor-entropy-necessity, actual-cofactor-distinct-order-occupancy-and-weighted-entropy, phase-compatible-rough-order-moments-actual-cofactor, bilinear-hyperbola-actual-divisor-polynomial-smoothness and actual-repeated-anchor-compatible-rough-simple-cofactor, plus standard ELP mean and BT. No priority claim.

## 4. Improved distinct-order necessity with no order-entropy hypothesis

The same weighted catalogue also improves the earlier unconditional lower bound on DISTINCT exact order values in S, for δ<4/27. Fix κ as in (6) and any ε>0. Then on relative-density-one prime rows

    K(S) > (log n)^(1−4δ/(1+κ)−ε).                                 (10)

To see this when the exponent is positive, choose t in (1−4δ/(1+κ)−ε, 1−4δ/(1+κ)) and fixed ξ>0 with t−ξ still above the claimed exponent. Uniformly D≤X^{1+δ+o(1)}, the elementary bound log σ_{−t}(D)≪_t (log X)^{1−t} follows from the Euler product, moving its distinct prime factors to the smallest possible primes (even placing them on the smallest integers gives the stated bound since ω(D)≤O(log X)). For any fixed D, if K(S)≤L^{t−ξ}, the bound (3) for every selected d is at most exp(O(L^{1−ξ}+log L)), by bounding each term with (1+C σ_{−t}(D))^k. Hence the high-overlap fixed-D catalogue (4) and actual balanced argument §3 hold without any sigma hypothesis or lower-height prune. The exponent in (10) may be approached with strict margins; if nonpositive the claim is trivial for large S. This is an improvement of the earlier 1−4δ power on distinct-order occupancy, not merely ω(S).

More generally, for each fixed 0<t<1−4δ/(1+κ) there exists C_0>0 sufficiently small such that every such actual S on density-one prime rows satisfies

    K(S) log(2+σ_{−t}(D(S))) > C_0 log n.

Otherwise (3) costs X^{O(C_0)}, uniformly for the selected d, and strict balanced margin in §3 absorbs this cost. The factor K(S) itself is at most O(log n), so the logarithm of the number of summands is negligible. Neither this nor (10) assumes an a priori upper entropy or upper overlap cap.
