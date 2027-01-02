# Distinct twist characters: uniform actual CM-pair saturation and global rank-four same-kernel uniqueness

2 January 2027, 08:30 pass. Stronger profile-independent consequence of binary full primitive rational companions and CM rank arithmetic. No parity-kernel size threshold; in particular applies to all six colors of the actual +3 shifted-power family. It improves previous rank-four saturation/minimal-rank exponential-gap rigidity to uniform prime-to-six saturation and outright same-color uniqueness when twist characters are distinct. This remains a structural owner/cofactor restriction, not arbitrary squarefree infinitude.

## 1. Setup and character distinction

Retain arbitrary fixed binary sequence u_n=a b^n+c d^n=T y²>0 with b>d≥1, a>0,c≠0. Write n=6J+s, D=a b^s, C_0=c d^s, R=(b/d)^J, Z=y/d^(3J), so T Z²=D R^6+C_0. The two rational actual curves are
  E_1:y²=x³+D² C_0 T³,   Q_1=(D T R²,D T²Z),
  E_2:y²=x³+C_0² D T³,   Q_2=(C_0 T/R²,C_0 T² Z/R³).
Both points are primitive in their free rational Mordell–Weil groups for sufficiently large actual n by the audited theorem /agent_notes/2027-01-02-binary-two-rational-Mordell-companions-full-primitive-0800.md.

Let C=Q(ζ), ζ a primitive cube root, O=Z[ζ]. Choose sixth roots λ_1^6=D² C_0, λ_2^6=C_0² D, and put fixed F=C(λ_1,λ_2), finite Galois over Q (splitting field, since μ6⊂C), Kummer Galois over C with G=Gal(F/C), d_F=|G| dividing36 and with prime divisors only2,3. The isomorphism θ_i:E_i→E_T:y²=x³+T³ over F divides x,y by λ_i²,λ_i³; P_i=θ_i Q_i. By appropriate choices of the sixth roots these match the common pair used in the audited rank-four theorem /agent_notes/2027-01-02-binary-general-CM-pair-rank-four-saturation-multiplicity-0800.md; arbitrary remaining choices differ by CM units and do not alter the O-span or ranks. Put [u](x,y)=(u^(−2)x,u^(−3)y) for u in μ6, viewed as O-unit endomorphism. For σ∈G let t_i(σ)=σλ_i/λ_i∈μ6. Then
  σ θ_i=[t_i(σ)] θ_i,
  σ P_i=[t_i(σ)] P_i.
In particular σ acts O-linearly (it fixes C).

Our hypothesis is that t_1,t_2 are distinct characters on G, equivalent to λ_2/λ_1∉C. Since (λ_2/λ_1)^6=C_0/D, this is equivalent to C_0/D not a sixth power in C. This holds for EVERY color s of the genuine +3 case a=1,b=2,c=3,d=1, D=2^s,C_0=3: at the prime of C over3, v(C_0/D)=2, not a multiple of6. More generally any fixed ratio not a sixth power in C qualifies. If the characters coincide the argument below is not asserted (the homogeneous sextic case was treated with separate rank/height estimates).

The audited general CM rank result gives independence of the four vectors P1,[ζ]P1,P2,[ζ]P2, so in the free group M=E_T(F)/tors the actual O-module
  Λ=O P1 ⊕ O P2
is a free rank-two O-lattice. Let Λ_sat=(Λ⊗_Z Q)∩M denote its saturation (even when the ambient rank exceeds four). All representations below in tensor spaces are modulo torsion.

## 2. Uniform saturation index via character projection and rational trace

**Theorem.** For all sufficiently large genuine rows in every distinct-character color,
   Λ_sat ⊂ (1/(3 d_F)) Λ
inside Λ⊗Q. In particular its saturation quotient has exponent dividing 3d_F and order dividing (3d_F)^4; the only possible saturation primes are2 and3. This is uniform even when T is tiny or the actual squarepart enormous.

Take R∈Λ_sat and write it uniquely as R=r_1 P1+r_2 P2, r_i∈Q(ζ). Choose an integral representative R∈E_T(F) of its free class, without changing tensor equalities. Then the ordinary elliptic-curve trace over F/C of θ_i^(−1)R is an actual point of E_i(C). In the tensor space,
  Tr_(F/C)( θ_i^(−1) R )
    = θ_i^(−1) ∑_(σ∈G) [t_i(σ)^(−1)] σ R
    = d_F r_i Q_i.                                      (1)
The first equality follows directly from σθ_i=[t_i]θ_i (equivalently σθ_i^(−1)=θ_i^(−1)[t_i^(−1)]); the second uses σ fixing O scalars and the character orthogonality of the two distinct characters: sum of each nontrivial quotient character over G is zero. CM scalar trace is in the tensor space, whereas the left side is pointwise-integral as stated.

