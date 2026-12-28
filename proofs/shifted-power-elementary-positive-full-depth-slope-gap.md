# Elementary positive slope beyond 2e+2 for all fixed depths and rational residues

*AI-assisted proof note, internally checked. An unconditional shape-specific bound for actual prime-power divisors, not a resolution of Erdős #1102.*


For fixed integers e≥2,b≥2,a,s≥1,r≠0, ε=±1, and positive hits
 sD=kX+r, X=b^m, D^e | b^n+εa>0,
we prove
 liminf n/m ≥ 2e+2+δ_e,
 where δ_2=1/8 (improved to 2/5 if r>0), and δ_e=2(e−2)/(4(e²−1)+1) for e≥3.
The constants are conservative. This strengthens the previously proved full coefficient 2e+2 and its unbounded additive gap. Entire refinement is elementary once exact Padé carry identities are established. No ST, no assumptions on base primality or rational residue coprimality, no generic-owner conclusion. The [earlier effective full slope](shifted-power-effective-full-depth-slope-height-loss.md) ensures a uniform lower bound h0=n−(2e+2)m≥−C for fixed parameters.

Suppose an infinite sequence m→∞ with n≤(2e+2+δ)m for fixed 0<δ<δ_e. Use T=κX, κ=k/r, d0=(1+T)^e, Q0=ε r^e Q/(a s^e), Q=(b^n+εa)/D^e. Thus d0Q0=1+ε b^n/a. Put c=ε b^h0/a, h0=n−(2e+2)m, so |c| bounded below, |c|≤X^δ, fixed denominator as h0 bounded below. Fix small partition constant λ as in earlier inverse carry theorem (may decrease as needed depending on fixed parameters and c's lower bound). The earlier partition j=max{j=1 or k^(j−1)≤λX} capped at J>e+3, carries fixed lattices. For 3≤j≤e, prior offdiagonal Padé alternatives give slopes at least min(2e+1+(e+j−1)/(e+1),2e+3−2/j) ≥ 2e+2+min(1/(e+1),1/3); at j=e+1 the offdiagonal [0/1] exponents coincide at 2e+2+(e−1)/(e+1), and for j≥e+2 the baseline e+j+e/j≥2e+2+e/(e+2). At the cap J>e+3 use e+J directly. All exceed the stated threshold except j=3 when e=2 and r>0; §5 treats that case by an exact carry. Thus the other cases reduce to j1 and j2.

## 1. j=1: second low carry plus resultant

Write B=(Q0−1)/X, α=(B+eκ)/(eX). Both fixed-lattice and nonzero by no-zero inverse carry theorem. Here k≳X and previous normalized size bound gives |B|≪X^(1+δ). Exact identity
 (1−BX/e+α X²)^e(1+BX)=1+c X^(2e+2).
Let c2=(e+1)/(2e), d1=(2e+1)/3, L=(eα−c2 B²)/X. Prior exact low carries show L is in a fixed lattice and L+d1 αB∈ (X/C_fixed)Z. This follows by comparing degree 2 and3 coefficients eα−c2B², B(α+(e²−1) B²/(3e²)); RHS coefficient fixed denominator, starts at degree 2e+2≥6 (here c possibly variable but denominator fixed). Thus
 A=(L+d1 αB)/X
 is in fixed lattice.

We first prove |α|≪X^δ. Otherwise take a sufficiently large fixed constant M and hits with |α|>M X^δ. As |B|≤C_B X^(1+δ), choosing M>2C_B implies |κ|≈|α|X, so identity above gives |α|^e |B|≪X^(1+δ). Consequently
 |αB|/X ≪ X^δ/|α|^(e−1) ≪ M^(−(e−1)),
 |B|/X ≪ X^δ/|α|^e ≪ M^−e,
 |α|≪ X^((1+δ)/e)
using |B| bounded below. Therefore |L+d1αB|/X is less than the fixed lattice spacing for sufficiently large M and m. Exact zero follows. But |L|/|αB|≪1/(|B|X)+|B|/(|α|X) is arbitrarily small by large M, contradicting zero relation. Thus α=O(X^δ). Define Y=B/X, Z=X², f(Y)=c2Y²−d1 αY+A. We have |Y|=O(X^δ), A=O(X^(2δ)), fixed denominator for A,α,c, and exact equations
             Z f(Y)=eα,                                      (1)
             (1+(α−Y/e) Z)^e(1+Y Z)=1+c Z^(e+1).             (2)
Indeed (1) is just low carry after dividing by X².

Consider the polynomial resultant eliminating Y between F1=(left of (2) minus right) and F2=Z f(Y)−eα. The Y degrees are e+1 and2. Fixed denominators can be cleared in both polynomials by constants depending only fixed parameters; coefficient heights are O(X^(eδ)) and O(X^(2δ)). Therefore the resultant polynomial in Z has coefficient height O(X^((4e+2)δ)): each determinant term has two coefficients of F1 and e+1 of F2; polynomial degrees fixed, convolution adds only constant. At the integer Z=X² its value is zero. If nonzero, integer polynomial root bound |Z|≤1+height contradicts δ<1/(2e+1). So identically zero.

But F2 irreducible in C[Y,Z] since linear in Z with coefficient f(Y) and nonzero constant −eα (hence primitive); common factor implies substitution Z=eα/f(Y) into F1 gives identity
 (f+eα(α−Y/e))^e(f+eαY)=f^(e+1)+c(eα)^(e+1).            (3)
The RHS can have a multiple root only at the unique root of f', because f cannot vanish at RHS roots; any multiple root has multiplicity exactly2, since f quadratic nonconstant and cα≠0. But left has an e-th power of a quadratic with nonzero leading coefficient c2. For e≥3 it has roots multiplicity≥3; for e2 either two distinct double roots or a root multiplicity≥4. Both impossible. This proves j1 exclusion for δ<1/(2e+1); §4 sharpens this to δ<2/5 at e=2.

## 2. j2 for e≥3: mixed carry loss and bounded-coefficient irreducibility

Write B=(Q0−R2)/X², R2=1−eκX, W=ε b^(n−(2e+1)m)/a=cX. Thus |W|≳X and ≤X^(1+δ). Partition gives k≤λ X. Maximal diagonal Padé (l=e−1) first alternative implies k≳X^(e/(e+1)); second alternative would force slope≥2e+5/2, impossible here. Admission n≥(2e+1)m follows from effective full lower bound. Hence all M_t as in the [uniform mixed W proof](shifted-power-uniform-full-depth-pade-slope.md) are in fixed lattices:
 M_t=(V_t(T)B−κ² U_t(T))/X^(2t+1),
 d0 M_t=W X^(2(l−t)) V_t(T)+κ^(2t+3) C_t(T),
 and M=M_l. Inverse size gives |B|≪X^(e+δ)/k^e, so |B/κ²|≪ X^(δ−e/(e+1))→0, and M_t∼−u_t κ^(t+2)/X^(t+1) with fixed nonzero leading u_t.

Use mixed quadratic P from previous full theorem: t0=l−2=e−3,
 P=λ' M_t0 M_l+μ' M_(l−1)^2−(λ'+μ') W M_t0,
 λ'c_t0 c_l+μ'c_(l−1)^2=0, λ'+μ'≠0.
Earlier exact identity yields P∈(k X/C_fixed)Z now: pure W² part has zero polynomial constant, cross terms factor Wκ, pure C part factors κX, and W/X=c is fixed-denom rational. No need b^h|X; good b-prime units d0 and k divisibility transfer unchanged for fixed r. Since |W|≳X and k≤λX, choose λ sufficiently small so quadratic terms relative to W M_t0 are at most 1/4 for large m: O(k^(e+1)/(|W|X^e))≤constant λ^(e+1). Thus P≠0. Upper |P|≪|W| k^(e−1)/X^(e−2), lower |P|≳kX, imply
 k≥constant X^(1−δ/(e−2)).
Consequently B=O(X^β), β=2(e−1)δ/(e−2), and q=(W−M)/k=O(X^(δ(1+1/(e−2))))=O(X^β), nonzero fixed lattice (M/W bounded by tiny constant via small λ; mod-k exact carry unchanged). c also O(X^δ) in fixed lattice.

Put t=κX and Z=X². Exact normalized polynomial and maximal Padé definition give
 F(t,Z)=(1+t)^e(1−e t+B Z)−1−c Z^(e+1)=0,               (4)
 G(t,Z)=(c Z−r q t) Z^e−B Z V_l(t)+t² U_l(t)=0.          (5)
To derive (5), M=W−qk=cX−rq t/X and M=(V_l B−κ² U_l)/X^(2e−1); multiply by X^(2e) and use κ²=t²/X². Both F,G total degree e+1 and Z-degree e+1, rational fixed-denominator coefficients of height O(X^β).

**Irreducibility lemma.** For any complex B and c≠0, F defined in (4) is irreducible over C[t,Z]. Total degree = Z-degree=e+1 and leading Z coefficient constant. Every factor can be made monic in Z and its total degree equals Z-degree: leading Z coefficients multiply constant and both degrees add with equality. At t=−1, roots in Z are the e+1 distinct roots of −1−cZ^(e+1). Implicit analytic branches satisfy Z(t)=Z0+O((t+1)^e), since F_Z at these points is nonzero and F( t,Z0)=O((t+1)^e). Coefficients of any monic factor near t=−1 are elementary symmetric functions of a fixed subset of these simple branches (they cannot switch), hence each is its constant at −1 plus O((t+1)^e). If proper factorization exists, smaller factor has degree ≤(e+1)/2<e. All its coefficients are polynomials in t of deg<e, so necessarily constant in t. But a factor independent of t would give constant Z0 with F(t,Z0)=0 identically, impossible because leading coefficient of t^(e+1) is −e. Therefore F irreducible.

G cannot be scalar multiple of F: their top Z coefficients are c and −c, but G coefficient of Z^e equals −rq t nonzero (V_l degree l but multiplied only Z; e≥3), F coefficient of Z^e is zero. Thus resultant eliminating Z is nonzero polynomial in t. After fixed denominator clearing, height is O(X^(2(e+1)β))=O(X^(4(e²−1)δ/(e−2))) (determinant size 2e+2), and at t=kX/r it has a rational root. The standard polynomial absolute root bound contradicts |t|≳X^(2−δ/(e−2)) whenever δ<2(e−2)/(4(e²−1)+1). This threshold is less than 1/(2e+1), all the j≥3 margins, the maximal diagonal spare 1/2, and the B/κ² decay margin e/(e+1). Contradiction.

## 3. j2 for e=2: first residual and exact linear reduction

Here l=1, M0=(B−3κ²)/X, M=((1+5T/4)B−κ²(3−T/4))/X³. The [depth-two residual identities](shifted-power-depth-two-full-slope.md) give

    d0=(1+T)², d0 B=W X³+κ²(3+2T),
    d0 M0=W X²+κ³(−4−3T), d0 M=W(1+5T/4)+κ⁵/4.

Maximal carry gives k≳X^(2/3) and B/κ²=o(1) for δ<1/2, since the other maximal alternative exceeds the target and B/κ²≪X^(δ−2/3). With k≤λX and |W|≳X, choose λ sufficiently small that B is comparable with WX/κ² to any desired small fixed relative error: the error is O(k³/(|W|X²)+1/|T|). Also M0∼−3κ²/X, M∼κ³/(4X²), and M/W is bounded by a tiny constant. Thus q=(W−M)/k is a nonzero fixed-lattice element with |q|≍|W|/k.

Put Rc=(M0²−64κ M)/W and h=n−5m=m+h0. The exact identity is

    d0² Rc=W X⁴+2X²κ³(−4−3T)−64κ d0(1+5T/4)
            +ε a b^(m−h) κ⁷(−8−7T).

As in the earlier residual proof, the right side and the exact division at primes of the base show that Rc has denominator dividing a fixed integer times Δ=b^max(0,h−m). At sufficiently large m the base-prime d0 is a unit; outside base primes use the fixed denominators of M0,M,W, with division by W introducing no unbounded prime-to-base denominator. The only new loss over the previous lattice is Δ, which satisfies Δ≍|c|=|W|/X because c is bounded below. Its numerator M0²−64κM is asymptotic to −7κ⁴/X² and nonzero. Consequently

    |W|≪Δ k⁴/X²,  |q|≪Δ^(1/4)|W|^(3/4)/X^(1/2)≪|W|/X^(3/4).

Hence k≳X^(3/4), |B|≪|c| X^(1/2), and |q|≪|c| X^(1/4).

For e=2 the exact polynomials (4),(5), with U1=3−t/4 and V1=1+5t/4, have sum

    F+G=t[−r q Z²+B Z(t+3/4)−9t²/4].

As t=κX≠0, put Y=t/Z, q'=rq and Z=X². This gives

    Z(9Y²−4BY+4q')=3B.                                     (6)

Also F/Z=B+(2BY−3Y²)Z+(BY²−2Y³−c)Z²=0. Substitute Y²=(4B/9)Y−4q'/9+B/(3Z) twice to eliminate higher powers. The exact remainder is Z/81 times the linear expression At−UZ+V, so

    At=UZ−V,
    A=4B²+72q',  U=4Bq'+81c,  V=108q'+3B².                  (7)

Multiply (6) by ZA² and substitute (7); no division by A is required. The resulting polynomial equality is

    9(UZ−V)²−4BA Z(UZ−V)+4q'A² Z²−3BA² Z=0.

Its coefficients have fixed rational denominators, and constant term 9V². Thus V² lies in X²/C times the integers for a fixed C. Since V has fixed denominator, halving the prime valuations at every prime dividing X shows V is in X/C' times the integers for another fixed C'. Write V=vX, v in a fixed rational lattice. From the first residual bounds, v=O(c²)=o(X) if δ<1/2.

Using A=(4/3)V−72q' and q'κ=W−M, equation (7) after division by X gives exactly

    [U−(4/3)vκ+72c] X = v+72M.

The bracket has a fixed denominator. Since |M|≪k³/X²≤constant λ³ X, the right side divided by X has magnitude o(1)+O(λ³). Choosing λ small enough forces the bracket to vanish exactly. Thus v+72M=0.

But B²/|q'|≍|W|X²/k³≫λ^(−3), since |W|≳X; in particular V=3B²+108q'>0 and v≍B²/X. If r>0, then κ>0 and M∼κ³/(4X²)>0, contradicting v+72M=0. Thus in this sign branch j2 permits every δ<1/2; the refined j1 margin in §4 is δ<2/5.

For either sign, equality v+72M=0 implies B²/X≍k³/X². Substitute B≍|W|X/k² to obtain k⁷≍|W|² X³. Hence k≪X^((5+2δ)/7), while the first residual gave k≳X^(3/4). These are incompatible for δ<1/8. This proves the claimed universal depth-two margin.

## Conclusion of universal bound

Every branch is excluded for each fixed δ below the stated threshold. All carry identities use fixed-denominator rational lattices or the explicitly accounted Δ loss; all asymptotic constants may depend on the fixed parameters and the chosen δ. The estimates genuinely improve the coefficient beyond 2e+2 and use only finite polynomial identities, irreducibility and elementary resultant root bounds. The entire statement remains conditional on the specified fixed rational residue shape, not an exclusion of arbitrary square-divisor residues.

## 4. Depth-two j1 exact linear reduction improves positive-residue global margin

Use prior j1 notation, write C for the low carry A, so |α|=O(X^δ), C=O(X^(2δ)), Y=B/X, Z=X². For e=2, exact equations are
 Z(3Y²/4−5αY/3+C)=2α,
 F1/Z=2α+(α²+αY−3Y²/4)Z+(α²Y−αY²+Y³/4−c)Z²=0.
Substitute Y²=20αY/9−4C/3+8α/(3Z) and Y³=Y·Y² then reduce once more. Exact cancellation gives
 Z[(α²−27C)Y+48α C−81c]+81C−15α²=0.
In detail the Z-linear leftover is C−5α²/27, and the Z² coefficient after cancelling linear YZ terms is (α²/81−C/3)Y+16α C/27−c. Define A'=α²−27C,U'=81c−48αC,V'=81C−15α². Then A' B X=U' X²−V'. Since A',B,U' have fixed rational denominators, V'∈X times fixed lattice, while |V'|=O(X^(2δ))=o(X) if δ<1/2. Hence V'=0, C=5α²/27, A'=−4α²≠0, and Y=U'/A'. Substitute in first quadratic:
 Z(3U'^2/4−5αU'A'/3+C A'^2)=2α A'^2.
Left is Z times fixed lattice; right nonzero magnitude O(X^(5δ)), impossible for δ<2/5. Thus e2 j1 margin improves to 2/5. For r>0 j2 supports δ<1/2; the direct j3 offdiagonal margin is 1/3, and the next section removes that bottleneck. Universal both-residue coefficient remains ≥6+1/8=49/8 until negative j2 is further improved.

## 5. Depth-two j3 exact final carry removes the 1/3 bottleneck

Assume n≤(6+δ)m, δ<1/2, j=3. Partition k²≤λX, k≳X^(1/3). The prior [0/1] Padé alternative k³≳X² is impossible by k≤√(λX); the other gives b^n≳k X⁶, so k≲X^δ. Write B=B3, c=ε b^(n−6m)/a. The exact [0/1] carry
 M'=[(1+5κX/4)B+4κ³]/X²
 has fixed denominator, and d0 M'=cX(1+5κX/4)+κ⁵/4, with d0=(1+κX)^2. This gives M'=O(|c/κ|+|κ|³/X²). Rearrange exactly:
 (4κ²M'−5cκ)X²+(8κM'−4c)X+4M'−κ⁵=0.
Consequently 4κM'−5c=O(|c|/(|κ|X)+|κ|⁴/X²)=o(1), since k≲X^δ, k≳X^(1/3), |c|≤X^δ and δ<1/2. Fixed denominator forces exact zero, so residual κ⁵=6cX+4M'=M'(24κX/5+4). Therefore
 M'=5 k⁵/[4r⁴(6kX+5r)].
Its fixed denominator forces integer 6kX+5r to divide fixed constant times k⁵, while gcd(6kX+5r,k) divides5r. Thus |6kX+5r| bounded, impossible. This excludes j3 for δ<1/2. j≥4 baseline larger than1/2. Combining §4 j1 (2/5) and §3 positive r j2 (1/2) gives conservative final positive-residue depth-two coefficient 6+2/5=32/5 for arbitrary fixed signed shift a and fixed positive rational residue r/s (r>0). The all-signed-residue universal coefficient remains 49/8. The e≥3 coefficient from §2 unchanged.
