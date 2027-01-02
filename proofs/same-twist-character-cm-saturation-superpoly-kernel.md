# Same-character CM pair: rational rank-two saturation bound and density-one high-owner exact log depth

2 January 2027, 08:30 pass. Completes the character-saturation dichotomy of the [distinct-character companion theorem](distinct-twist-characters-uniform-cm-pair-saturation.md). Uses the new superpolynomial fixed-shift parity-kernel theorem as a named input to improve the actual high-owner local saturation threshold in the formerly uncontrolled same-character split case. No arbitrary squareowner exclusion.

## 1. Setting and reduction from equal characters to a rational pair up to degree3

Retain fixed binary sequence and actual points Q_1,Q_2 on rational curves
  E_1:y²=x³+B_1T³, B_1=D² C_0,
  E_2:y²=x³+B_2T³, B_2=C_0²D,
with n=6J+s, D,C_0 fixed in a color, B_i nonzero. As in distinct-character proof, fixed C=Q(ζ_3), O=Z[ζ_3], F=C(λ_1,λ_2) Kummer with λ_i^6=B_i, d_F=[F:C]|36, θ_i scales to E_T:y²=x³+T³ by λ_i. Actual common points P_i=θ_i Q_i, free pair Λ=O P1⊕O P2 in M=E_T(F)/tors, independent by previous Gram theorem. Write Λ_sat for saturation in its rational four-dimensional span (ambient rank may exceed4).

Suppose SAME characters: ρ=λ_2/λ_1∈C. Its sixth power B_2/B_1=C_0/D is rational. Then ρ/overlineρ∈μ6. If this ratio lies in μ3, choose u∈μ6 with u²=ρ/overlineρ, so ρ/u∈Q. If not, divide ρ by sqrt(−3), whose conjugation ratio is −1, and repeat. Thus exactly one of
  ρ=q u,   or   ρ=q u sqrt(−3),      q∈Q×, u∈μ6
holds (up to choices of q,u). In the first case E_2 is the rational sixth-power scaling q of E_1; define rational R_2 by scaling Q_2 down by q. Then ψ=θ_1^(−1)θ_2 maps Q_2=[u]R_2 using the convention [u](x,y)=(u^−2 x,u^−3 y); fixed unit factor is immaterial.

In the second case B_2=q^6(−27) B_1. Scale Q_2 rationally down by q to E_{−27B_1T³}. Apply the rational dual degree-three isogeny to E_1 to obtain R_2∈E_1(Q). For precision, the usual forward isogeny from y²=x³+A to y²=x³−27A is
  (x,y)↦((x³+4A)/x², y(x³−8A)/x³).
Over C the map η from target to original scaling by sqrt(−3) composes with this forward isogeny to [sqrt(−3)] (degree3, tangent derivative sqrt(−3) on formal parameter; equivalently directly check the CM formula). Thus the dual isogeny is [−sqrt(−3)]∘η. Consequently R_2=[−sqrt(−3) u^(−1)] ψ Q_2, up to an irrelevant fixed CM unit if root choices change. The factor has norm3, a unit locally at every p≥5.

In both cases, θ_1^(−1)Λ localized at any rational p≥5 equals the O-localized span of the TWO rational points Q_1,R_2 on E_1. These rational points are independent over Q (since their O-pair span is independent), and have canonical heights O_fixed(n) (degree-three isogeny multiplies canonical height by3, scaling preserves). Let L_Q=Z Q_1+Z R_2 in the rational free Mordell–Weil lattice E_1(Q)/tors and L_Q,sat its saturation in the two-dimensional real/rational span. Write I_Q its index.

For every non-torsion rational point P on E_1,
  hat h(P)≥(1/8)log T−O_fixed(1):
at every rational q|T outside fixed 6B_1, model has coefficient valuation3 and type I0* with component exponent2, so [2]P nonsingular reduction, x(2P)/T denominator divisible by q. Sum q and use fixed-curve height comparison then divide by4. Combine with uniform bounded-degree Northcott height floor to get min positive height ≫_fixed1+logT. The two-vector subgroup L_Q has Euclidean covolume≤C n by Hadamard (heights O(n)), while its saturation covolume≫1+logT by Minkowski shortest-vector ball. Thus
  I_Q≪_fixed n/(1+log T).                                (1)
