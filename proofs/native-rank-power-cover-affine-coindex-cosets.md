# Affine coindex cosets substantially enlarge the rank-power covering screen

2 January 2027. AI-assisted proof note. Unconditional companion to the rank-power Sierpiński cover theorem (previous audited pin). Uses exactly its primitive-order cover and CRT prime ranks, modifying only the residue family of the arbitrary coindex multiplier. All size bounds on the rank-power exponent J, modulus and number of genuine prime ranks remain of the same order. No fixed-shift squarefree conclusion.

Recall the construction for J≥3, S=floor(log_2 J), disjoint groups ℚ_s of odd auxiliary primes q for 0≤s≤S, each group product greater than J, q≤C(log J)^2. Strengthen the group-product condition to
    P_s=∏_{q∈ℚ_s}q>J².                                    (1)
The same Chebyshev greedy allocation works by doubling the required log budget per group, so q≤C'(log J)^2 and all earlier modulus estimates are unchanged after changing the absolute constant. Write P=∏_s P_s.

For every (s,q) and i=0,…,q−1 use the actual primitive prime ℓ_{s,q,i} with exact base-two order q·2^(s+i+3). Put T=s+q+2, T_max=max T. The covering rank residue at ℓ_{s,q,i} is
    r ≡ ξ_{s,q,i} 2^(−i·2^T) mod ℓ_{s,q,i}
where ξ has exact order 2^(s+1). Prescribe also r≡1 modulo one prime f_l of each Fermat number 2^(2^l)+1 for 0≤l<T_max. These are all distinct primes, and their product is the modulus M. A large prime rank r in this reduced class exceeds every covering prime.

Define a multiplier residue group G⊂(Z/M)^× as follows. Prescribe m≡1 mod f_l at every initial Fermat prime. Independently for each (s,q), choose two residues u_{s,q},v_{s,q} modulo q and require all q coordinates to satisfy
    m ≡ 2^[(u_{s,q} i+v_{s,q})2^T] mod ℓ_{s,q,i},
        0≤i<q.                                           (2)
Since 2^(2^T) has exact order q at each ℓ of that pair, the two parameters are uniquely determined by the coordinates i=0,1. The CRT defines a subgroup G of exactly P² residues (q² choices for each pair). Call u the slope and v the intercept.

**Theorem.** For each m in G and each 1≤j≤J with s=v_2(j), all numbers 1+r^j 2^a m, a≥0, are composite whenever at least one q∈ℚ_s satisfies
    j ≠ u_{s,q} mod q.                                    (3)
For each m this excludes all rank powers j≤J except at most one per valuation s. More strongly, at least the fraction 1−(S+1)/J of the slope tuples (independently of intercepts) satisfy (3) for every 1≤j≤J, so for these multiplier classes every one of the stated rank-power exponents is excluded at all heights. The number of distinct cosets of H=<2> modulo M that this gives is at least
    (1−(S+1)/J)P,                                         (4)
rather than a single coset in the original screen. Here actual positive integer representatives m may be arbitrarily large and need not have small prime support. For each of these cosets, multiplying m by any integer with residue in H preserves every exclusion.

## 1. Exact covering calculation

Fix j, s=v_2(j), q∈ℚ_s with (3), and let T=s+q+2 for this pair. If a is positive with v_2(a)<T_max, the initial f_l for l=v_2(a) gives 2^a≡−1, r^j≡1 and m≡1, so the number is composite.

For every remaining a≥0 we have a=2^T N for an integer N (this includes a=0). At ℓ_{s,q,i}, since ξ has order 2^(s+1), ξ^j=−1. Substituting (2) and the rank residue gives
    r^j 2^a m ≡ −2^[(N+u_{s,q}i+v_{s,q}−ij)2^T]
                       mod ℓ_{s,q,i}.
Because (3) holds, choose the residue i∈{0,...,q−1} solving
    (j−u_{s,q})i ≡ N+v_{s,q} mod q.
The exponent is then a multiple of q·2^T, itself a multiple of the full order q·2^(s+i+3). Hence the value is −1 and that actual covering prime divides the positive integer candidate. As r is larger than every covering prime, so is the candidate, and primality is excluded. This proof is exact in m,r,j,a and independent of height.

