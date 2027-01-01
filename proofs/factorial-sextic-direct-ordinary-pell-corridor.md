# Direct ordinary factorial owner count at sextic rational anchors via a finite Pell bank

AI-assisted partial theorem, 1 January 2027. This is a genuine count of actual ordinary exterior contacts (therefore also actual prime-square divisors), needing no stationary or double-contact assumption. It is stronger in the specified narrow offsets than the earlier general cyclotomic resultant and sextic trace counts, but does not cover arbitrary factorial owners. It uses the standard cubic Jacobi/normalized sextic Gross–Koblitz and Hasse–Davenport identities, already derived in [the rational-anchor stationary-contact note](factorial-stationary-rational-anchor-general-shifts.md). The present argument uses only their first-power reduction, not the stationary lift. No priority claim.

The strengthened height budget in Section 6 removes the initial restriction on the target numerator and reaches the endpoint of the subpower window.

## Statement

Fix a nonzero rational shift c. Let p≡7 mod12 prime (so p≡1 mod6, p≡3 mod4), m=(p−1)/6, and let n=m+t (lower) or n=5m+t (upper), 0≤n<p. Assume a real ordinary contact
                         n! ≡ −c mod p
with p-unit c. Write x=1/6 lower or 5/6 upper, and
    Ψ_t(x)=∏_{i=1}^t(i−x) if t≥0, Ψ_−u(x)=∏_{i=0}^{u−1}(−x−i)^−1 for u≥1.
Take the reduced rational target R=A/B with B>0 from R=Ψ_t(x)/(−c) for lower, and reciprocal R=(−c)/Ψ_t(x) for upper. An optional sign in the upper rational target is immaterial in all conclusions.

Suppose p>|A|³. Then with an integer T≡1 mod3, M∈Z, 4p=T²+27M², there is k∈{0,1,...,4 B³} and a sign ± such that
                   B³ T² = k p ± A³,                              (1)
           (4B³−k)T²−27k M² = ±4 A³.                              (2)

The two exceptional endpoints are:
- k=0 only if B=1 and |A|³=T², hence |A| is a square; T then fixed up to sign.
- k=4B³ only if B=1 and |A|³=27 M²; M then fixed up to sign.

For fixed c,t, outside these two endpoints the number of possible p≤X is O_(c,t)(log X), not merely O_(c,t)(sqrt X). For any given R and p∈[X,2X], X>|A|³, the interior k∈(0,4B³) count has a uniform bound
      O_ε( B³ (|A|B)^ε (log(2X)+log B) )                          (3)
for every fixed ε>0, with absolute ε-dependent constant. No dependency on degree of a varying Pell field or its discriminant.

For the LOWER row and fixed nonzero integer c the ONLY possible exceptional (c,t) are:
  t=0, |c|=1 (k=0);
  t=−1, |c|=6 (k=0);
  t=−1, |c|=2 (k=4B³).
These are merely candidate exceptional families (requiring actual tame congruence), not assertion of infinitely many primes or square contacts.

Write L_X=log X/loglog X. In the lower window 1≤t≤(1/3−δ)L_X for any fixed δ>0 and fixed nonzero integer c, the TOTAL number of actual ordinary-contact pairs (p,t), X≤p≤2X, p≡7mod12, is X^{o(1)} in the precise sense O_{δ,c,η}(X^η) for every η>0. This includes actual unpaired square-owner pairs. No exceptional lower positive displacement can occur in this window.

In a lower negative window −C L_X≤t<0, any fixed C>0, excluding the finite exceptional (c,t) above, the corresponding total bound is O_{c,C,η}(X^{3C+η}) for each η>0 (only useful for C<1/3; power improvement on sqrtX when C<1/6). Upper rows exchange the height directions: negative displacements up to (1/3−δ)L_X give X^{o(1)} outside their finitely many possible endpoint-degenerate t for fixed c; positive displacements ≤C L_X give O(X^{3C+η}) outside endpoint-degenerate offsets. For fixed rational c rather than integer, same bounds after removing the finite endpoint-degenerate offsets. Fixed exceptional offsets, if present, cost O_{c,t}(sqrt X) by counting their free quadratic coordinate. All results are about the displayed log-scale windows at p≡7mod12 only, not all primes p or unrestricted p/n.

## Proof of (1)–(2): no stationarity required

We spell out normalization to avoid conflating with first wild digit. Write ω for the Teichmüller character, χ=ω^{-m}, ψ=χ², φ=χ³; ψ cubic and φ quadratic. Let J(ψ,ψ)=J be the cubic Jacobi sum with ordinary complex norm p, JbarJ=p. In the chosen p-adic embedding, Gross–Koblitz gives V³=J with V=Γ_p(1/3), so J is a unit and barJ has exact valuation1. J∈Z[ζ3] and J≡−1 mod3 by the exponent-sum argument from the cited note, hence its trace T≡1 mod3 and norm parametrization 4p=T²+27M² with M integer. Write U=Γ_p(1/6). Hasse–Davenport duplication and Gross–Koblitz (derived in the preceding pin) give U³=J²Q³ with Q²=−φ(−1). For p≡3mod4, φ(−1)=−1, so U⁶=J⁴ exactly.

