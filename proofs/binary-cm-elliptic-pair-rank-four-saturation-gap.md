# General binary exponential CM pair: rank four, basis saturation, owner transfer and O(rank²) parity-kernel multiplicity

2 January 2027. Extends the homogeneous real sextic result to every fixed binary exponential sequence, including fixed signed shifted powers (d=1), any base ratio, any common factors in bases or coefficients. Uses a fixed CM-containing number field and exact complex analytic log blocks. No new unconditional arbitrary squareowner exclusion.

## 1. Common fixed CM normalization and rank/height facts

Fix integers b>d≥1, a>0,c≠0 and literal positive rows u_n=a b^n+c d^n=T y² (T positive squarefree). Write n=6J+s, 0≤s<6, D=a b^s, C=c d^s, R=(b/d)^J, Z=y/d^(3J); then T Z²=D R^6+C. Choose once for this color a complex algebraic number γ with γ³=sqrt(D)/sqrt(C), where sqrt(D)>0 and one sign of sqrt(C) is fixed. Set
  X=γ R,  Y=sqrt(T) Z/sqrt(C).
Then Y²=X^6+1 and Y/X³→1 (indeed ratio sqrt(T)Z/(sqrt(D)R³) is positive real tending1). Let F be a fixed finite number field containing γ, square roots of D,C, and a primitive cube root of unity ζ. One F containing all six color choices suffices.

On the single curve E_T:y²=x³+T³ over F take two actual points
  P1=(T X², T² Z/sqrt(C)),
  P2=(T X^(−2), T² Z/(sqrt(C) X³)).
Over F(sqrt T) their normalized E:y²=x³+1 points are A_X=(X²,Y) and B_X=(X^(−2),Y/X³). The rational companions in the companion proof are carried to these by fixed color isomorphisms: original curve D² C T³ scaled by λ_1=sqrt(D)/γ with λ_1²=D/γ², λ_1³=D sqrt(C); reciprocal curve C² D T³ scaled by λ_2=sqrt(C)γ with λ_2²=Cγ², λ_2³=C sqrt(D). The x,y divisions by λ_i²,λ_i³ give exactly P1,P2 above.

Write [ζ](x,y)=(ζ x,y), a degree-one CM automorphism defined over F, acting on the invariant differential by multiplication by ζ. The FOUR actual points P1,[ζ]P1,P2,[ζ]P2 lie in E_T(F). Put b0=b/gcd(b,d), d0=d/gcd(b,d), h0=h(X)=J log b0+O_fixed(1) (multiplicative height comparison with fixed γ). Fixed-curve canonical height comparison on E gives both P_i height h0+O(1).

Their canonical Gram matrix is asymptotically block diagonal with blocks
   h0 [[1,−1/2],[-1/2,1]] + O(1)
and all off-block entries O(1). Within each block this follows exactly from [ζ]²+[ζ]+1=0 and invariant canonical height under degree-one CM. For cross entries, direct rational addition on E gives
  x(A_X+B_X)=−X(2X²+3X+2)/((X+1)²(X²+1)).
This map has degree4 and no cancellation. For [ζ]B_X the addition gives, before cancellation,
  x(A_X+[ζ] B_X) = X(−2X^6+ζ X^5+2X³+ζ²X−2)/(X^4−ζ)².
To check degree4, the pre-X²-cancel numerator was (X^6+1)(1−X³)²−(X^4+ζ)(X^4−ζ)². At the four roots of X^4=ζ there are two with X^6=−1 (one simple common factor each), one with X³=1 (double common factor), and one with X³=−1 (nonzero numerator). Hence precisely four denominator degrees cancel, leaving degree4. No common root at X=0 or infinity after these cancellations. The same for ζ² by conjugating coefficients. Every such x-map has height 4h0+O(1), hence height of the corresponding sum is 2h0+O(1) and each cross pairing O(1). The remaining cross pairings follow by CM invariance. The Gram eigenvalues lie between h0/2−O(1) and 3h0/2+O(1). In particular the four actual points are independent for all large J, EVERY literal row, so E_T(F) has rank at least4.

Uniform canonical height floor for any non-torsion E_T(F) point P: normalize to E over F(sqrt T), degree ≤2[F:Q] absolute, so Northcott yields a uniform positive minimum canonical height. More strongly
  hat h(P)≥(1/8)log T−O_F(1).
