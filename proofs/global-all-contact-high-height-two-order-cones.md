# Global all-contact high-height rank and target-order cones

1 January 2027. Standalone weighted collision argument and inverse-anchor target-order refinement. All first-power contacts, including arbitrary first-hit periods d>X, ordinary and native/Wieferich statuses. No squarefree-infinitude closure.

## 1. Unconditional unanchored dense integer theorem

Fix multiplicatively independent integers a≥2 and T with |T|>1, gcd(a,T)=1. For every actual p|a^n−T, define d=ord_p(a), f=ord_p(T), so T∈<a> and f|d. This includes 2^n+3 by a=2,T=−3. Let n∈[X,2X]. Fix ε>0 and any cutoff Z0(X)→∞ arbitrarily slowly.

On density-one integer rows n in this dyad, simultaneously every actual contact p with z=log p≥Z0(X) satisfies
 d ≫ min{z²,(X z)^(2/3)}/(log(2z))^(2+ε),
 f ≫ min{z^(3/2),sqrt(X z)}/(log(2z))^(3/2+ε).            (1)
Constants depend only on a,T,ε. This is direct actual first-power, and hence holds for every actual squareowner without any native status requirement. In the high-height regime z>X^.5 it treats even one-hit periods above X. No bound is claimed when native orders exceed these thresholds.

Proof: for every rank band D<d≤2D, group <a,T>=<a> has size ≤2D, so a square monomial grid side ceil(sqrt(2D)) collides modulo each candidate p. The product of all nonzero differences a^i T^j−1 (after clearing negatives) over the collision vectors has log absolute size O(D^(3/2)) by multiplicative independence. Thus the supporting prime log mass for this d band is O(D^(3/2)). Independently in a target-order band F<f≤2F, the log mass is O(F²), since p|T^f−1 and summing its log heights over f costs O(F²).

Fix a logarithmic height cutoff log p≥Z. For d≤H the number actual candidate primes is O(H^(3/2)/Z), and their sum of 1/d is O(H^(1/2)/Z), by geometric dyadic bands. Every such p has a single tame n phase modulo d, so incidence ≤1+X/d. Relative to X total rows the bad fraction is O(H^(3/2)/(X Z)+H^(1/2)/Z). Take H=min{Z²,(X Z)^(2/3)}/w, bad O(w^(-1/2)+w^(-3/2)).

For f≤F0, the additive total number of candidate p is O(F0²/Z) by the target inventory alone. To bound weighted phase terms, in each d,f dyadic box D,F, the log mass is at most min(D^(3/2),F²), so sum 1/d over p≥expZ is at most O(min(D^(1/2),F²/D)/Z). The crossover D=F^(4/3), and summing over dyadic D both ways is bounded by O(F^(2/3)/Z). Summing F dyads up to F0 gives O(F0^(2/3)/Z). Thus relative bad fraction for actual contacts with low target rank is O(F0²/(X Z)+F0^(2/3)/Z). Choose F0=min{Z^(3/2),sqrt(XZ)}/w, bad O(w^(-2/3)+w^(-2)). No upper restriction on d, and all sums of weights converge at the infinite upper end.

For uniformity over all actual heights, use dyadic bins Z≤z≤2Z starting at Z≈Z0, up to O(X) (since p divides |a^n−T|), taking w=(log(2Z))^(2+ε) in the rank result and w=(log(2Z))^(3/2+ε) in the target-order result. Each relative loss is summable over dyadic Z with tail tending to zero: log Z~j, exponents 1+ε/2 and 1+2ε/3 respectively. Replacing Z by actual z within factor2 costs fixed constants. This proves (1). On unrestricted prime n rows one can get the same polynomial exponents for any fixed Z=X^δ by taking w=(log X)^A with A>2 and dividing the integer exception estimate by ≍X/logX; finer BT available below.

## 2. Direct inverse-anchor target-order refinement

Return to fixed +C dyadic prime anchor r≡−1 mod L with X<r≤2X, prior Page construction as exact6440b, φ(L)/L≪1/log U, L≤X^κ0, U=κ log X, A=−2,T=−2C. Define true D=ord_p(A), reduced D'=D/gcd(D,L), f=ord_p(T), T∈<A^L>, f|D', and actual phase modulus L D'. For every log p≥Z=X^δ with δ>κ0, f≳Z≫L. In reduced-rank dyads h<D'≤2h, anisotropic rectangle as exact3455b gives log mass O(sqrt L h^(3/2)). In target rank band F<f≤2F the independent log mass is O(F²). Therefore in each dyadic box h,F with logp≥Z, weighted 1/D' sum is O(min(sqrt(L h), F²/h)/Z). Crossover h=F^(4/3)/L^(1/3), so geometric h sum ≪L^(1/3) F^(2/3)/Z and then F≤F0 sum the same at F0. The additive count over all p with f≤F0 remains O(F0²/Z), independent of h.