Primary sources: Gross–Koblitz, Gauss sums and the p-adic Γ-function, Annals 109 (1979), 569–581, https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf; Evans–Greene, Hiroshima Math J 39 (2009), 217–235, formulas (1.2)–(1.5), https://mathweb.ucsd.edu/~revans/EG_Hiroshima.pdf. The exact signs and normalization are in the linked rational-anchor note. Morita reflection gives Γ_p(x)≡1/m_x! mod p for m_x=x(p−1), using Γ_p(−m_x)=1/m_x! and x≡−m_x modp. The physical factorial ratio n!/m_x!=Ψ_t(x−xp)≡Ψ_t(x) modp, so an actual ordinary n!≡−c implies Γ_p(x)≡Ψ_t(x)/(−c) modp. For upper reflect Γ_p(x) to Γ_p(1/6) with sign ±. This gives U≡±A/B modp. All these congruences involve only unit residues, no assumption of p² lifting, and p∤AB because c and physical factorials are p-units and denominator factors evaluate at nonzero residues.

At the chosen place J≡T modp since barJ divisible by p. Therefore U⁶=J⁴ gives A⁶≡B⁶ T⁴ modp. Factor the difference of squares:
     B³ T² ≡ ± A³ modp.
Thus (1) for some integer k. Both T²≤4p and |A|³<p imply 0≤k≤4B³: k negative would force B³T²<0 and k≥4B³+1 would exceed 4B³p. Substitute p=(T²+27M²)/4 to get (2).

If k=0, B³T²=±A³ ⇒ B=1 by gcd(A,B)=1, T²=|A|³. If k=4B³, 27 B³ M²=|A|³ ⇒ B=1. The respective fixed coordinate gives O(sqrtX) possible p≤X and no assumption about their primality. For lower integer c, R integral only at t=0 (|c|=1) or t=−1 (c divides6): positive t denominator has a power of6, negative t≤−2 denominator contains7 coprime to6^u, and division by integral c cannot cancel it. At t=0 |A|=1 gives k=0 only. At t=−1 |A|∈{1,2,3,6}; k=0 needs cube square, only 1; k=4B³ needs |A|³/27 square integer, only 3. This gives the three listed exceptional families. For arbitrary fixed rational c and either side there are only finitely many t with integral R because the product numerator/denominator grows and the factors di−j or di+j are coprime to d. The same is true for the reciprocal with numerator/denominator exchanged. Thus endpoint-degenerate offsets form a fixed finite set.

## Uniform interior Pell count

For each 1≤k≤4B³−1 set u=4B³−k>0. Multiply (2) by u, put Y=uT, D=27ku. Then
                   Y²−D M²=±4u A³ = N_±
with nonzero right side. D can grow; D≤O(B⁶), |N_±|≤16 B³|A|³. If D is square the two factors (Y−sqrtD M)(Y+sqrtD M)=N_± give O(τ(|N_±|)) integer pairs. If D not square, take d squarefree part of D, real quadratic field K=Q√d and α=Y+M√D, an algebraic integer. Its absolute norm equals |N_±|. Each principal ideal (α) has that exact norm, and there are at most τ(|N_±|) integral ideals of that norm in any quadratic field: locally at split rational q^a there are a+1 choices; at inert or ramified one or zero. This is uniform in the discriminant and does not assume unique element factorization.

For candidate p≤2X we have |T|≤2sqrt(2X), |M|≤2sqrt(2X/27), 0<u≤4B³. Consequently both embedding magnitudes of α are O(B³ sqrt X). Since norm is nonzero integer, both are also ≫ (B³ sqrt X)^−1. In a given principal ideal, generators differ by a maximal-order unit. Real quadratic units have rank1, with positive fundamental absolute value at least (1+sqrt5)/2: for any algebraic unit with embedding absolute v>1, norm±1, its integer trace in absolute value is v+v^−1≥3 or v−v^−1≥1. Thus log-unit step bounded below by an absolute positive constant. The finite logarithmic interval for absolute embeddings counts O(log(2X)+log B) generators per ideal (including the factor two signs). The same count bounds those generators lying in the specific integer sublattice Y+M√D; no assertion all generators are valid. Hence at most O(τ(|N_±|)(log X+log B)) pairs T,M for each k,sign uniformly. Conversely each pair determines at most one p via norm; actual constraints can only remove pairs.

Use standard divisor bound τ(n)≪_δ n^δ in |N_±|≤16(|A|B)³, and sum over <4B³ interior k and both signs. This proves (3). When c,t fixed, all interior k and N fixed for all sufficiently large p (p>|A|³) and we may apply the same argument on the whole range p≤X directly, giving O_(c,t)(log X), not just the dyadic sum.

