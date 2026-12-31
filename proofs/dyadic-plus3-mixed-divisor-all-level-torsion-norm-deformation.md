# All-level exact torsion norm of the actual mixed moment-divisor bank

31 December 2026. Extension of the first-owner-digit mixed-vector construction to arbitrary connected p-power levels. The mixed torsion Artin side has an explicit all-level formula in the actual formal logarithms and fixed specialized torsion derivatives. No claim of full higher-level cancellation is made: the remaining Artin pairings on the specialized units require a higher explicit reciprocity comparison. No generic square-owner exclusion.

Use the same actual points P_i at an exact h2 owner, integer moment-balanced stencil n_j,a_ji, and functions/divisors f_i,f_Q from the preceding theorem. Now take Q_k primitive connected ϖ^k-torsion, with ϖ the local CM prime element reducing to q₀-Frobenius as before, and set Q'_k=Q_k+S₀. Globally adjoining E[p^k], the relative division fields are for [p^k]. The exact exterior-vector cancellation remains valid at every k: if either Q section reduces to R_j, the target Σa_ji P_i−Q_k reduces to prime-to-p torsion and is locally divisible by p^k. At good places the same horizontal intersection multiplicities cancel; at bad places ratios are units and the actual P_i fields locally split, while all higher p-torsion division is unramified after adjoining E[p]. Thus the global identity (1) of the preceding theorem holds with [p^k]-Artin maps.

At a connected p-place work over the fixed unramified field F/C₀ containing point data, specialized torsion data and the opposite étale torsion as needed. Put L_k=F(E[ϖ^k]), ramification d_k=(q₀−1)q₀^(k−1), and let σ be arithmetic q₀-Frobenius of F/C₀. As before H_i=P_i−S_i are the actual formal points, now write their full logarithms ℓ_i∈p O_F. Let f_i⁰,f_Q⁰ be the specialized torsion-divisor functions. Define the scalars
   D_i=(D log f_i⁰)(O)−(D log f_i⁰)(S₀) ∈ O_F,
where D is the invariant derivation; regularity at both torsion points follows from the support T₀+two-torsion. Changing scalar normalization of a function does not affect these D_i.

The actual connected relative [p^k]-division conductor of each H_i is 2 q₀^(k−1). The ratio u_i=f_i(Q_k)/f_i(Q'_k) differs from u_i⁰=f_i⁰(Q_k)/f_i⁰(Q'_k) by a unit congruent 1 mod p: the horizontal sections agree modulo p and the eval neighborhoods avoid support. Since d_k>2 q₀^(k−1), the actual P_i Artin inputs can be replaced EXACTLY by u_i⁰ at every k. This uses the full existing conductor ladder, not just the first digit.

## 1. Norm along the primitive torsion layer

For j≥0 let f_{Q,j} be any rational function over F with divisor [ϖ^j]_* D_Q, where D_Q=−Σ n_j (R_j) is the original mixed principal divisor (the subscript j in f_{Q,j} here denotes the torsion layer, not a stencil label). Pushforward under an isogeny preserves principality via the norm; equivalently the degree and group sum are zero. The exact distribution relation is
  ∏_(R∈E[ϖ^j]) f_Q(Z+R) = C_j f_{Q,j}([ϖ^j]Z),
