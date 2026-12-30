# Explicit outside-row division companion at an actual plus-three square owner

30 December 2026. A conditional-on-the-actual-owner implication, unconditional arithmetic proof. It gives an explicit extra rational prime outside the row with a low-degree torsion marker and a nonzero actual relative translation Frobenius. It does not exclude square owners.

## Theorem

Use the notation and hypotheses of [actual anti-S-unit splitting](dyadic-plus3-anti-sunit-ray-splitting-at-owners.md), §§1–3. Thus n sufficiently large, 2^n+3=Tz² with T positive squarefree, n=3s+r, B=3·2^(2r), E:y²=x³+B, P=(2^(s+r),2^r z√T), and an actual p>7 with v_p(2^n+3)=2. Set L=Q(E[p],√T), M the splitting field over L of [p]^{-1}P, V=Gal(M/L)=E[p]. Choose nonzero p-torsion Q: arbitrary if p≡2 mod3, primitive π-torsion if p≡1 mod3 for a chosen CM prime π above p. Put θ=−x(Q)/y(Q), and let λ be any nonzero integer prime to p.

Then there is a rational prime q∤6p(2^n+3)λ and a place ℘ of L above q for which all of the following hold:

* The reduction of Q still has exact order p, and y(Q)≡±λ√T x(Q) mod ℘. In particular x(Q) satisfies
      X³−λ²T X²+B=0 mod ℘.
* The valuation at ℘ of u=(1+λθ√T)/(1−λθ√T) is nonzero modulo p, and the actual relative Frobenius Frob_℘(M/L) is nonzero. For split p the Frobenius has nonzero projection to the chosen π-axis.
* q≥(√p−1)^(1/3). If T is a square modulo q then q≥(√p−1)^(2/3).

The q is necessarily a good reduction prime of E and unramified in the relative division field. The nonzero Frobenius means that the reduction of P is not divisible by p in E(κ_℘). In the split case one can already detect a failure of π-divisibility. The result applies whether the owner is ordinary for the base 2 or not. It asserts neither that q is an owner of another shifted power nor that q lies below the owner p.

## 1. Local facts and the actual principal idele

We invoke the pinned local arithmetic from the cited anti-S-unit splitting note (which follows from the actual prime-power conductor theorem): every place S of L over a rational prime dividing 6(2^n+3), excluding p, splits completely in M/L; every other place outside p is unramified. At p the exact depth-two assumption gives first relative upper break 1 and full connected inertia. The involution τ fixing the rational torsion field and negating √T acts by −1 on V. Inert p gives two places over p exchanged by τ, each residue field F_(p²), and the first digit Artin map U¹/U²→V is an isomorphism. Split p gives G=Gal(L/Q(ζ₃))=(F_p^×)²×C₂ and the first digit on the connected π-axis at primes above π, in coordinate (v−1)/(θ√T), is the same nonzero multiple of the residue trace to F_p at every such place.

The rational torsion parameter θ is well-defined since p>3 and a point with x=0 on this curve has order 3, while y=0 has order 2. At chosen connected p-places it is a uniformizer (primitive formal torsion). The algebraic numerator and denominator defining u are nonzero. Otherwise y(Q)=±λ√T x(Q), and over Q(√T) the x-coordinate solves a cubic; hence the field Q(x(Q),y(Q)) has degree at most 6 over Q. On the other hand the connected formal parameter of Q has rational p-adic valuation 1/(p²−1) at inert p or 1/(p−1) at the chosen split place (the same torsion inertia fact as above). Its field must have absolute ramification degree divisible by that denominator, impossible since p>7. This argument works for every integer λ.

At all connected p-places u is a principal unit, with expansion
      u≡1+2λθ√T mod θ².
It has exact quadratic anti-action τu=u^{-1}.

## 2. Inert p

The expansion gives a nonzero first digit at either p-place. Its Artin image in V is therefore nonzero by the isomorphism. The two local images agree: transporting from one p-place to its τ-conjugate applies both inversion of u and negation of V. Their sum is twice the nonzero image and is nonzero because p is odd.

Apply the principal idele Artin relation in the finite abelian extension M/L to this single algebraic element u. At all places S the contributions vanish, regardless of valuations. At every other finite place ℘ outside p the extension is unramified, so the contribution is v_℘(u) Frob_℘, using additive notation (or its negative under the opposite reciprocity normalization, uniformly everywhere). Infinite places have no p-primary contribution. The nonzero sum at p forces some outside S,p place ℘ with both valuation nonzero modulo p and Frobenius nonzero.