At every rational q|T outside 2,3 and the fixed ramification primes of F, at each F-prime over q the local model is minimal I0* with component exponent2. Thus [2]P in E0, normalized rational-over-F coordinate x(2P)/T has valuation ≤−1 (x unit if nonsingular affine, negative if formal). Sum denominator height over all places above such q, with local-degree weights, gives at least logq; sum q gives logT−O_F(1). Fixed E height comparison and /4 give the claimed floor. Thus min nonzero height ≫_F1+logT.

The rank d_T=rank_Z E_T(F) has uniform upper bound O_F(1+ω(T)): since F contains ζ, all 2-torsion is F-rational (roots −T,−ζ T,−ζ² T). Full 2-descent injects E_T(F)/2E_T(F) into two squareclass coordinates in F^×/F^{×²}, restricted to even valuations outside primes over 6T by good-reduction unramified Kummer condition. At most O_F(1+ω(T)) variable valuation parity coordinates; fixed F unit group and class-group 2-torsion dimension supply bounded kernel. Hence this rank bound, independent of the erased part.

Finally, for sufficiently large genuine J the torsion of E_T(F) is exactly full E_T[2]. Under the normalization to fixed E, all torsion points have degree ≤2[F:Q] and canonical height0, so they belong to a fixed finite set by Northcott. If sqrt T∉F, any such normalized point outside E[2] arising from F-rational twisted torsion is negated by the quadratic involution, is not in E(F), and generates the specific quadratic field F(sqrt T) over F. Finitely many normalized torsion points give finitely many quadratic extensions. Each prescribed F(sqrt T) corresponds to only finitely many rational squarefree positive T (any ratio of two such rational squareclasses is a square in F, giving a quadratic subfield of fixed F; finitely many). Also sqrt T∈F allows finitely many T. Every fixed parity kernel T occurs at finitely many actual rows by Siegel on the rational S-integral original companion (coordinates have denominators on fixed d-prime support, x distinct). Thus all exceptional T disappear eventually and the only torsion is E_T[2].

## 2. Rank-four actual basis criterion and genuine owner-depth transfer

If d_T=4, let I be the lattice index of the four actual vectors in the free Mordell–Weil group. Their Gram determinant square root is ≍h0², while Minkowski in dimension4 and the shortest-vector norm floor above give full covolume ≫(1+logT)². Therefore
  I≪_F (h0/(1+logT))² ≪_F J².                            (1)
There is a stronger basis result if logT≥(16/3+ε)h0 for any fixed ε>0. In each real two-dimensional CM coefficient plane, Z[ζ] is the hexagonal lattice of equilateral unit triangles. Its covering radius squared is1/3 (each triangle lies within radius1/sqrt3 of its nearest vertex). Therefore any nonzero coset in a proper full-rank overlattice of the pair O-module can be represented by complex coefficients z_1,z_2 with |z_i|²≤1/3, after subtracting integer CM combinations. The Gram estimate gives its canonical height
  ≤ h0(|z_1|²+|z_2|²)+O(1)≤(2/3)h0+O(1).
