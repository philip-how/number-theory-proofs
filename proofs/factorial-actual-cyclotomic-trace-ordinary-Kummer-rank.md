# Arbitrarily large fixed ordinary Kummer rank at every actual exterior factorial square owner
*AI-assisted research note, independently checked by another AI pass. These are partial owner restrictions, not a proof of Erdős #1102.*


1 January 2027, 06:30 pass. This lifts the earlier cross-normalized quadratic p-log torsion and fixed higher cyclotomic-trace relative Leopoldt disjunction to a direct unconditional ordinary Hilbert S-class quotient of arbitrary fixed rank. It uses true actual fixed shifted factorial square contacts, with no opposite-source assumption, no high owner threshold beyond p>n, no Leopoldt or abc. No upper class bound or singleton exclusion is claimed.

Fix integer c≠0, normalize F=n!/|c| and s=sign c. For n sufficiently large let actual exterior prime p>n satisfy p²|F+s. Fix ANY finite list of pairwise distinct real cyclotomic traces b_i=ζ_i+ζ_i^(-1), where ζ_i has order ≥3; one may choose the list closed under all conjugates. Let B be a fixed totally real number field containing all b_i, e.g. their common maximal real cyclotomic base. Put
    t_i=4s/(2s−b_i), a_i=F/t_i,
    E_i=B(sqrt(a_i(a_i+s))),
    ε_i=2a_i+s+2 sqrt(a_i(a_i+s)).
All conjugates of each t_i are strictly positive; t_i pairwise distinct. The a_i are integral since F divisible 4. For large F all a_i and a_i+s are positive in every embedding. Each ε_i is an integral totally positive relative norm-one unit. Choose its square-root branch positive at a fixed real embedding of the common compositum L of the E_i, so ε_i grows there. These are the already established explicit cyclotomic trace units; the new result is unconditional independence of their ordinary Kummer classes even when their quadratic fields coincide.

**Theorem.** For all sufficiently large n depending on c and the fixed trace list (size m), uniformly at every actual exterior square owner p>n, the Kummer extension
    L(ζ_p, ε_1^(1/p), …, ε_m^(1/p)) / L(ζ_p)
has group (Z/pZ)^m, is everywhere unramified, and splits at every place over p and every rational prime ≤n. Thus the Hilbert class quotient with those places required to split has p-rank at least m. Consequently for every fixed desired rank, each sufficiently large actual exterior square contact has this exact lower quotient over a fixed-degree (in n) real compositum followed by cyclotomic base extension. No assumption of independence of the defining quadratic squareclasses or any relative Leopoldt conjecture.

## 1. Uniform lower height of any nontrivial relative norm-one unit

Each E_i/B is genuinely quadratic and ramifies at every prime of B over every rational q∈(n/2,n] except a FIXED finite set of primes (divisors of c, fixed t_i numerators/denominators and discriminant of B). Indeed F has q-valuation one, q unramified in B, so a_i(a_i+s) has odd valuation one. In particular
    log Norm_(B/Q) D_(E_i/B) ≫ [B:Q] n
by the prime number theorem (sum log q on this interval). The implied constant may be absolute for all sufficiently large n with the fixed exclusions.

If γ is an integral unit of E_i with relative norm one and γ≠±1, then γ∉B (a relative norm-one element in B squares to1) and it generates the quadratic extension. Thus relative discriminant divides the principal discriminant of the integral basis (1,γ) of its generated order, namely (γ−γ^(-1))². At each real embedding of B, taking one extension to E_i, the absolute difference is at most 2 max(|γ|,|γ|^(-1)); sum over embeddings and use integral-unit height. This gives
    log Norm D_(E_i/B) ≤ 2[B:Q] log 2 + 4[B:Q] h(γ).
Consequently every such nontrivial relative unit has absolute logarithmic height ≫n. Conversely each ε_i has height O(log F)=O(n log n), uniformly over the finite fixed list. This does not require finding the fundamental units in relative rank >1.

## 2. Independent blocks even when fields coincide

Partition the indices into blocks according to equality E_i=E_j over B. Fix one block of size k and denote its common extension E. For each real embedding of B choose one extension to E. The relative logarithm vectors of its units have columns
    (log |σ(ε_i)|)_σ = (log F) v_i + O(1)
where v_i is a sign vector with entries ±1 (the conjugate unit is its reciprocal). The O(1) is uniform because t_i's conjugate values lie in a fixed compact positive range. Only finitely many combined sign matrices are possible.

Claim: for all sufficiently large n each such sign matrix has k linearly independent columns. Otherwise select a nonzero integer kernel vector (A_i) of the deficient sign matrix, of bounded coefficients depending only on the fixed list (choose one for each of the finitely many possible deficient matrices and index blocks). The corresponding product η=∏ε_i^{A_i} is a totally positive integral relative norm-one unit of height O(1), since all leading logarithms cancel. By section 1 it must equal 1.

At the chosen positive real embedding, however, the exact analytic identity for a single trace unit is
    log ε_i = log(4F/t_i)+ ∑_(j≥1) d_j (t_i/F)^j,
