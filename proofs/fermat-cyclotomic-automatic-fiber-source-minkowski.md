# Automatic cyclotomic fiber-source reconstruction at its geometry-of-numbers scale

31 December 2026. This is an actual source construction (not a conditional cofactor-profile hypothesis). It identifies the precise height gap between Minkowski's guaranteed reconstructions and the already proved multi-place/relative-ABC exclusions. In particular it does NOT give a contradiction or solve the fixed-shift squarefree problem.

## 1. Setup and automatic source theorem

Fix D=2^t,t≥3, K=Q(z), z=ζ_D, degree d=φ(D). Fix actual native contact p^h|a^d+1, h≥2, p odd, and the unique owner ideal P above p with η=a−z divisible there. As before p splits completely, every other p-place η-unit. First take the empty principal bank: suppose P^h is principal and choose balanced generator W, Norm W=p^h, every embedding |τW|≍_K p^(h/d). (For D=8 the class number is one; more generally this applies whenever the owner power is principal.) A fixed bounded principalizing compensator and bank are treated at the end.

Let G₀≤Gal(K/Q) be a nontrivial subgroup of size l≥2, and L=K^G₀, degree m=d/l, prime P_L below P. Every prime in the fiber over P_L is a split degree-one p-place of K. The quotient V=η/W is the physical cofactor and is a unit at all nonowners. Put
  H₀=p^(h(l−1)/(2d)).
There exist nonzero u,v∈O_L satisfying
  u−a v ∈ P_L^h,
  house(u) ≪_K p^(h/d) H₀,    house(v)≪_K H₀.
Consequently α=(u−v z)/W∈O_K (and α≠0), β=v, satisfy
  house(α), house(β)≪_K H₀,
  α/β = (u/v−z)/W.
Whenever h(l−1)/(2l)<1 (in particular h=2, every fixed l≥2), β is a unit at every place over p for all sufficiently large p, and α/β reconstructs V modulo Q^h at EVERY nonowner Q in the fiber over P_L. Thus at square depth this is an unconditional actual algebraic fraction of house O(p^((l−1)/d)) on all l−1 nonowner places of that fiber, with U=Wα/β+z=u/v already in the fixed field L.

Proof. The lattice
  Λ={(u,v)∈O_L² : u−a v∈P_L^h}
has index N(P_L)^h=p^h in O_L², because the reduction map (u,v)↦u−av is onto O_L/P_L^h. Its Minkowski embedding has real dimension 2m and covolume a fixed positive field constant times p^h. In that embedding take the centrally symmetric convex box of absolute-value bounds |τu|≤C p^(h/d)H₀ and |τv|≤C H₀ at all embeddings of L (intervals at real places, disks at complex places, complex dimensions counted twice). Its volume is a fixed field factor times
  C^(2m) p^(h m/d) H₀^(2m) = C^(2m) p^h.
Choose fixed C large enough and apply Minkowski's convex body theorem to obtain a nonzero pair. If v=0 then nonzero u divisible by P_L^h has |N_L u|≥p^h, whereas its house bound gives |N_L u|≪p^(h(l+1)/(2l))=o(p^h), contradiction. If u=0 similarly v would lie in P_L^h since a is p-unit (alternatively its bound is even smaller). Thus both nonzero. The congruence implies u−v z divisible by P^h since a−z is, and hence division by W is integral. Since z∉L, u−v z≠0. The two-sided balance of W gives the α bound. If h(l−1)/(2l)<1 then |N_L v|≪p^(h(l−1)/(2l))=o(p), so v is a unit at every p-place of L and K. Hence u/v≡a mod P_L^h, and at any nonowner in that fiber W is a unit so the prescribed reconstruction holds.

For bounded nonempty bank I and/or bounded compensator J₀, apply the same congruence construction, then replace α,β by
  α=(κ B)(u−v z)/W, β=(κ B)v.