This contradicts min height logT/8−O_F(1) under the stated threshold. Hence I=1 and the four actual points form a free Z-basis (pair O-basis). For coprime b,d, h0∼(n/6)log b, log u_n∼n log b, so sufficient threshold is T≥u_n^(8/9+ε') with any positive fixed margin. For noncoprime bases the h0 threshold is the precise form.

Let p≥5 be an actual repeated rational prime of u_n, outside the fixed primes dividing abcd and denominators of γ, and unramified in F. Put h=v_p(u_n)≥2, e=floor(h/2). At each F-prime over p, X and fixed constants are units; x-coordinate of each P_i has valuation0 if h even or1 if odd, y-coordinate has valuation e if even or e+2 if odd, coefficient T³ valuation0 or3 respectively. The duplication formula gives v_p x(2P_i)=−2e exactly. CM images preserve this depth. Thus all four doubled generators lie in the local formal subgroup H with exact t-depth e. For any F-rational R in H, express 2I R as integer combination of those four doubled generators (torsion order2 killed); via formal log this gives v_p(log R)≥max(1,e−v_p I). The minimum formal-log valuation of global rational points in H is at most e, attained by 2P1. Hence it is EXACTLY e when p∤I, in particular all sufficiently high p by (1). This asserts exact depth, not that the rational log closure fills all of p^e O_(F_v) when residue degree is larger. At places whose completion equals the split/inert local CM field Q_p or Q_(p²), the log of 2P1 and its ζ-multiple spans the appropriate ideal over Z_p and gives exact full local index p^(f(e−1)), f=1 or2.

If I=1, every doubled global point has log depth≥e in H, since the four basis doubles do and rational torsion is killed by2. In particular a later actual row with the same T and same fixed color must inherit all such repeated prime depths: its P_i' has doubled formal depth e'=floor(v_p(u_n')/2) when e'≥1, and has integral doubled x if e'=0 by the same duplication formula. Thus its repeated depth e'≥e, and since T is the same this gives full original rational p^h|u_n'. For q outside coefficients this yields actual congruence (b/d)^(n'−n)≡1 mod p^h in the binary sequence (subtract equations after unit multiplying). This is a true cross-row owner transfer on same parity-kernel basis rows, not an arbitrary-owner exclusion.

## 3. All-base dyadic multiplicity O(rank²) by complex two-block series peeling

Fix T and color s. For actual J in [L,2L], write d_T=d and claim
  #such J ≪_(fixed data) d²,
thus O_A((log L/loglog L)^2) for T≤L^A. If d≥sqrt L the bound is trivial, otherwise partition into O(d) intervals of length H≤κ L/(d+1) with small fixed κ>0 (depending on base ratio). Suppose one interval has M=floor(d/4)+1 distinct actual J_i, so 4M>d actual vectors. A nonzero relation modulo torsion among them has integer coefficients bounded by L0=exp(O_F(d log L)), by the bounded-degree Northcott shortest-vector floor and Minkowski maximal-minor lattice relation as in prior audited multiplicity. This is uniform in T and log L0=o(L) since d<sqrt L.

Use the complex logarithm on fixed E_1 complex torus with differential dx/(2y). The local log displacement of A_X from O and B_X from S=(0,1) is, for |X| large and branch Y/X³→1, the exact convergent series
  η1(X)=−∑_(j≥0) C_j X^(−6j−1)/(6j+1),
  η2(X)= ∑_(j≥0) C_j X^(−6j−2)/(6j+2),
  C_j=(−1)^j binom(2j,j)/4^j.
These follow from the analytic integrals −∫_0^(1/X)(1+t^6)^(−1/2)dt and (1/2)∫_0^(X^(−2))(1+t³)^(−1/2)dt, valid on the small complex disks. CM action multiplies displacement by ζ; S=(0,1) itself is fixed by [ζ]. Applying the complex log to the relation gives a torsion constant in fixed E[6] plus
  ∑_i (a_i+ζ a_i')η1(X_i)+(b_i+ζ b_i')η2(X_i)
where integer coefficients bounded L0. This displacement is o(1) since |X_i|=|γ|(b/d)^(J_i) and log L0=o(L). The finite torsion constants in the torus are uniformly separated from zero, so the constant must vanish and the displacement is exactly zero as a complex number for large L. The same conclusion would hold using bounded-degree finite normalized torsion if exceptional small kernels retained.

Let A_i=a_i+ζ a_i', B_i=b_i+ζ b_i' in Z[ζ]. Order terms in the relation by exponents p=1,2,7,8,... . The corresponding inner block is ∑_i A_i X_i^(−p) or ∑_i B_i X_i^(−p). If nonzero, clear b^(p J_max), factor d^(p J_min), then the remaining value is a nonzero Eisenstein integer of modulus≥1 (imaginary quadratic norm is a positive integer). Hence the inner magnitude has lower
  |γ|^(−p) (d/b)^(p J_min) b^(−p (J_max−J_min)).
After its scalar C_j/(6j+1 or6j+2), magnitude bounded below by a constant times M^(−2) times this expression for j<M, because central binomial coefficient divided by 4^j is≥1/(2j+1). The entire later-block tail has upper ≪M L0 |X_min|^(−p−1), using geometric exponent spacing and |C_j|≤1. Therefore tail/lower ≪ M³ L0 |γ|^(−1) (d/b)^J_min b^(pH). For all first M blocks of either type, p≤6M+2≤6(d+1)+2. Choose κ small enough depending on log(b/d)/log b so pH≤ L log(b/d)/(2log b). Then the ratio→0 uniformly since log L0=o(L). Inductively each of the first M blocks of EACH type must vanish exactly; otherwise a next nonzero block dominates its tail, contradiction.

Cancel γ^(−p). The resulting systems are
  ∑_i A_i (d/b)^J_i ((d/b)^(6J_i))^j=0,
  ∑_i B_i (d/b)^(2J_i) ((d/b)^(6J_i))^j=0,
j=0,...,M−1. Vandermonde on the distinct (d/b)^(6J_i) gives A_i=B_i=0, hence every integer coefficient zero because ζ is nonreal. Contradiction. Thus at most floor(d/4) rows in each short window and O(d²) over [L,2L]. This works for noncoprime b,d because factoring d^(p J_min) from the integer numerator is always valid. No owner-profile assumptions; it bounds multiplicity of a fixed parity kernel only.

## 4. Minimal CM rank four: exponential gap, even arbitrary binary recurrence

Assume d_T=4. Let actual later J' with same T,color, J<J'≤exp(λJ), fixed λ<2 log(b/d). Write X'=γ(b/d)^(J'). Express via the free-lattice index I of the four earlier actual vectors,
  I P2' = a P1+a'[ζ]P1+b_1 P2+b_1'[ζ]P2+τ
with integral coefficients and torsion τ. Gram eigenvalue bound gives each coefficient ≪I sqrt(J'/J), since hhat(P2')≈J' log b0, hhat earlier Gram≈J log b0. From (1), I≪J², so every coefficient is o(|X|). Normalize and apply the complex log; compare finite torsion constants, as all displacements have size o(1). With A=a+ζ a', B=b_1+ζ b_1', the identity of small complex displacements becomes
   I η2(X')=A η1(X)+B η2(X).
Near the two limits, η1(X)=−X^(−1)+O(|X|^(−7)), η2(X)=X^(−2)/2+O(|X|^(−8)). If A≠0, |A|≥1, so |A η1(X)|≥(1+o(1))/|X|, whereas both |B η2(X)| and |I η2(X')| are o(1/|X|). Contradiction. Thus A=0, i.e. a=a'=0. It follows P2' and P2 lie in the same rational CM line modulo torsion.

Transport to their SAME rational reciprocal twist by the fixed isomorphism of §1, obtaining rational Q2,Q2'. We have [I]Q2'=b_1 Q2+b_1'[ζ]Q2+τ' modulo torsion. Apply complex conjugation on the rational curve; Q2,Q2' fixed, [ζ] becomes [ζ²], and τ' conjugate remains torsion. Subtract. If b_1'≠0, the nonzero isogeny b_1'([ζ]−[ζ²]) maps non-torsion Q2 to torsion, impossible. Hence b_1'=0, and these rational points lie in the same one-dimensional Q-line modulo torsion. By full free primitive result of the binary companion theorem, Q2'=±Q2+τ_rational. Eventually rational torsion is trivial or C2. If nontrivial τ_rational, on E_1 its x-coordinate ρ has ρ³=−1 and the normalized torsion addition x(B_X+τ)=ρ+3ρ²/(X^(−2)−ρ) tends to −2ρ≠0. The actual B_X' x tends to0, contradiction. Otherwise x same gives X'^(−2)=X^(−2) and J'=J, contradiction. Thus minimal CM rank4 parity kernels have successive occurrence gap J'>exp(λ J), uniformly across T. As in the rank-two real case this gives global multiplicity O(log*L+1) up to L per T,color. In any greater rank the argument proves a later reciprocal in this range cannot lie in the earlier four-vector rational span, using its saturation index in that span and the same Gram/minimum-height Minkowski bounds.

All results remain cofactor structural restrictions. They do not prove that the minimum rank4 condition holds on a positive density of actual rows, bound the count of distinct T, or exclude arbitrary single repeated primes. Named inputs are standard fixed-curve heights, 2-descent, formal groups/Kodaira components, Northcott and Minkowski; the binary full free-primitive theorem is an explicit dependency of the final minimal-rank gap only.