## 3. Split p

A local detail matters here: u need not be a unit at the CM place opposite the chosen π. Nevertheless the entire local decomposition subgroup there projects trivially to V_π, not just its inertia.

Indeed at a completion at the opposite place the endomorphism [π] on E has unit derivative. This is the étale CM isogeny there. The actual good reduction point P reduces to a nonzero two-torsion point, since p divides z and the x-coordinate is a p-unit. It has a rational local Hensel lift P₀ of order two, by the simple-root derivative of x³+B (p>3); P−P₀ is formal. The [π]-isogeny acts invertibly on the two-torsion (Bezout with [2]) and on the local formal group by its unit derivative, so P has a local [π]-preimage. The local completion contains V already, and hence all [π]-preimages are local.

Write [p]=[π][barπ] up to a harmless CM unit, adjusting generators so equality holds. Applying the complementary isogeny to any [p]-preimage gives a [π]-preimage (or its known unit multiple). Translation under local Galois then has zero image under [barπ]; this is exactly vanishing of its V_π projection, since [barπ] is invertible on E[π] and kills E[barπ]. This proves the asserted whole decomposition projection vanishes at every opposite place, even for a nonunit local Artin input.

At chosen π-places let R be their common residue cardinality, f the residue degree, and t their number. Apply the global principal idele relation to u^(R−1), projecting to V_π. Its first normalized digit at each chosen place is
      (u^(R−1)−1)/(θ√T)≡2λ(R−1)≡−2λ mod ℘.
The trace formula from §1 then gives a common nonzero multiplier times
      −2λ tf = −2λ [L:Q(ζ₃)]/(p−1) = −4λ(p−1),
nonzero modulo p: inertia over π has order p−1, and [L:Q(ζ₃)]=2(p−1)². The opposite decomposition projections vanish by the preceding paragraph. Contributions at S vanish because they split, and elsewhere outside p they are valuations times Frobenius. Thus some outside S,p place ℘ has nonzero projected contribution. Since R−1 is prime to p, its valuation of u itself is nonzero modulo p and its relative Frobenius has nonzero π-projection.

## 4. The low-degree marker and size of the companion

In either case ℘ lies above q∤6p(2^n+3). Good reduction and prime-to-q torsion ensure that Q reduces with exact order p; its finite coordinates are integral, and both x(Q) and y(Q) reduce to nonzero values by the order-3 and order-2 observations. Also √T is a unit. If q divided λ both numerator and denominator of u would be units, so q∤λ. Since 2 is a q-unit, the numerator and denominator of u cannot vanish simultaneously modulo ℘. Nonzero valuation implies one vanishes, giving exactly the claimed slope, and the curve equation gives the cubic.

Over the residue closure of F_q the reduction x(Q) therefore has degree at most 3, while √T has degree at most 2, and y(Q) lies in their compositum. Hence Q exists over a finite field F_(q^d) with d≤6, or d≤3 if T is a square modulo q. The Hasse bound implies p≤#E(F_(q^d))≤(q^(d/2)+1)², yielding q≥(√p−1)^(1/3) or the stronger bound as stated. No bound on the degree of all p-torsion at q is needed. Finally, the nonzero relative Frobenius acts as a fixed nonzero translation on the p-division fiber, so it fixes no element of that fiber; good reduction and étaleness identify this with the absence of [p]-preimages of the reduced P over κ_℘. The analogous projection argument gives the split π-axis assertion.

The outside-row property is essential: all primes dividing the actual row split in this actual relative extension apart from p, so no such prime can account for the nonzero principal reciprocity sum. Taking λ=1 gives a canonical cubic marker X³−TX²+B. For general λ, successive choices divisible by earlier q's and prime to p yield arbitrarily many distinct companions, with λ-dependent cubic markers. This last distinctness alone is weaker than the unconditional Chebotarev existence of many nontrivial Frobenius primes; the additional constraint here is the specific slope marker of the chosen torsion point and a nonzero valuation of the displayed principal element at the same place. No general exclusion of p²|2^n+3 follows.

## 5. CM strengthens the companion size to roughly √p, or p for inert p and split q

In fact every companion above satisfies the stronger uniform bound
      q ≥ (p^(1/4)−1)^2.
If p≡2 mod3 and q≡1 mod3, then q≥(√p−1)^2. If q≡2 mod3, then q≥√p (the weaker rounded inequality q≥√p−1 also suffices).