The integer κ B is divisible by the ideal I J₀, because the absolute norm of an integral ideal belongs to it. The numerator already contains P^h and p∤κB, so α integral; height bounds gain at most a fixed factor for bounded B, and reconstruction quotient unchanged with β still p-unit. The balanced W denominator can only help the arch bound. More generally a subpower bank B=p^o(1) gives H=p^(h(l−1)/(2d)+o(1)); this coarse treatment is sufficient for the exponent barrier. Physical integrality of V requires actual bank/compensator, as usual.

## 2. The conjugate place and the full joint case

For G₀={1,c} complex conjugation, l=2 and L=K^+, the automatic fraction at the sole conjugate nonowner has height O(p^(h/(2d))); for h=2 this is O(p^(1/d)), matching the natural lattice dimension of a one-place congruence. It satisfies the exact real-subfield collapse relation by construction; the quadratic relative norm equation remains ABC-critical at h=2. No inference that this fraction has norm-square ratio.

For G₀=G, l=d, L=Q, the same lattice is simply the ordinary rational congruence lattice (u,v) with u≡a v modp^h. At h=2 we automatically obtain a simultaneous reconstruction at every nonowner place with an algebraic numerator and RATIONAL denominator, houses O(p^(1−1/d)). The exact rational collapse relation holds by construction. The previously proved full-joint ABC exclusion asks for exponent η<h(1−1/d)/2−1/2 with empty bank; the guaranteed exponent is h(1−1/d)/2, missing by exactly 1/2.

For intermediate l≥4, the whole fiber is supplied at exponent h(l−1)/(2d). The improved primitive-ideal relative ABC theorem in the fixed subfield excludes such reconstructions (provided collapse, automatic here) only in the range
  ε+2d η < (l−1)h−l.
At the empty bank actual Minkowski exponent, 2dη=(l−1)h, so it misses the exclusion by l. The two tested places in that theorem can already be satisfied, but the guaranteed height is larger than the excluded range. In particular the direct automated geometry does not contradict even a single actual p² contact.

## 3. Why ordinary box volume cannot close this height gap

More generally for any positive embedding-wise bounds U_τ,V_τ on |τu|,|τv| in L (complex embeddings counted twice), the elementary symmetric Minkowski body has volume equal up to a fixed field factor to
  prod_τ U_τ V_τ.
Guaranteeing a nonzero vector solely by its covolume therefore requires this product ≫_L p^h. This is the natural combined archimedean norm budget for numerator and denominator of the fixed-subfield congruence. On the other hand the primitive-ideal abc calculation for the relative norm M=N_(K/L)(u/v−z), with M divisible by the owner prime to depth at least h, cancels its own factor and requires a small primitive numerator-plus-denominator log budget below (h−1)log p (up to fixed δ and bank terms) to force a contradiction. Thus the box-volume scale pays h log p whereas the radical argument can forbid only below (h−1)log p: the missing factor of p is structural, not a poor choice of equal versus unequal embedding radii. This observation is a limitation of this elementary volume proof, not a mathematical lower bound on the smallest vector for a special actual root a.

Selecting one arbitrary nonowner instead of a whole fiber gives a direct algebraic-fraction lattice of index p^h in O_K², natural equal house p^(h/(2d)) by Minkowski (and at h=2 one may take denominator bound a small fixed constant times p^(1/d), numerator bound a larger constant times p^(1/d) to guarantee denominator norm<p and both nonzero). This is still much larger than the new single-place Hilbert-90 polynomial abc theorem's subpower/sufficiently small positive-power exclusion. More importantly it supplies no affine norm-one relation at such a generic height. Therefore neither the fiber construction nor the one-place generic fraction lattice automatically invokes the stronger order-l≥4 exclusion.

Any true closure via automatic reconstruction would need arithmetic information on the actual power-of-two root a beyond the determinant of its congruence lattice, to beat these generic volume scales or to force a much stronger norm/character cancellation. This remains open in the present work.