because the divisors on the two sides are the same isogeny pullback. Hence the primitive orbit norm of u_Q=f_Q(Q_k)/f_Q(Q'_k) is
    Norm_(L_k/F) u_Q = w_k/w_(k−1),
    w_j=f_{Q,j}(O)/f_{Q,j}(σ^j S₀).
Indeed subtract the product over E[ϖ^(k−1)] from the full product over E[ϖ^k], and on the prime-to-p eval point S₀ the equality [ϖ^j]S₀=σ^j S₀ is exact by reduction injectivity. All distribution constants cancel in the ratio.

The specialized divisor of f_{Q,j} is σ^j D_Q⁰, because its support points are
 [ϖ^j]R_a = σ^j R_a⁰ + [ϖ^j] (Σ_i [a_ai] H_i).
The formal shift has exact or greater depth j+1, with invariant logarithm ϖ^j Σ_i a_ai ℓ_i. Put w⁰=f_Q⁰(O)/f_Q⁰(S₀). A square-zero deformation calculation now gives the exact congruence
   w_j / σ^j w⁰ ≡ 1 + ϖ^j Σ_i ℓ_i σ^j D_i     mod p^(2j+2).       (1)

Proof of the congruence: work on the smooth elliptic scheme over the truncated base O_F/p^(2j+2). The ideal I=p^(j+1)/p^(2j+2) is square-zero. The lifted divisor sections differ by their invariant addition displacement in I, namely ϖ^j Σ a_ai ℓ_i (using exponential/logarithm, whose tangent term is identity modulo the square of this ideal). Normalize f_{Q,j}/σ^j f_Q⁰ by a constant to be 1 modulo p^(j+1), since the horizontal Cartier divisors there coincide and the reduced trivialization is constant on the proper elliptic curve. Its first-order additive variation in I has simple principal parts at σ^j R_a⁰ given by minus the divisor coefficient e_Q times the displacement. Here e_Q=−n_a, so these principal parts are exactly those of ϖ^j Σ_i ℓ_i D log(σ^j f_i⁰). Subtracting leaves a function with no poles and hence constant over the proper smooth elliptic scheme modulo p^(j+1). Equivalently, divide the additive term by p^(j+1) and compare simple poles on that truncated scheme; local equations differ by the square-zero displacement, so the first-order ratio is 1−eδ/z. This is the same Cartier-divisor proof as in the first-digit theorem but over a square-zero higher ideal, not merely the residue field. At the two regular eval sections constants cancel, and quadratic products vanish modulo p^(2j+2). This gives (1). All evaluated log derivatives are integral since support is disjoint from the eval torsion complements.

Using (1) for j=k and k−1, both sufficiently accurate modulo p^(2k), the linear terms have depths k+1 and k. Thus
 Norm_(L_k/F) u_Q ≡ (σ^k w⁰ / σ^(k−1) w⁰)
       · [1 + Σ_i ℓ_i(ϖ^k σ^k D_i − ϖ^(k−1) σ^(k−1) D_i)]
                                                      mod p^(2k).
Taking norm further to C₀, the pure torsion factor telescopes to 1, and all products of two linear depth-k terms vanish modulo p^(2k). Consequently
 Norm_(L_k/C₀) u_Q
   ≡ 1 + Tr_(F/C₀) Σ_i ℓ_i(ϖ^k σ^k D_i − ϖ^(k−1) σ^(k−1) D_i)
                                                      mod p^(2k). (2)
This is an explicit finite exact norm congruence, even though the original f_Q divisor is non-torsion.

## 2. Exact all-level connected torsion Artin coefficient

The [p^k]-preimage of Q_k lies in level 2k connected LT torsion. Arithmetic local reciprocity acts by the inverse of the norm unit modulo ϖ^(2k). The norm in (2) lies in 1+p^k O_C₀; writing it as 1+y, its inverse is 1−y modulo p^(2k). On a [p^k]-preimage R of Q_k, [1−y]R−R = [−y/p^k]Q_k. Thus in the translation label based on Q_k the exact coefficient is
  Art_(Q_k)(u_Q)
      = −p^(−k) Tr_(F/C₀) Σ_i ℓ_i(ϖ^k σ^k D_i − ϖ^(k−1) σ^(k−1) D_i)
                                                  mod p^k O_C₀. (3)
This expression is integral because ℓ_i has depth one. It includes both split and inert connected axes and any unramified residue extension.

At k=1 the first term disappears modulo p and the second gives +Tr(h_i D_i), exactly the direct first-digit cancellation already proved. At arbitrary levels the actual mixed vector relation therefore reduces, at the connected p-places, to the specialised torsion Artin images Art_(P_i)(u_i⁰) and the explicitly displayed linear-in-formal-logarithms expression (3). The opposite split axis contributes zero for the same reasons as before. This removes all nonlinear mixed divisor deformation from the torsion side at every k: only the pushforwards at levels k and k−1 survive, and their square-zero first-order terms suffice through precision p^(2k).

A full pointwise cancellation for k>1 would follow from the matching finite-level explicit Lubin–Tate reciprocity formula for the norm-distributed torsion units u_i⁰, with their precise ϖ^k,p^k and Frobenius normalizations. It is not asserted without that verification. The exact global relation with the explicit (3) is valid regardless. No arbitrary h2 owner has been excluded.