Write r_i=a_i+b_i ζ with a_i,b_i∈Q. Let W_i be the actual C-rational trace point in (1). Ordinary trace C/Q of W_i and of [ζ]W_i gives actual points of E_i(Q). In tensor their values are respectively
   d_F(2a_i−b_i) Q_i,
   d_F(−a_i−b_i) Q_i,
because Q_i rational and conjugation sends ζ↦ζ², ζ+ζ²=−1. Since Q_i is primitive in the rational free lattice, a rational scalar multiple of it which belongs to the free lattice must have integer scalar. Both displayed coefficients are therefore integers. Subtracting the second from the first gives 3d_F a_i integer, and minus the first minus twice the second gives 3d_F b_i integer. Hence r_i∈(1/(3d_F))O, proving the theorem. No degree/height lower bound or quotient rank assumption beyond four-vector independence and rational free primitivity was needed.

A consequence: for every prime p≥5 the four actual vectors are linearly independent in E_T(F)/pE_T(F) modulo torsion (saturation index prime-to-p). For all sufficiently large actual rows the normalized torsion over F is precisely full 2-torsion by previous bounded-degree Northcott/anti-invariance argument, so no p-primary torsion caveat at these p. In particular the actual pair does not acquire spurious divisibility even in a larger-rank ambient group.

## 3. Rank four: exact actual owner depth saturation for ALL good exterior primes, no height threshold

Suppose rank E_T(F)=4. Then Λ_sat=M and index I=[M:Λ] divides (3d_F)^4. At any rational p≥5 repeated in the literal u_n outside fixed abcd and F ramification, put e=floor(v_p(u_n)/2). The actual local computation in the audited general CM pair theorem gives both 2P_i exact formal log depth e at each F-place over p; their CM multiples do also. For a rational-over-F point R in the formal subgroup H, 2I R is an integral combination of the four doubled generators (eventual torsion exponent2). Since p∤I, its p-adic formal log has valuation≥e, so log R valuation≥e; depth e is already attained by 2P1. Thus the minimum formal log depth of the full rational Mordell–Weil group is exactly e at EVERY such actual p, regardless of owner height or T. At places where local completion equals the split/inert local CM field Q_p or Q_(p²), the log of 2P1 and its ζ-multiple spans the ideal p^e, giving exact formal closure index p^(f(e−1)), f=1 or2, as before. For larger residue degree assert the exact minimum log valuation only, not full p^e O_(F_v) closure.

The earlier rank-four basis criterion needed logT>(16/3+ε)h(X) and its depth result without basis needed p∤I with I potentially ≫n²/(logT)². The present character theorem removes every size threshold for good p≥5 in the distinct-character family, including +3. It does not assert the lattice is a full basis at 2 or3, and consequently does not claim the full doubled group reduces to torsion at every p when I>1 (the index can share residue-group prime factors even though p∤I).

## 4. Minimal CM rank four: at most ONE actual same-kernel row per color globally

Suppose T fixed arising from at least one sufficiently large row J in a distinct-character color and rank E_T(F)=4. Any other sufficiently large J' with same parity kernel T and same color (n=6J+s) would give an actual reciprocal point P_2'∈E_T(F) transforming by the SAME character t_2 under G. In M⊗Q the two CM lines P1,P2 span. Write P_2'=r_1 P1+r_2 P2. Character distinction immediately forces r_1=0 (use any σ with t1(σ)≠t2(σ), or the projector). Thus after undoing the fixed θ_2 isomorphism, the two genuine rational reciprocal points on the SAME rational E_2 satisfy Q_2'=r_2 Q_2 in tensor over C. Ordinary complex conjugation fixes both rational points and sends r_2→bar r_2, so (r_2−bar r_2)Q_2 is torsion. A nonzero CM scalar cannot kill a non-torsion point; thus r_2 is rational. Since BOTH original free rational points are primitive, r_2=±1. Therefore Q_2'=±Q_2+τ for rational torsion τ.

For large rows rational torsion is at most C2 (binary full primitive theorem). If τ nonzero, after normalizing to E_1:y²=x³+1 its x is one of ρ with ρ³=−1; the reciprocal normalized x tends to0 as J→∞. Torsion translate has x=ρ+3ρ²/(x−ρ)→−2ρ≠0. For J and J' both sufficiently large this is impossible (uniform constants, fixed color). Thus τ=O and x(Q_2')=x(Q_2), giving C_0/R'^2=C_0/R², hence J'=J. This proves complete uniqueness in the tail, any heights, for minimal CM rank4 parity kernels in a distinct-character color.

For higher rank, any two distinct actual same-T tail rows in the same color supply additional independent rational CM-line dimension within the same character t2 (and likewise in t1, by primitive original points and their large-x torsion correction; torsion translate tends to fixed root while target grows). Thus rank E_T(F)≥8 if there are two such rows. More generally additional rows contribute only within their respective characters, and the earlier analytic multiplicity remains available. These statements are exact cofactor restrictions, not assertions that rank4 occurs density-one or any actual squareowner disappears globally.