all d_j≠0 depending only on s. Indeed derivative with respect to real F is 1/[F sqrt(1+s t_i/F)], and binomial expansion then integration gives the displayed series with nonzero coefficients and leading constant by the arch asymptotic. A fixed nonzero integer combination of these logs cannot vanish identically for large F: its power coefficients would require ∑ A_i t_i^j=0 for j=1,...,k, a nonsingular Vandermonde system as t_i nonzero distinct. More explicitly, a nonzero log F coefficient dominates; if it vanishes the constant term dominates unless zero; otherwise the first nonzero power coefficient dominates. Therefore each fixed nontrivial combination is nonzero for all sufficiently large F. The finitely many bounded kernel vectors selected above cannot give η=1. This proves the claim even for moving coincident-field block membership.

Since sign matrices form a finite set of integer matrices of full column rank, the actual arch logarithm vectors are also linearly independent for large F (divide by log F, their errors tend to zero, and a nonzero minor of the sign matrix has absolute value at least one). Thus the k units in an equal-field block are multiplicatively independent.

## 3. Block independence modulo the actual exterior prime

Suppose a nonzero vector modulo p gives a relation ∏ ε_i^{A_i}∈E^{×p} for a block of size k. Multiply the coefficient vector by a suitable nonzero scalar modulo p and take integer lifts B_i with
    max |B_i| ≪_k p^(1−1/k)
and not all zero. For k≥2, apply pigeonhole to the p distinct residue vectors j A modulo p in [0,p)^k, partitioned into floor((p/2)^(1/k))^k<p boxes of equal side; difference of two in same box gives the claimed nonzero scalar/lifts. For k=1 simply take scalar inverse to give lift1. The relation remains a pth power:
    ∏ ε_i^{B_i}=γ^p, γ∈E.
The root is an integral unit (all finite valuations zero), and relative norm one since its pth power has relative norm one and p odd (B totally real). It is not ±1 by block independence and positivity. But the height bound gives
    h(γ) ≤ (1/p) ∑ |B_i| h(ε_i)
          ≪_k n log n · p^(−1/k) = o(n)
uniformly for p>n and fixed k, contradicting section 1. This proves independence of the block classes in E^×/E^{×p}. Notice this improves the initially suggested p≫n log n threshold and accounts for mixed-sign coefficient combinations without any relative unit rank or regulator assumption.

Now L/B is multiquadratic with degree a power of 2. If a combination across blocks is a pth power in L, take norm down to one E. The units from that block are raised to [L:E], while those from any other E' have norm 1 (half of Gal(L/E) induces the nontrivial automorphism on E'). The factor [L:E] prime to odd p, so by Bézout the corresponding unraised block product is already a pth power in E. Block independence gives all coefficients zero modulo p. Hence the whole m-element bank independent in L^×/L^{×p}. Restriction to L(ζ_p) also injective on pth-power classes by the norm and [L(ζ_p):L]|p−1. Kummer theory now gives exact relative group (Z/pZ)^m.

## 4. True local square contact and full bank splitting

At p>n all fixed field constants and denominators are units, all orders of chosen ζ_i are prime to p, and B is unramified at p. As F≡−s mod p², both a_i and a_i+s are local units: t_i and t_i−1 nonzero (trace b_i not −2s) and fixed. Thus E_i and L are unramified or split locally at p. The exact trace identity
    ε_i+ε_i^(-1)=b_i+(4/t_i)(F+s)
gives congruence mod p² to b_i. In every completion of E_i at p, Hensel lifts the residue of ε_i as a root of X²−b_i X+1 to an actual root ζ_i or ζ_i^-1 (discriminant is a p-unit, since the fixed traces are not ±2, and p large). The lift agrees with ε_i mod p². Its order prime to p, hence it is a pth power locally. The principal-unit quotient lies in 1+p²O, also all pth powers in the unramified completion by logarithm and exponential. Thus each ε_i is locally pth power at every p-place, and the joint Kummer extension splits over them even after adjoining ζ_p.

All ε_i integral units, so their pth-root extensions over the cyclotomic base are unramified at every finite place of different residue characteristic, by standard local Kummer theory for units. The base is totally imaginary, so real-place obstruction absent. At every rational prime q≤n, F is divisible by q and indeed a_i=F(2s−b_i)/(4s) vanishes in every residue field above q (q=2 is fine because F has growing 2-valuation; normalization by fixed |c| likewise harmless at its prime divisors). Consequently ε_i≡s in every such residue field, simultaneously for all i, since the radicand a_i(a_i+s) vanishes. The residue ±1 is a pth power for odd p≠q. At these places the unramified extensions split by Hensel, so the whole joint extension splits there. Individual ε_i lines also split at all places in their own companion a_i+s vanishing locus (residue −s), but no assertion that all other lines split at those extra places.

This is a direct ordinary everywhere-unramified Kummer quotient (including specified splitting), not merely p-log regulator torsion or a relative Leopoldt alternative. It constrains arbitrary true exterior factorial square owners at every height. There is at present no class-number upper bound contradicting this growing fixed rank over the common cyclotomic base, and no general singleton absence or #1102 closure.