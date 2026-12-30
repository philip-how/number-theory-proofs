# Higher two-power reverse residue symbols on native dyadic layers

December 30, 2026. This is a higher cyclotomic-field extension of [quadratic and quartic native-layer reverse transfer](native-layer-reverse-power-residue-transfer.md), using the exact actual native layers from [arbitrary-rank anticyclotomic saturation](fermat-arbitrary-rank-anticyclotomic-ray-saturation.md). It concerns actual odd-depth primitive companions and does not prove that they are repeated.

Fix a native prime p of 2 with order N=2^(s+1)d, s≥1, d odd. Set J=2^(s+1), E=Q(ζ_J), z=2/ζ_J. Since p≡1 mod J it splits completely in E. Choose the prime P over p at which ζ_J reduces to the exact J-primary projection of 2 in its cyclic group of order Jd. Then z has exact odd order d in the selected residue field. At every nonidentity conjugate σz the residue at P has nontrivial 2-power part, because σζ_J/ζ_J is a nonidentity root of unity of 2-power order, while z has odd order. Fix H≥1 annihilating the class of P and one actual generator γ of P^H (no global-unit normalization imposed). Fix one nonidentity σ∈Gal(E/Q), and let ν≥2 divide J. For any prime which splits completely in E, the ν-th residue symbol (a/Q)_ν means the unique root in μ_ν reducing to a^((q−1)/ν) in F_q, for a unit a at Q.

## 1. Exact inherited-layer identity

For k≥2 use the actual element Φ_(d p^k)(z). Its norm is Φ_(N p^k)(2): across all primitive Jth roots ζ, multiplying Φ_(d p^k)(T/ζ) gives the monic cyclotomic polynomial at order J d p^k (coprime odd and 2-power parts), with no extra leading factor since the product of primitive Jth roots is one. Its rational factorization has p inherited at exponent one, and all other q primitive of exact order Np^k, by the linked tower theorem. Each rational prime divisor splits completely in E because its order contains J; it has a unique orientation dividing this layer, since among the J-primary roots the residue of ζ must equal the J-primary projection of 2. In particular the inherited p occurs exactly at P.

Apply Hilbert reciprocity of order ν to the pair (γ, σΦ_(d p^k)(z)). At P the second argument is a unit congruent to 1 modulo P: the unit Möbius ratios
    ((σz)^(a p^k)−1)/((σz)^(a p^(k−1))−1),    a|d,
have no zero residue since a and p are odd and σz has even order; numerator and denominator agree modulo P because p-power Frobenius is identity on F_p. This unit is a ν-th power locally. At every place above 2 the same second argument is a ν-th power as well. Indeed Φ_(d p^k)(T)=Φ_(dp)(T^(p^(k−1))) with constant coefficient 1, and normalized v₂(σz)=1. Hence the difference from 1 has valuation at least p^(k−1)>2v₂(ν), since p≥J+1 and J≥4. Hensel on Y^ν at 1 applies.

At the other finite places the only nontrivial Hilbert symbols occur at σP and at the σQ of actual primitive factors. The first argument γ is a unit at all those places because σP≠P. The second has valuation one at σP and e_q at σQ, where e_q is the true rational valuation in the layer. The tame Hilbert formula (unit against valuation-e element) gives the residue character to power e, or its inverse under the inverse convention; all factors have the same convention. Apply σ^(−1) to the global product in μ_ν, using Galois equivariance of power-residue symbols. The resulting exact identity is
    ∏_(q primitive in rank Np^k) (σ^(−1)γ/Q)_ν^(e_q)
                     = (σ^(−1)γ/P)_ν^(−1).             (1)
All indicated generators and orientations are fixed consistently. The identity is unaffected by the choice of sign convention for Hilbert symbols. No class-field assumption on the torsion of E beyond the existence of γ is used, and infinite global units are harmless because the actual second element, not an auxiliary generator chosen up to a unit, enters the Hilbert formula.

If the diagonal on the right of (1) has exact order ν, at least one genuine q in the layer has odd valuation e_q and reverse symbol of exact order ν, since ν is a power of two. The choice of γ matters, and the full-order diagonal is an explicit hypothesis. It does not follow solely from rational rank.

## 2. Descendant persistence

Let a current primitive q of order m=Np^k M, M odd and prime to Np, have maximal reverse symbol (σ^(−1)γ/Q)_ν. Write u=d p^k M. Every sufficiently deep child layer Φ_(u q^j)(z) inherits q at exponent one at the same orientation, and all new factors have order mq^j; this is the linked native-rank classification and uniqueness of the J-primary projection. At original P, σΦ_(u q^j)(z)≡1 by the same unit Möbius ratios, since q≡1 mod m. At dyadic places Φ_(u q^j)(T)=Φ_(uq)(T^(q^(j−1))) again gives a ν-th power for sufficiently large j. Repeating the same global reciprocity computation leaves only inherited σQ and actual new σQ', and gives
    ∏_(q' primitive in rank mq^j) (σ^(−1)γ/Q')_ν^(e_(q'))
                     = (σ^(−1)γ/Q)_ν^(−1).
Thus an actual fresh q' with odd valuation and full reverse symbol exists on every sufficiently deep child level. One can select nested actual primitive descendant rays with this property; the prime labels are distinct because the exact orders grow. Neither this nor the quadratic/quartic special case forces the angular witness in the earlier theorem to be the same prime.

## 3. Explicit ordinary Fermat anchors

For the classical primes p=17,257,65537 use J=8,16,32 respectively, all pure dyadic ranks (d=1). Then ζ_J≡2 mod P, and γ=2/ζ_J−1 is a generator of P itself because its rational norm is Φ_J(2)=p. Take σ to be inversion of ζ_J. The diagonal input σ^(−1)γ reduces to 3 modulo P. Direct modular exponentiation gives
    3^((p−1)/J) mod p = 9, 249, 65529
respectively, with exact orders 8,16,32. Consequently every displayed deep native layer and selected descendant for these anchors has an actual odd-depth prime carrying a full octic, sixteenth- or thirty-second-power reverse symbol. These anchors are ordinary primes; the theorem itself applies to repeated anchors when the explicit diagonal condition holds, and makes no assertion that the new companion has valuation at least two.

The higher residue transfer is a structural restriction on actual fixed-family factors, not a singleton-owner exclusion, and fixed-shift squarefree infinitude remains open.
