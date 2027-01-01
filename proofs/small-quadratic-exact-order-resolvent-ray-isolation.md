# Exact-order isolation of independent tame rays over the same small quadratic field

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* Uses the [paired 3-power cyclotomic factors](actual-owner-disjoint-cyclotomic-ramification-banks.md). Unlike the large multiquadratic ordinary units, this obtains arbitrarily many independent *ray* directions descending to a single real quadratic field, with disjoint exact residue-order ramification. It remains a growing-conductor ray construction, NOT an ordinary class lower or owner exclusion.

Let F positive large integer, s=±1, actual prime p≥5 with p²|F+s. Put T=F+2s, ε=(T+√(T²−4))/2, K=Q(ε), r=3 for s=−1 and r=6 for s=+1. Fix the base η=ε^(2r), so it is p-primary at all p-places and reduces to ONE at all places dividing F, F+s, and F+4s (the original ε residues have orders dividing2 or r). Let C=K(ζ_p), a cyclotomic extension disjoint relative to K because p is unramified in K. For each positive 3-power d define
    W_d=∏_(j=1)^(p−1) [(1−ζ_p^j η^d)/(1−ζ_p^j)]^(j^(-1) mod p).
These are the normalized twist radicals of character ωχ_K, all locally pth powers at p by η primary and d p-unit. At every place above a rational prime dividing any of the three actual banks but different from p, their residues are 1, hence their pth-root extensions split; at p they split by primary. 

For a≥1 define the isolated radical
    Z_a = W_(3^a)^(3^a) · W_(3^(a−1))^(−3^(a−1)).
(General Möbius version for any m composed only of 2,3 would be ∏_(d|m) W_d^(dμ(m/d)) with the corresponding d-palette, but the 3-power differences suffice.) Then Z_a has non-p-multiple valuations ONLY at primes whose residue order of the SAME η is exactly p·3^a, AND at least one such rational prime occurs with actual non-p-multiple valuation. In particular the Z_a classes for distinct a are independent modulo pth powers, all of character ωχ_K. For every finite A≥1 their joint Kummer extension over C therefore has group (Z/pZ)^A. The cyclotomic group acts trivially on translations, so it descends to an abelian (Z/pZ)^A ray extension of K, with all actual-bank and p places split and only disjoint tame exact-order ramification banks. (There is no small conductor assertion; conductor grows with A.) This gives growing ray rank in fixed small K, unlike the independent ordinary cyclotomic trace compositum.

## 1. Local valuation cancellation

At any finite prime Q of C away from p, numerator factors of W_d can vanish only if η^d has exact order p in the residue field, and then exactly one vanishes. If q=2 or3, no residue of ε has order divisible p: its quadratic residue degree is ≤2, and multiplicative group order divides q²−1=3 or8. Therefore those q never ramify for these radicals (also cyclotomic base change cannot change multiplicative order of elements from K). For all other q≠p, 3 and d are units.

Suppose η has exact residue order p m₀ at Q with m₀ prime to p. A vanishing numerator for a 3-power d is possible precisely when m₀|d (so necessarily m₀ itself a 3-power). Choose an index j₀ (1≤j₀<p) with η^(m₀)≡ζ_p^(−j₀) mod Q. For such d, the vanishing numerator of W_d has index j≡j₀(d/m₀) mod p. Its exponent modulo p is j^(-1) ≡ (m₀/d)j₀^(-1). Its valuation is independent of d: since q∤d and η^d−1 unit, Φ_p(η^d) has the same valuation as Φ_(p m₀)(η), by lifting the order and exact separable cyclotomic factorization (q∤p d). Thus
    d · v_Q(W_d) ≡ m₀ j₀^(-1) v_Q(Φ_(p m₀)(η)) mod p
when m₀|d, and is zero otherwise. If η's residue order is not p times a prime-to-p m₀ dividing some d, every such W_d valuation is zero. In particular if residue order is divisible p², raising p-unit d never reduces it to p.

Take the difference for d=3^a and d=3^(a−1). The contributions cancel when m₀≤3^(a−1) divides it, are both zero when m₀∤3^a, and leave the stated coefficient precisely at m₀=3^a. This proves isolation, with no other tame ramification. At p all radicals locally pth, as already noted.

## 2. An actual nonzero valuation in every order bank

The [paired non-pth spacing theorem](actual-owner-disjoint-cyclotomic-ramification-banks.md) for g=3^a gives a fresh q with exact ε order J p, J either 3^(a+1) or 2·3^(a+1), and v_Q(Φ_(Jp)(ε)) not divisible p. Here q∤2,3,p. As η=ε^(2r) with 2r=6 or12, its order is Jp/gcd(J,2r)=3^a p in BOTH cases and for either sign. Moreover Φ_(3^a p)(η) has the same valuation as Φ_(Jp)(ε): factor η^(3^a p)−1=ε^(2r·3^a p)−1, and all but Φ_(Jp)(ε) units at this residue order; the lower-denominator factors in Φ_(3^a p)(η) are units because η has exact order 3^a p. Hence the isolated coefficient at this q is nonzero modulo p. This works for every a≥1, and order banks are disjoint, proving independence of Z_a by selecting its own witnessing Q in any putative linear relation.

## 3. Actual descent and ramification

Each W_d transforms modulo pth powers by ω under Gal(C/K), and by inversion under quadratic conjugation, as in the [normalized-resolvent computation](factorial-actual-owner-twisted-resolvent-fresh-ramification.md). Same holds for Z_a. Thus their independent Kummer translations are invariant under Gal(C/K) (cyclotomic pairing cancels ω), which has order p−1 prime to p. Joint extension over K is Galois, and splits as direct product (Z/p)^A × Gal(C/K) by coprime complement (or elementary central extension argument). Its fixed field under the prime-to-p complement is the indicated abelian ray extension of K.

Away from p, C/K is unramified. A nonzero valuation modp gives degree-p tame inertia in the corresponding isolated line at q; all other isolated lines unramified there. Inertia at primes with zero such valuations is trivial in the p-part. At p and the three actual banks, relative splitting over C and the prime-to-p quotient show splitting in the descended ray extension. At each fresh q the conductor exponent of the ramifying p-line is one, since residue char differs from p. Thus each isolated line contributes a genuinely nontrivial class modulo its own finite tame conductor, with disjoint ramification banks.

This is exact small-field RAY rank with growing disjoint conductors, not ordinary rank. Its independent directions each come with unavoidable new ramification, so available class upper bounds do not contradict it. No original square-owner absence or squarefree-infinitude theorem follows.