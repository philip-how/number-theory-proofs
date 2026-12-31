# Singular evaluation supports do not escape the all-level mixed-divisor cancellation

31 December 2026. Extension of the preceding three all-level moment-divisor notes. Removes their chosen disjointness of the specialised torsion support from the two eval basepoints. Even genuine mixed divisor points tending to O or the auxiliary torsion eval basepoint (singular degeneration) give the same local reciprocity cancellation, after regularizing the derivative. No square-owner exclusion.

Use all notation of the preceding moment-balanced mixed vector bank and its all-level norm/explicit reciprocity proofs, but now allow the prime-to-p torsion translate T₀ to be arbitrary (including O), and let Z₀=O, Z₁=S₀ be the two prime-to-p evaluation basepoints. Thus some specialized support R_a⁰=T₀+Σ[a_ai]S_i can equal either Z₀ or Z₁. The actual eval arguments are Q_k+Z₀,Q_k+Z₁, which are still disjoint from the prime-to-p specialized divisor support, and are assumed disjoint from the actual characteristic-zero non-torsion support as before. The global exterior-vector identity remains unchanged.

In the LT coordinate X with [ϖ](X)=ϖX+X^(q₀), write each specialised f_i⁰ near a basepoint Z as
   f_i⁰(Z⊕X)=X^(m_i,Z) a_i,Z(X),
with a_i,Z an analytic unit after scalar normalization. The LT coordinate is odd under negation (uniqueness of [−1], since [ϖ] is odd), and its invariant logarithm is odd too. Let
    D_i=(a_i,Z₀'/a_i,Z₀)(0) − (a_i,Z₁'/a_i,Z₁)(0).
This is the difference of REGULAR parts of the invariant logarithmic derivative after removing the simple pole m_i,Z /X: log'_F(X) is even with constant1, so its reciprocal has no linear term.

## 1. Actual input versus singular specialized input

At any connected p-place let ξ_k be the primitive LT torsion parameter, v_p=1/d_k with d_k=(q₀−1)q₀^(k−1). For each support point R_a reducing to Z, its displacement from R_a⁰=Z lies in pO_F (formal point with log Σ a_ai ℓ_i). In the local smooth chart the horizontal divisor ratio f_i/f_i⁰ factors by (X−r_a)/X with r_a∈pO_F and by an analytic unit congruent to a common scalar modulo p. Thus at ξ_k these factors differ from 1 by absolute valuation at least 1−1/d_k, and the regular ratio differs from its common scalar by p. The common scalar cancels between the two eval neighborhoods; after taking signed products the actual/specialized input quotient is in U^(d_k−1). Since d_k−1≥2 q₀^(k−1) for p>7, this is killed by the existing connected actual P_i conductor. The same conclusion held for nonsingular neighborhoods. Hence Art_(P_i)(u_i)=Art_(P_i)(u_i⁰) exactly also in the singular regime.

The specialized evaluation ratio has Laurent form g_i(X)=X^(m_i,Z₀−m_i,Z₁) a_i(X) with a_i regular unit and invariant logarithmic derivative at 0 equal to D_i. The monomial θ_k has zero connected actual Artin image: tame scalar a acts by [a]X=aX exactly in this LT coordinate (it commutes with the chosen [ϖ] series), and Art(a)=0 for its prime-to-p order residue unit, whereas the actual translation output is acted on by the same nontrivial tame scalar. Equivariance implies Art(θ_k)=0. Thus apply the generalized Hilbert formula from the preceding all-level proof to the regular unit a_i, removing also its base constant.

Its primitive invariant derivative sum remains
   Σ_(R exact k) 𝒟 log a_i(R)
          =ϖ^k σ^k D_i−ϖ^(k−1)σ^(k−1)D_i.             (1)