For a fixed slope tuple and s, failure of (3) for all q in its group can occur only when j belongs to one residue class modulo P_s, by CRT. Since P_s>J, at most one integer 1≤j≤J can do so. For a uniformly chosen slope tuple in this group, the fraction giving such an obstruction is at most J/P_s<1/J by (1); a union bound over s proves at least 1−(S+1)/J of the combined slope tuples are good. No probabilistic hypothesis about primes is used; this is only uniform counting of finite CRT residue choices. For the good set one can discard precisely the slope vectors corresponding to an actual integer j in the range with its prescribed valuation, if desired.

## 2. Exact coset count

We have |H|=ord_M(2)=2^T_max·P: the initial Fermat primes furnish exactly the 2^T_max exponent in the lcm, and each group auxiliary order contributes its odd prime q and no larger 2-primary component. Here T_max exponent follows because the largest initial l is T_max−1 and its order is 2^T_max; even if multiple T's coincide this is unchanged.

The subgroup H∩G consists exactly of the constant-in-i choices u_{s,q}=0, and has size P. To see this, if m≡2^b mod M belongs to G, then m≡1 at all the f_l implies b≡0 mod 2^T_max. For each pair (s,q), b and T's local exponents are thus multiples of the necessary 2-part of the order. For congruence (2) their remaining condition is
    b ≡ (u_{s,q} i+v_{s,q})2^T mod q.
As the left side is independent of i and 2^T invertible mod q, comparison at i=0 and i=1 forces u_{s,q}=0. Conversely for every set of intercepts, solve b≡0 modulo 2^T_max and b≡v_{s,q}2^T modulo each q. All auxiliary q's across groups are distinct, so CRT supplies an integer b. These congruences guarantee the desired power residue at every ℓ and f_l, proving the converse.

Consequently distinct full slope tuples give distinct cosets of H among elements of G, and every intercept choice for a fixed slope lies in that same coset. Goodness depends only on slopes. Taking the union of the H-cosets of the good elements therefore gives at least (4), or at least |H|(1−(S+1)/J)P reduced multiplier residue classes modulo M. Multiplication by 2^b changes a by an integer exponent shift modulo the complete order, so choosing a nonnegative equivalent exponent a' proves the cover throughout the coset. Multipliers outside these explicit classes are not excluded by this argument.

## 3. Actual native consequence and bounds

On the constructed prime ranks, every genuine p with p−1=2^a r^j m for 1≤j≤J and m in a good coset is impossible. This applies simultaneously to all colors and any actual repeat depth. Choice (1) costs at most twice the logarithmic auxiliary-prime budget of the previous cover; the primitive-order indices and logarithm of M obey the same asymptotic upper bound exp(C(log J)^2). Thus the prior Siegel–Walfisz and Linnik ranges remain valid with changed absolute constants. For each m in an individual affine class the finite screen also excludes every j of the corresponding v_2 that is not in the single exceptional CRT class modulo P_s, even beyond J. The original subgroup pure dyadic and rank-power exclusions remain as the zero-slope special case.

This is a finite congruence covering construction, not a claim of exclusion for all coindices. In particular as the CRT modulus grows, the displayed multiplier residue classes may be a small subset of all units modulo M; we assert the explicit count and coverage, not a positive limiting proportion among arbitrary high-index owners. No proof of genuine singleton rarity or fixed-shift squarefree infinitude follows.

## 4. Corollary: all positive rank-power exponents

2 January 2027. Short consequence of the affine coindex cover note (same notation). For a fixed actual multiplier m in one affine residue class (or its full <2> coset), among all positive integer exponents j, the only possible uncovered exponents are:
* v_2(j)>S=floor(log_2 J), or
* v_2(j)=s≤S and j≡u_{s,q} mod q simultaneously for every q in the chosen auxiliary group.

The second condition is a single class modulo the odd product P_s>J². Since P_s is odd, conjunction with v_2(j)=s has natural density 2^{−s−1}/P_s by CRT. The first condition has density 2^{−S−1}<1/J. Summing gives maximal uncovered natural density less than 1/J+1/J². For every bound R≥1, the count of such candidates j≤R is O(R/J+S+1): count each CRT class modulo 2^(s+1)P_s with error at most one, and the v_2>S stratum with error at most one. Therefore for each fixed multiplier m in the affine family, the constructed prime rank progression excludes at all heights at least 1−1/J−1/J² of the rank-power exponent choices j, in the sense that the lower natural density of exponents j for which every a≥0 gives composite 1+2^a r^j m is at least that value.

For actual native p²|2^(2^v r)+1 with p−1=2^a r^j m and m in this fixed residue class, the same exclusions hold; no assertion is made about arbitrary m varying with j. No fixed-shift squarefree-infinitude conclusion.