The marker field degree d in §4 is actually in {1,2,3,6}: the compositum of the x-coordinate field (degree 1,2, or3) and the square-root field (degree1 or2) has degree their least common multiple. Write Fr for the q-power Frobenius of the rational good reduction of E.

If q≡2 mod3, the cube map is bijective on F_q and the quadratic-character sum for x³+B vanishes, giving #E(F_q)=q+1. Its Frobenius satisfies Fr²=[−q]. From Fr^d Q=Q, if d is even we get (−q)^(d/2)≡1 modp; if d is odd we square and get (−q)^d≡1 modp. Thus one of (−q)^j≡1 holds with j∈{1,2,3}. Factorization implies p divides q+1, q−1, or q²−q+1. Each gives p≤q² for q>3, so q≥√p.

If q≡1 mod3, E has its full Z[ζ₃] CM over F_q and is ordinary. One can see the latter via the usual ordinary/supersingular CM reduction criterion, since q splits in the CM field and is a good prime. The rational Frobenius is a CM integer α∈Z[ζ₃] of complex absolute value √q. Indeed its ordinary endomorphism algebra is a quadratic imaginary field containing the CM field, so equal to it, and its endomorphism order already contains the maximal order. As Fr acts by α on p-torsion, the relation Fr^dQ=Q means α^d−1 kills the nonzero Q. If p splits, Q is nonzero on its chosen axis, which is a module over O_CM/π≅F_p; if p is inert it is nonzero in the one-dimensional O_CM/p≅F_(p²) module. Thus the image of α in the corresponding residue field is a root of unity of order j|d. Since p>7 and d≤6, it is a root of Φ_j and φ(j)≤2. Hence p divides the rational norm of Φ_j(α) in the split case, and p² divides it in the inert case. This norm is nonzero and ≤(√q+1)^(2φ(j))≤(√q+1)^4 by the product over complex unit roots. The claimed stronger size bounds follow. The preceding Hasse bounds are kept as an elementary alternative not using CM Frobenius classification.

This is a lower bound only. It supplies no upper bound placing q in a forbidden range, and no claim that q itself divides a different exponential row to depth two.
## 6. The nonzero actual Frobenius raises the uniform bound to roughly p

One can sharpen the preceding section using the actual nonzero translation, rather than the marker alone. Every companion q supplied by the theorem satisfies
      q ≥ (√p−1)^2,
and more precisely q≥p−1 for q≡2 mod3, and q≥(p−1)^2 for p≡2 mod3 and q≡1 mod3.

Indeed M/Q is Galois: the torsion is rationally stable, and conjugates of the actual p-division fiber over K=Q(√T) are either that fiber or its negative, whose coordinate fields agree. For a chosen prime of M above ℘|q, let g be its arithmetic Frobenius over Q and σ its restriction to L. Both steps are unramified at this q. If f is the residue degree of ℘ over q, σ has order f and g^f is precisely the relative Frobenius v∈V from the theorem. By construction v≠0, and in split p its chosen π-component is nonzero. The group elements g and g^f commute, so the known conjugation action on V gives
      χ_T(σ) ρ(σ)v = v.
Here χ_T(σ)=(T/q) is the quadratic character, and ρ(σ) on V is the reduction Frobenius Fr by good reduction. Thus Fr has nonzero eigenvector v with eigenvalue χ_T(σ)∈{±1}.

If q≡2 mod3, Fr²=[−q] as above; hence −q≡1 mod p, giving q≥p−1. If q≡1 mod3, Fr=α∈Z[ζ₃] as above, and the CM action on the relevant residue axis gives α≡χ_T(σ) modulo π for split p, or modulo p O_CM for inert p. The norm of α−χ_T(σ) is positive and ≤(√q+1)^2. In the split case it is divisible by p, in the inert case by p². These give q≥(√p−1)^2 or q≥(p−1)^2 respectively. In the split case with the chosen axis the congruence holds at that axis, not merely at some prime of the CM ring. This sharper bound is independent of λ and does not require counting any marker field degrees. For q≡1 mod3 an equivalent formulation is p | #E^(T)(F_q) with the actual nonzero translation on the corresponding axis (and p² | #E^(T)(F_q) in the inert p case), where E^(T) is the quadratic twist by T.

This is still only an outside-row companion restriction. Unlike a Chebotarev abundance claim, the q also satisfies the exact residue slope and valuation constraints of the displayed principal idele; unlike an owner count, no condition q²|2^m+3 is asserted.