Indeed differentiate the distribution identity for the meromorphic g_i near X=0. On the left the R=O factor contributes pole m_i/X and regular constant D_i, all other factors regular at X=0 because nonzero p-primary torsion cannot equal the prime-to-p translated divisor support. The right side ϖ^j 𝒟log(σ^j g_i)([ϖ^j]X) has the same pole m_i/X and regular constant ϖ^j σ^j D_i, since [ϖ^j]X is odd with derivative ϖ^j (no quadratic term). Thus the sum over nonzero level-j torsion is ϖ^j σ^j D_i−D_i. Subtract j=k−1 to get (1) for g_i. Removing its monomial changes this sum by m_i Σ_R 1/(R log'_F(R)), which vanishes under pairing R↔−R and evenness of log'_F. Hence (1) holds for a_i as stated.

All correction estimates in the preceding explicit Hilbert proof apply to this integral constant-one a_i. We obtain the identical Art_(P_i) coefficient
 p^(−k) Tr_(F/C₀)[ℓ_i(ϖ^k σ^kD_i−ϖ^(k−1)σ^(k−1)D_i)] mod p^k.

## 2. Singular pushforward norm factors contribute only a uniformizer power

For f_Q use the same pushforward functions f_(Q,j) with shifts [ϖ^j]H_a of depth≥j+1, H_a=Σ[a_ai]H_i. Near Z=σ^j Z_b its local analytic factorization is, up to common vertical scalar,
 f_(Q,j)(Z⊕X)=∏_(a:R_a⁰=Z_b)(X−x_(j,a))^(e_a) · U_(j,Z)(X),
where e_a=−n_a and x_(j,a)=t([ϖ^j]H_a); U regular unit. The specialized σ^j f_Q⁰ has corresponding X^m factor and regular unit σ^j a_(Q,Z_b), since σ fixes the LT coordinate coefficients.

Work modulo p^(2j+2) with ideal p^(j+1) square-zero as in the prior all-level norm proof. The first additive variation of f_(Q,j)/σ^j f_Q⁰ has simple poles, after removing the common scalar; at the singular eval basepoint its pole is explicitly the first-order expansion of ∏(1−x_(j,a)/X)^e_a, and its regular value equals the regular-unit ratio variation at X=0. Subtracting the matching ∑ϖ^jℓ_i invariant logarithmic derivatives of σ^j f_i⁰ leaves a global constant exactly as before (Cartier-divisor pole residues match). Taking the difference of *regular parts* at the two eval basepoints therefore gives regular-unit ratio
   U_(j,σ^j Z₀)(0) / U_(j,σ^j Z₁)(0)
  ≡ σ^j w_reg · [1+ϖ^j Σ_i ℓ_i σ^j D_i] mod relative units 1+p^(2j+2),
where w_reg=a_(Q,Z₀)(0)/a_(Q,Z₁)(0).
All values in this congruence are regular units up to common scalar, so the square-zero computation is valid also when the full f_Q values vanish or have poles at specialized Z_b.

In the primitive torsion norm distribution quotient of levels k and k−1, every singular factor for H_a≠0 contributes the ratio x_(k,a)/x_(k−1,a) to its signed exponent (inverse if at Z₁). But by the EXACT LT polynomial,
    x_(k,a)/x_(k−1,a) = ϖ [1+x_(k−1,a)^(q₀−1)/ϖ]
                       ≡ϖ mod relative units 1+p^(2k),
since v_p(x_(k−1,a))≥k and (q₀−1)k−1≥2k. For a stationary support H_a=0, use a variable formal eval shift t near Z_b in the distribution identity, then take the limit t→0; the corresponding factors are [ϖ^k]t/[ϖ^(k−1)]t→ϖ. The full primitive product at t=0 is finite (eval arguments Q_k+Z_b never hit this prime-to-p stationary support), so this limit is legitimate. Thus all singular factors together give merely ϖ^(m_(Q,Z₀)−m_(Q,Z₁)) modulo relative units 1+p^(2k), regardless of whether some actual shifts are zero.

The norm formula of the preceding all-level deformation theorem now holds unchanged except for this uniformizer power and the replacement of ordinary D_i by regularized D_i. Its pure torsion leading-coefficient factor σ^k w_reg/σ^(k−1)w_reg telescopes under Norm_F/C₀. The uniformizer factor becomes ϖ to an integer power under that norm, and its Artin action on LT torsion is trivial (ϖ is a universal norm in the LT tower). The remaining unit part gives exactly
 Art_(Q_k)(u_Q)
  = −p^(−k) Tr Σ_i ℓ_i(ϖ^k σ^k D_i−ϖ^(k−1)σ^(k−1)D_i) mod p^k
by inverse-unit LT reciprocity, as before.

Thus the regularized Art_(P_i) formula and this torsion norm cancel identically on each connected local axis, at every level. Singular support at either eval basepoint, including exact stationary supports and arbitrarily deep accidental linear-combination contacts, supplies no extra Artin obstruction in this class. This proof uses no bound on the number of stencil points or their coefficient height beyond finiteness and the stated moment balances. No generic owner exclusion.