This does not require rational rank exactly two; only the saturation in this two-dimensional span is used.

## 2. Saturation primes outside 2,3 must divide the rational rank-two index

Take R'∈Λ_sat. In tensor, θ_1^(−1)R' is G-invariant because both generators transform by the same character t_1 and θ_1 scaling removes it. Thus trace over F/C shows d_F θ_1^(−1)R' is represented by an actual point of E_1(C). Since d_F is a p-unit for p≥5, θ_1^(−1)R' lies in the C-rational free lattice localized at p. Every W∈E_1(C) satisfies
  W+bar W ∈ E_1(Q),      ζ W+barζ bar W ∈ E_1(Q)
modulo torsion. Solving gives 3W in O·E_1(Q) in the tensor lattice (indeed ζ²(W+bar W)−(ζ W+ζ²bar W)=(ζ²−ζ)W, multiply by its conjugate to get 3W up to sign). Hence at p≥5 the C-rational free lattice equals the O-span of the rational free lattice after localization. This O-extension is faithful: if rational points P,Q satisfy P+ζ Q torsion, complex conjugation and subtraction gives (ζ−ζ²)Q torsion, impossible for non-torsion Q, hence both free classes zero.

Moreover θ_1^(−1)R' lies in the Q(ζ)-span of Q_1,R_2. In the faithful decomposition into rational and ζ-rational parts, both rational coordinate vectors are in the Q-span of Q_1,R_2. Thus this localized point belongs to the O-extension of L_Q,sat. The localized actual Λ is exactly the O-extension of L_Q (the fixed scale/isogeny factors in §1 are p-units). It follows that the p-primary saturation quotient Λ_sat/Λ is annihilated by the p-primary part of I_Q, for every p≥5. In particular
  p≥5 and p divides [Λ_sat:Λ] ==> p | I_Q, hence p≪n/(1+log T). (2)
The assertion is about actual O-pair index, not its possibly much larger ambient rank.

For distinct characters the companion theorem gives the stronger saturation exponent dividing 3d_F, with no p-primary part for p≥5. Thus (2) is a unified upper bound on possible saturation primes of either character type on every literal row, and no factorization assumption on T or erased part is involved.

## 3. Actual local owner-depth consequence and superpolynomial parity kernels

If rank E_T(F)=4, Λ_sat coincides with the full free group M. At any actual repeated p≥5 outside fixed abcd and F ramification, h=v_p(u_n), e=floor(h/2), each doubled actual P_i and its CM companion has p-formal log exact depth e, as in the audited general CM pair. When p∤[Λ_sat:Λ], any global F-point in its local formal subgroup has log valuation≥e by multiplying it by 2[Λ_sat:Λ] (eventual F-torsion exponent2); equality is attained by 2P1. Hence the minimum rational formal-log depth is exactly e. At places with completion equal to the local CM field Q_p or Q_(p²), the O-span of 2P1 fills the ideal p^e and the exact local index is p^(f(e−1)), f=1 or2. No such full ideal statement is made in higher residue degree.

From (2), in the same-character case all actual repeated good p>C_fixed n/(1+logT) enjoy this exact depth at rank4. In the distinct-character case the previous theorem covers all good p≥5 without a threshold. For homogeneous sixth-power shifts same-character rank4 is the familiar rational rank-two situation, but the argument also covers the negative -27 sixth-power ratio and all fixed binary coefficients.

For the fixed-shift special case d=1, a=1, invoke the now published formalized-smooth-supply result [fixed-shift kernel result](fixed-shift-squarefree-kernel-superpolynomial-formalized-smooth-supply.md): for every fixed A>0, actual T>n^A on relative density one of integer exponents and of prime exponents. Hence for any fixed ε>0, on such density-one sets choose A sufficiently large (C_fixed/A<ε), so every actual owner p>ε n/log n has exact formal log depth e at minimal CM rank4, even if split and in same-character case. By a standard diagonal selection there is an unbounded sufficiently slowly growing F(n) for which this holds above n/(F(n)log n) on relative density one of each exponent family. The threshold improves the raw rank-four index order n²/(logT)² to n/(1+logT) for ALL splitting types, and then uses the actual superpolynomial parity-kernel bound. These are exact local saturation statements conditional on rank4 at each counted row, not proof of rank4 density nor exclusion of the owners. No unrestricted fixed-shift squarefree conclusion.