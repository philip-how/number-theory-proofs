# Prime-row all-primary equal-order contact support
31 Dec 2026. AI-assisted research note checked by a separate AI reviewer. Unconditional refinement for general fixed odd positive shifts. This does not exclude large owners beyond the displayed cutoff. Uses the previously checked finite Kummer-tower and dependency-graph sieve arguments in [all-primary finite Kummer contact support](dyadic-all-primary-finite-kummer-contact-support.md) and the [dependency-graph sieve](dyadic-residue-graph-sieve.md).

Fix positive odd c>1, nonsquare, and a finite set S of odd primes ℓ for which c is not an ℓth power. Let r≤X run over prime exponents, and p≤κX be a potential ordinary square owner of 2^r±c. Write d_p=ord_p(2). Discard finitely many p|2c. If r∤d_p then ord_p(±c)=ord_p(2^r)=d_p; hence instead of one-sided containment we may impose equality of both primary order parts at every auxiliary prime.

The exceptional r|d_p contribute o(π(X)) distinct rows. Indeed for r≥εX we have p=ar+1 with positive integer a≤κ/ε. For each fixed a, the elementary Brun–Selberg two-linear-form upper bound sieve gives O_a(X/log²X) primes r with ar+1 prime (if a is odd all except r=2 are immediately excluded by parity; if a even the pair of primitive nonproportional forms t,at+1 has admissible local factors, and the usual dimension-two sieve applies). Sum over the finite menu, then discard r<εX and let ε→0 after X→∞. This bound concerns row count, independent of contact depth. For all other high-period square owners the prime contact support can therefore be restricted to equal-order p. Short-period sieve remains unchanged.

## Odd auxiliary coordinates

Use the same finite base F=Q(ζ_L,√c), L=2^(H+1)∏ℓ^(H+1), independent ℓ-primary relative Kummer towers, and finite Chebotarev limits established in the companion. Conditional on v_ℓ(p−1)=t∈[1,H], the logarithms of 2 and c modulo ℓ^t are independent uniform residues. Exact equality of their valuations is necessary. The two strict inequality events are disjoint and symmetric, so the exclusion probability doubles:
 f'_ℓ(t)=2(1−ℓ^(−2t))/(ℓ+1).
Average over t with density ℓ^(−t), bounding the unexamined t>H by its full mass. The limiting excluded fraction is δ'_ℓ=2ℓ/(ℓ³−1). Exclusion is supported on p≡1 modℓ, giving weighted Legendre average −δ'_ℓ. Set W'=∏(1−δ'_ℓ). If d>1 is the odd squarefree part of c and divides M=∏ℓ∈S ℓ, set T'=∏_(ℓ|d)(−δ'_ℓ)∏_(ℓ∤d)(1−δ'_ℓ); otherwise T'=0. By the earlier disjointness/entanglement proof, the weighted quadratic sign average at p≡1 mod8 is T', and in classes p≡3,7 it is ηT', η=(-1)^((d−1)/2); at p≡5 it is T'. The total odd survival at each mod8 class is W'/4.

## 2-coordinate

At p≡1 mod8 write t=v₂(p−1)≥3. Conditional on χ_c=+1 the logarithms are independent uniform even residues. The probability their valuations match is
  ∑_(i=1)^(t−1)4^(−i)+4^(1−t) = 1/3+(8/3)4^(−t).
For the union of opposite signs, shifting the target by 2^(t−1) preserves lower valuations and interchanges the two top levels, each of probability 2^(1−t). Consequently joint probability is 1/3+(32/3)4^(−t). Sum with density 2^(-t) and multiply by (W'+T')/2 to obtain contributions (5/112)(W'+T') individually and (3/56)(W'+T') jointly. If χ_c=-1 neither target can match the even base.

At p≡3,5 mod8 the base logarithm is odd, so the target for equal-order must also be odd. At p≡7 the base is square and v₂(p−1)=1, so the target must be square. The individual +c target contributions in classes 3,5,7 respectively are (W'−ηT')/8, (W'−T')/8, (W'+ηT')/8; for −c flip the η terms. Thus either total is (3W'−T')/8. Jointly classes 3,7 both supply full W'/4 and class5 supplies (W'−T')/8. Combining with class1 gives unconditional asymptotic upper contact-support fractions
  a'=47W'/112−9T'/112   individually,
  b'=19W'/28−T'/14     jointly.
These are finite-Chebotarev necessary-condition upper bounds, i.e. limsup of prime counts normalized by π(Y), after H→∞. No actual order-density theorem assumed.

Since δ'_ℓ/(1−δ'_ℓ) decreases with ℓ and at ℓ=3 equals 3/10, T'≥−(3/10)W'. Uniform bounds a'≤W'(47/112+27/1120), b'≤W'(19/28+3/140).

## Sieve consequence

For S={3,5,7} and c neither square, cube, fifth nor seventh power, W'=(20/26)(114/124)(328/342)=0.678246484698... and a'<.300971878, b'<.474772540. The existing dependency-graph sieve gives low/moderate-period prime-row lower proportions >.28327 per sign, >.20779 joint, including both known Wieferich classes. For high periods through p≤κX, each ordinary p can eliminate at most one prime row by the same period bound as the existing proof (period>d cutoff, hence >X; if threshold 2X was used this remains stronger). Charge only equal-order support, and discard o(π(X)) rows with r|ord_p2 as above. Thus lower proportions ≥.28327−a'κ, ≥.20779−b'κ respectively. Pooled opposite-sign safe row count uses joint support as the total high owner charge: for a fixed odd p, opposite signs occur at offset d_p/2 if t≥1, with combined period p d_p/2; the existing high-period threshold precisely guarantees at most one contact of either sign, otherwise it belongs to the moderate-period sieve. The pooled normalized sum is ≥2(.28327)−b'κ. Valid numerical cutoffs κ=.94 individually, .437 jointly, and 1.19 pooled (at least one fixed sign has infinitely many rows). These improve general-shift prime-row all-primary one-way support cutoffs .475,.297,.81; not intended to supersede specialized stronger results for c=3. Higher S available subject to fixed c's power exclusions. Unknown Wieferich exceptions beyond the screened ones and all larger prime owners retain the same limitations as the graph sieve. No fixed-shift squarefree-infinitude claim.