## Moving offsets

For lower t≥0, B≤C_c 6^t and |A|≤C_c∏_(i=1)^t(6i−1). Thus log B=O_c(t+1), log|A|≤(1+o(1))t log(t+2)+O_c(1). Uniformly 1≤t≤(1/3−δ)L_X, |A|³≤X^{1−3δ+o(1)}<X and B=X^{o(1)}. For each fixed η choose ε sufficiently small in (3); summing over O(L_X)=X^{o(1)} offsets gives X^{o(1)} total. For lower integer c, B>1 at positive t, so no endpoint exception at all. For rational c remove its fixed finite degeneracy set. Lower negative t reverses height: |A|=X^{o(1)} and B≤X^{C+o(1)} for u≤C L_X, so (3) summed gives X^{3C+o(1)}, in the stated quantified sense. Upper uses inverse target and x=5/6 product, with the same height directions exchanged. Fixed exceptional t, if present, cost only O(sqrtX) from their one fixed coordinate.

This proof applies directly to a lone genuine exterior p² owner because it assumes just ordinary congruence. It narrows the actual square owner inventory near sextic rational heights to subpower in one side of the growing displacement window (for p≡7mod12 and outside the explicit exceptional rows), but does not exclude the generic owner outside these windows. No fixed-shift squarefree infinitude conclusion.


## 6. Exterior Pell signs extend the height budget

This extension uses the same congruence without the size restriction on the numerator. Keep all notations R=A/B reduced with B>0, A≠0, p≡7mod12, X≤p≤2X, actual n!≡−c modp at the lower or upper sextic row, and H=max(2,|A|,B). This extends the narrow direct actual ordinary owner count beyond |A|³<p. No stationarity premise and no generic factorial closure.

The congruence B³ T²≡±A³ modp always holds by U⁶=J⁴ and unit residue, independently of the height of A. Thus integer k determined by B³T²=kp±A³ obeys
   −|A|³/X ≤ k ≤ 4B³+|A|³/X.
The equations (1)–(2) above are unchanged. The two endpoint degeneracies k=0 or 4B³ have exactly the classification above, without any height restriction.

For every other integer k put u=4B³−k≠0, D=27ku≠0, Y=uT, N_±=±4uA³. The exact integer equation is
                  Y²−D M²=N_±.
There are O(1+B³+|A|³/X) possible k. We have |k|,|u|≪H³, |N_±|≪H⁶ and |D|≪H⁶, all uniform. For each k,sign:

1. If D>0 nonsquare, the previous real quadratic ideal-norm argument applies verbatim: α=Y+M√D integral, embeddings bounded by O(H³√X), absolute norm |N_±|, so ≤τ(|N_±|) possible ideals and O(log(X+H)) generators per ideal, uniformly using log-unit step ≥log φ. This does not require u>0 or k in a narrower range (D>0 actually implies the old interior sign).

2. If D>0 square, factor integer difference of squares, at most O(τ(|N_±|)) pairs.

3. If D<0, α=Y+M√D is integral in the corresponding imaginary quadratic field; norm Y²+|D|M²=N_±. If N_±<0 no pair; otherwise the same integral-ideal norm count ≤τ(N_±) applies (local quadratic ideal choices independent of signature) and at most six unit multiples yield generators per principal ideal. Thus O(τ(|N_±|)) pairs, without even a log factor.

Each possible pair T,M determines at most one p=(T²+27M²)/4. Consequently, for every fixed ε>0 the nondegenerate actual contact count per displacement and c is at most
  O_ε((1+B³+|A|³/X) H^ε log(X+H)),
by τ(N)≪_ε H^ε since |N|≪H⁶ (apply usual divisor bound with a smaller exponent). This includes all signs of k and u, and does not claim every candidate is real/primality-valid.

Moving lower positive offsets 1≤t≤C L_X, L_X=log X/loglog X, fixed C>0, have B=X^o(1), |A|≤X^(C+o(1)), H≤X^(C+o(1)). Thus summing O(L_X) offsets, the nondegenerate count is
  O_(c,C,η)(X^(max(0,3C−1)+η)) for every fixed η>0.
For fixed nonzero integer c at lower positive offsets B>1 always, so no degeneracy at all. Hence the subpower direct ordinary statement now reaches C=1/3 inclusively, is stronger than sqrtX until C<1/2, and gives a density-saving count for C<2/3. For fixed rational c remove its finite endpoint-degenerate t; upper exchanges offset direction and removes its finite degeneracies. For lower negative t magnitude ≤C L_X, |A|=X^o(1), B≤X^(C+o(1)), giving unchanged O(X^(3C+η)) count outside fixed degenerate offsets.

This is a direct upper bound for a sector of genuine ordinary and repeated owners; unrestricted p and n remain open.
