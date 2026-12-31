# Critical index-four square-source rigidity for every quadratic subfield of Qζ16

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

Extension of the Gaussian rank-zero argument. All three quadratic subfields of K=Qζ16 now satisfy the same relative-square rigidity by elementary 2-isogeny descent over their respective quadratic rings. This resolves the critical h=2,e=4 single-fiber constant-source branch for canonical balanced square generators in this color. No unrestricted owner exclusion.

## Theorem and reduction

For K=Qζ16 with ζ=ζ16, and ANY of its three quadratic subfields L=Q(i), Q(√2), Q(√−2),
\[
 V\in K,\quad V²\in L+L\zeta
 \quad\Longrightarrow\quad V²\in L.
\]
The Gaussian case has just been proved separately in [the Gaussian proof](fermat-critical-index-four-square-source-gaussian-rankzero.md) by rank-zero descent of y²=x³−i x. Here prove the other two. For actual p² owner W=V² with a fixed square ideal-class compensator as above, a single complete L-fiber of equal actual nonowner source residues modp forces W∈L+Lζ by the earlier relative coefficient norm collapse (relative index e=4, j=1,h=2). The theorem gives W∈L, contradicting unique p-owner valuation. Thus for every quadratic-subfield fiber in this D=16 color, its actual nonowner sources cannot all be equal even modulo p, for sufficiently large actual p with these canonical square generators.

For L=Q√2 set A=√2 and C=1. The relative roots of ζ are ±ζ,±ζ^-1, so its relative polynomial is X⁴−A X²+C. For L=Q√−2 set A=√−2 and C=−1. The relative roots are ±ζ,±ζ³, so the same form holds: ζ²+ζ^6=√−2 and ζ^8=−1. These root orbits follow from the respective quadratic characters mod8, or directly their sums and products; the monic quartic is irreducible over the corresponding L since [K:L]=4.

Write V=x_0+x_1ζ+x_2ζ²+x_3ζ³ and y_1=x_1+A x_3. Expanding V² with ζ⁴=A ζ²−C gives exact high-coefficient vanishing conditions
\[
 y_1²+2x_0x_2+A x_2²-C x_3²=0,\quad
 x_0x_3+y_1 x_2=0.
\]
Indeed the ζ² coefficient before substitution is x_1²+2x_0x_2+A(x_2²+2x_1x_3)+(A²−C)x_3²; the ζ³ coefficient is 2(x_0x_3+x_1x_2+A x_2x_3).

If x_0≠0 put u=x_2/x_0, v=y_1/x_0, so x_3/x_0=−uv and
\[
 v²(1-Cu²)=-2u-Au².
\]
If u=0 then v=0, and V scalar. If u≠0 set y=v(1-Cu²), X=−2/u−A, Y=2y/u². This gives the finite elliptic point
\[
 E_A: Y²=X³+2A X²+(A²-4C)X.
\]
Indeed 4y²/u⁴=4(−2/u−A)(1/u²−C)=X((X+A)²−4C). We will show each E_A has rank zero and no rational torsion beyond its rational 2-torsion. The resulting finite points force V²∈L, including the x_0=0 branch handled separately.

## 1. General 2-isogeny descent conventions

For E:y²=x³+a x²+b x with b(a²−4b)≠0, standard 2-isogeny φ to E':y²=x³−2a x²+(a²−4b)x has kernel {O,(0,0)} and dual ψ with ψφ=[2]. The descent maps α on E and α' on E' take the x-squareclass, with O→1 and (0,0)→b (or b'), and kernels ψ(E'), φ(E) respectively. These are the ordinary 2-isogeny descent identities over a characteristic-zero field; see the previous Gaussian note for explicit x-coordinate inverse and index reasoning. We only use the ACTUAL images, bounded by elementary local tests, not any conjecture equating Selmer and rational points.

In either quadratic ring below class number is one. For Q√−2 this follows from the imaginary Minkowski bound (2!/2²)(4/π)√8<2; for Q√2 from the real quadratic bound (2!/2²)√8<2. Units are ±1 in Q√−2, ±e_0^n in Q√2 with e_0=1+√2 fundamental. If a,b integral, any x-coordinate has even valuations outside prime divisors of b: if v(x)<0 the x³ term uniquely dominates, so v(x) even; if v(x)>0 and b unit, the factor x²+a x+b is a unit, same conclusion. Thus Gaussian-like unique factorization limits possible x-squareclasses to units plus the support of b.

For a nonzero x of squareclass δ, write x=δ(U/V)² with U,V coprime in O_L, V≠0. The equation requires an integral N satisfying
\[
 N²=\delta U^4+a U² V²+(b/\delta)V^4,
\]
because substituting x and dividing y appropriately gives this identity; the right side is integral for the candidate δ below, so N integral by integrally closedness. This local necessary condition suffices to eliminate candidate squareclasses.

The descent index formula is
\[
 [E(L):2E(L)]
 =|\alpha(E(L))|\,|\alpha'(E'(L))|/
       [\ker\psi:\ker\psi\cap\phi(E(L))].
\]
If E has only one nonzero L-rational 2-torsion point then the denominator is 2: otherwise an extra ψ-kernel preimage would be a second 2-torsion point not in ker φ. If E has full L-rational 2-torsion, the denominator is 1. Mordell–Weil gives [E:2E]=2^rank·|E[2](L)|.