Every tame phase fixes r in one class modulo L D', with integer count ≤1+X/(L D'). Divide by actual anchor prime count. Total relative bad fraction for f≤F0 is
 O([F0² L/(X Z) + L^(1/3) F0^(2/3)/Z] logX/log U).
This is direct, does not use prior reduced-rank exclusion as in exact3182b, and has no limit on D'. Taking F0=min{Z^(3/2),sqrt(X Z)}/[sqrt L (log X)^2] makes both terms o(1), improving earlier target-order log losses. For fixed δ>1/2, F0=sqrt(X Z log U/log X)/[sqrt L (loglog X)^ε] works too, since additive ratio O((loglog X)^(-2ε)) and weighted main X^((1−2δ)/3) times polylog negligible.

For fixed δ<1/2, take F0=Z^(3/2)/[sqrt L (loglog X)^(3/2+ε)]. Choose η∈(0,1−2δ) fixed, split reduced rank at h_b=X^(1−η)/L. For lower bands L D'≤O(X^(1−η)), use BT on tame combined phases (nonreduced classes contain no prime r>X), relative weight O(1/φ(D'))≪loglog X/D'. The above sum then gives relative O(L^(1/3)F0^(2/3) loglog X/Z)=O((loglog X)^(-2ε/3))=o(1). For higher bands use integer count: additive O(F0²/Z) gives relative O(X^(2δ−1) polylog)=o(1), and weighted main sum over h≥h_b bounded by O(F0²/(Z h_b)) (sum geometric, no need crossover). Relative main ≤constant F0²/(Z h_b)·logX/logU =X^(2δ−1+η) polylog=o(1). This improves target-order threshold logs for the genuine low-height exponent range and still leaves arbitrary high-order profiles.

All proofs count actual first-power exponents, not hypothetical denominator phases. The upper tail of d or f remains unrestricted, and no fixed-shift squarefree-infinitude claim follows.


## Dense actual all-contact gcd/target-height dichotomy

1 January 2027. Companion to the preceding result and the [dense recurrent native cone](dense-native-recurrent-private-gcd-root-cap.md). Extends the latter joint gcd-height profile to a unified first-power statement with explicit first-hit escape.

Fix coprime integer bases a≥2, |T|>1; no multiplicative independence is needed here. For any actual p|a^n−T, n∈[X,2X], write d=ord_p(a), f=ord_p(T), g=d/f=gcd(d,n), z=log p. Let Z0(X)→∞ and ε>0. On density-one integer rows, every actual prime with z≥Z0 obeys at least one of
 f > sqrt(X z)/(log(2z))^(1/2+ε),
 or g z < f (log(2f))^(1+ε).                           (1)
Moreover EVERY actual contact with d>X and z≥Z0 satisfies the first alternative alone (not just native recurrent or square contacts). This is unconditional and applies to all actual squareowners, ordinary or common-W.

Proof. For each actual p, tame phase n mod d gives incidence ≤1+X/d. For p violating both alternatives, the main count X/d satisfies
 X/(g f) ≤ X logp/[f² (log(2f))^(1+ε)].
For each f, primitive target primes p|T^f−1 have total log mass O_T(f), so summing main count over all f≥constant Z0 (because f≥z/log|T|+O(1)) gives relative O(∑_{f≥cZ0}1/[f(log(2f))^(1+ε)])=o(1), with no d restriction. It suffices to count additive terms for those violating the first alternative. In logarithmic height bins Z≤z≤2Z, f≤F=O(sqrt(XZ)/(log(2Z))^(1/2+ε)); the target inventory ∑_{f≤F} log |T^f−1|=O(F²) yields O(F²/Z)=O(X/(log(2Z))^(1+2ε)) such primes. Sum dyadic Z≥Z0 to obtain o(X) additive count. This proves (1). For d>X phase capacity is ≤2, so the same additive estimate excludes every such low-target contact, proving last assertion directly.

This is a unified actual first-power version: for low target order, no large-g height cone violation, and no first-hit periods above X regardless of g. The large target-order alternative, as well as unrestricted generic native high-order owners, remains. No fixed-shift squarefree-infinitude theorem follows.
