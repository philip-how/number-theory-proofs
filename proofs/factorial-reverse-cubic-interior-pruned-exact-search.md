# Interior-pruned exact search for exterior-free reverse cubic generators

AI-assisted refinement, 30 December 2026, to the audited effective global spectrum and finite minimization in [the reverse cubic global index-spectrum note](factorial-reverse-cubic-global-index-spectrum-finite-minimum.md). This is a sharper construction by exploiting the exact good interior local order. It does not eliminate arbitrary exterior repeated primes.

Retain the notation F=n!=R U³, L=3cRU, M=2c²R, s=L/M, θ, K, J. Let P be the product of all actual exterior index primes with exponents j_p=floor(v_p(F+c)/2), and assume P>1. Write

 J=J_bad R2 P,    R2=∏_(ℓ≤n, ℓ∤6c, vℓ(R)=2) ℓ.

The integer J_bad is supported on fixed primes dividing 6c and bounded in terms of c. This equality follows from the exact local index formula in the preceding notes. Let k=ω(P).

## 1. Improved global upper construction

There is a simultaneously exterior-free integral generator ψ with

  |A| ≤ J(2k+1),    B=J_bad,

in the coordinates ψ=(W+Aθ+Bθ²)/J. Consequently, without any exterior height restriction,

 I(ψ) ≪_c J(1+k)^3 + L(1+k)/J + M/J².                (1)

This sharpens the previous construction in [the earlier principal-norm gap, §10](factorial-cubic-global-principal-norm-gap.md): its main L term was J_int L(1+k)/P, where J_int=J_bad R2; the new main term is smaller by R2² up to bounded fixed-c factors.

Proof. Put J0=J_bad R2. Choose a centered integer a0 modulo P satisfying a0≡r_p/R2 mod p^j for every p|P, r_p=−c/U. Take A=J0(a0+Pu) with integer 0≤u≤2k, and B=J_bad. Then A/B=R2(a0+Pu)≡r_p mod p^j, and the variation with u in the next p-adic digit is a p-unit because R2 P/p^j is a p-unit. Choose W divisible by J0 and satisfying W≡−2r_p² B mod p^j at all exterior primes. This is possible by CRT.

At a good interior prime ℓ dividing R2, θ has normalized integral valuation 2 and ℓ has valuation 3. With W,A divisible by ℓ, the terms W,Aθ,Bθ² in the numerator have valuations respectively ≥3, ≥5 and ≥4, so the numerator is divisible by ℓ in the local extension, even though B need not be a multiple of ℓ. At bad primes all three coefficients are divisible by J_bad, ensuring integrality there. At exterior p the polynomial numerator is congruent modulo p^j to B(θ−r_p)(θ+2r_p), which vanishes at each local root modulo p^j; hence the proposed ψ is integral.

As in the prior local argument, a choice of next digit of A/B outside at most two residues of u mod p makes both simple/double conjugate differences after division by J units. The double-double difference then has valuation (h−2j)/2 for h=v_p(F+c), since A−Bθ_simple≡3r_p B modp is a unit. This proves p-freeness. The 2k+1 candidate integers 0,…,2k are distinct modulo each p>n because (n+1)^(2k)≤P²≤F+c and Stirling gives 2k+1<n eventually. At most 2k candidates are excluded overall, so one is free at all exterior primes. It obeys |A|≤J(2k+1), B=J_bad bounded. Substitution in I=|A³+LAB²+MB³|/J² proves (1).

Under log J=o(log F) this gives G=J²I≪_c L J(1+k), since J²(1+k)²=o(L). Combining with the effective spectrum, every simultaneous exterior-free minimizer satisfies

                  |A| B² ≪_c J(1+k).                  (2)

The same bound holds for a minimizer avoiding any nonempty subset of exterior owners, since the full-bank generator is among its candidates. The exact lexicographic finite procedure remains valid using this smaller coefficient-product list, with a sufficiently large explicit fixed-c constant from (1).

## 2. Exact local test and B-range for the full bank

At the good interior primes, integrality is equivalent to ℓ|A,W, as already proved by the valuation argument. Thus R2|A,W is the full good-interior restriction. The remaining bad places impose a bounded finite test on residues of A,B,W modulo J_bad (integrality depends only on these residues for each bad local place).

At each exterior p^j|P, simultaneous p-freeness is equivalent to the following conditions on a feasible integral numerator:

 p∤B,  A/B≡r_p mod p^j,  W≡−2r_p²B mod p^j,
 v_p(A/B−θ_i)=j at each of the two double roots θ_i.

Necessity of unit B and the congruence for A is in the effective spectrum proof. Evaluating the numerator at a double root gives W congruence; the simple/double differences must both be p-units for p-freeness because the double-double valuation is already (h−2j)/2 when A,B are p-units. Sufficiency is the local difference/discriminant proof in Section 1. The last condition excludes at most two next digits in A/B modulo p^(j+1), as in the prior construction.

Consequently feasibility of (A,B) for the full exterior-free minimum can be tested independently at each finite-prime factor of J: at exterior primes by the displayed congruence and next-digit exclusions, at good interior primes by R2|A, and at finitely many bad primes by the bounded residue menu. If these local tests permit W, the compatible W residues across coprime prime-power factors of J are assembled by CRT. There is no search over an unbounded translation.

Since A≠0 for an exterior-free generator, R2|A implies |A|≥R2. Therefore (2) gives

                  |B| ≪_c sqrt(P (1+k)).               (3)

For each fixed B in this finite range satisfying the exterior unit conditions, the conditions on A modulo P and R2 yield one progression after dividing A by R2, with a bounded further menu for the bad primes. In each allowed progression (step with p-adic valuation exactly j at p), the same next-digit exclusion argument shows that among any 2k+1 consecutive progression elements, one avoids every exterior prime. Thus one need examine only the first O(k) progression points in each direction from zero to locate a least-absolute feasible A, for that progression and B. Minimize V=|A|B² and then C=|A|³+sgn(A)MB³ as in the prior lexicographic theorem. For a fixed B, any nonminimal |A| loses at least B² in V, which cannot be offset by the o(L) correction in the bounded list. Ties in |A| may require both signs, but are decided by the exact C values. This gives a finite search with B-range O_c(sqrt(P(1+k))) and O_c(k+1) local-progression candidates per B (not counting the cost of local arithmetic).

The bound and exact local tests quantify the necessary obstruction without proving that any actual exterior owner is absent. In particular the feasible set is explicitly nonempty, so no contradiction with arbitrary square divisibility is inferred.