## 2. L=Q√−2

Write π=√−2, uniformizer at the sole prime over 2, normalized vπ(π)=1 and vπ(2)=2. Here a=2π, b=2=−π² and E': a'=-4π, b'=-16=−π^8. In both cases the possible squareclasses lie in {1,−1,π,−π}; torsion (0,0) realizes the nontrivial unit class −1. Neither curve has full rational 2-torsion: their other quadratic-root discriminants are −16 and 32, respectively nonsquares in Q√−2.

Eliminate δ=±π on E. For δ=π, the quartic descent equation is N²=π(U^4+2U²V²−V^4), and for δ=−π it differs only by sign of the middle and outer terms after factoring −π, not their valuations. If exactly one of U,V is a unit at π, the bracket is a unit, giving odd valuation 1. If both are units (the only remaining possibility by coprimality), then U²≡V²≡1 modπ² (residue field F₂, square of 1+πx), both U²−V² and U²+V² divisible by π²; hence U^4−V^4 divisible by π^4. The middle ±2U²V² has exact valuation 2. Thus bracket has valuation 2 and the right side valuation 3, odd. Contradiction in every case.

On E' for δ=π the equation is N²=π(U^4−4U²V²−π^6 V^4), with δ=−π again giving harmless sign changes. If U unit, bracket valuation 0, total 1. If U nonunit, V unit. For vπ(U)=1, the three bracket valuations are 4,6,6, so total 5. For vπ(U)≥2 they are ≥8,≥8,6, so total 7. All odd. Thus both descent images are exactly {1,−1}, order 2. The index formula with denominator2 gives [E:2E]=2, hence rank zero.

Good reduction occurs at the places over 3 and 11 (discriminant only supported over 2). At 3 with π≡1 the curve y²=x³+2x²+2x has exactly 2 points including infinity (x=0 gives zero, x=1,2 nonsquares). At 11 with π≡3 the curve y²=x³+6x²+2x has 14 points including infinity by direct residue enumeration, prime to 3. Thus prime-to-3 torsion injects into the group of size2 at 3, and 3-primary torsion into the group of size14 at 11, hence trivial. Rank zero implies exactly O,(0,0).

Now for x_0≠0 and u≠0, the finite E point above must have X=0. Then u=−2/A=π. Since C=−1, 1−Cu²=1+π²=−1, and −2u−A u²=0, so v=0. Thus y_1=x_3=x_1=0: V has only even powers and its square (even powers, high coefficient already zero) lies in L. The u=0 branch was scalar. If x_0=0 the high equations give y_1 x_2=0 and y_1²+π x_2²+x_3²=0. For x_2=0, i∉L forces y_1=x_3=0; for y_1=0 and x_2≠0, −π would be a square in L, impossible because its rational norm 2 is not a rational square. All remaining x_0=0 cases vanish entirely. This proves the rigidity for this L.

## 3. L=Q√2

Write π=√2, e_0=1+π, sole dyadic prime uniformizer π with vπ(2)=2. The elliptic curve has a=2π,b=−2=−π², and E': a'=-4π,b'=16=π^8. Candidate descent classes are generated by −1,e_0,π. E has full 2-torsion with nonzero x-coordinates −π±2. Their classes are π e_0 and −π e_0 because 2−π=π e_0^−1, −2−π=−π e_0. The point x=0 gives class −1. Thus α(E) contains the subgroup {1,−1,π e_0,−π e_0} of order4.

Show δ=e_0 cannot occur, hence by the homomorphism property eliminate its entire other coset. If U is a dyadic unit then the right side of N²=e_0 U^4+2π U² V²−2 e_0^−1 V^4 is ≡1+π modπ², not a square unit modπ² (each unit square ≡1). If U nonunit, V unit, the last term has unique lowest valuation2, so divide by π²: the resulting N/π squared is congruent to −e_0^−1 V^4≡1−π modπ², again not a square unit. Thus |α(E)|=4.

For E', first any δ of dyadic valuation1, say δ=π·unit representative, is impossible. The three terms in the descent quartic have valuations 1+4v(U), 5+2v(U)+2v(V), 7+4v(V). If U unit the first val1 unique. If U nonunit then V unit; for v(U)=1 the valuations 5,7,7 give val5, and for v(U)≥2 give last val7 unique. All are odd. This excludes all classes with π factor.

The unit class δ=−1 on E' is impossible at the real embedding π>0: the right side is −U^4−4π U²V²−16V^4 strictly negative for any nonzero coprime pair. It remains to exclude δ=±e_0. If U unit, first term modπ² is ±(1+π) (same nontrivial unit residue because −1≡1 modπ²), not a square. Now U nonunit,V unit and t=vπ(U). If t=1, first term val4 unique, divide by π⁴: leading unit residue ±e_0(U/π)^4 modulo π² is 1+π, nonsquare. If t≥3, last term val8 unique, divide by π⁸: leading unit residue ±e_0^−1 V^4 modulo π² is 1−π, nonsquare. For t=2 write U=π² U_2, unit U_2, and divide the right side by π⁸. It becomes
\[
 \delta U_2^4-\pi U_2² V²+\delta^{-1} V^4.
\]
The first and last sum is ≡0 modπ² since δ=±e_0, e_0+e_0^-1=2π divisible by π², and fourth powers of units ≡1 modπ². The middle term has exact valuation 1, giving total original valuation 9, odd. Thus these classes are impossible too. The image α'(E') is trivial.

Since E has full rational 2-torsion, the index formula has denominator1, giving [E:2E]=4, hence rank zero. Good reduction at 7 with π≡3 has exactly 4 points; at 17 with π≡6 has 16 points (direct finite enumeration). The first count forces all prime-to-7 torsion to have order dividing 4, the second kills 7-primary torsion. Hence E(L) consists exactly of its four rational 2-torsion points.

For x_0≠0,u≠0, our finite E point has X=0 or X=−π±2. The latter two imply u=∓1; then 1−C u²=0 while −2u−A u²=−2u−π≠0, impossible in the originating equation. X=0 gives u=−2/π=−π and v=0 since 1−u²=−1. Again y_1=x_3=x_1=0, so V even powers and V²∈L. If u=0 it was scalar. If x_0=0, then y_1 x_2=0 and y_1²+π x_2²−x_3²=0. If x_2=0, V uses only odd powers (y_1=±x_3 but its precise value unnecessary), so V² uses only even powers, and the already vanishing high coefficient forces V² constant in L. If y_1=0 and x_2≠0, π would be a square in L, impossible because N_L(π)=−2<0. Otherwise all zero. This completes rigidity for Q√2.

## 4. Consequence for actual fibers and scope

Together with the Gaussian proof this treats all three quadratic subfields L in K=Qζ16. If desired the root-of-unity twist extension from the Gaussian note applies equally here: rigidity for ζ^-1 follows by complex conjugation, and any twisted square W=ℓ_0 ζ^k U² with ℓ_0∈L× in L+Lζ reduces to square rigidity for ζ when k even and for ζ^-1 when k odd. In either case its ideal valuations over a split L-prime are constant across the fiber, contrary to a genuine unique p-owner. Canonical actual compensated W=V² is included regardless of which fixed inverse ideal-class J is used, as long as p avoids its support.

This rank-zero calculation is specific to the quadratic subfields of Qζ16 and the canonical square/L-scalar/root-of-unity generator class. It does not assume rank zero of unrelated quartic twists or higher-field analogues. It rules out synchronizing a whole critical index-four fiber by constant residue even at mod p; an arbitrary actual square owner may have all its source residues varying across these fibers. No fixed-shift squarefree-infinitude assertion.
