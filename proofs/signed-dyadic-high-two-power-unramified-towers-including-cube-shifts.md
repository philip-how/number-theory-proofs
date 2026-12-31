# Full high 2-power unramified division towers for ALL fixed odd signed dyadic shifts

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim.

Extends the +3 theorem to every fixed nonzero odd integer c, including positive/negative perfect cubes. The new cube-branch argument is essential: the mod-two torsion representation is reducible, but actual odd-depth primes in the two different limbs force the full Kummer image over the entire torsion field. Threshold in n is ineffective from standard S-unit finiteness. No fixed-shift squarefree-infinitude conclusion.

## Statement

Fix odd c≠0. For sufficiently large n=3m+r (r=0,1,2), write N=2^n+c=T z²>0, T>0 squarefree. Set B=c·2^(2r), x=2^(m+r), E:Y²=X³+B, K=Q√T, P=(x,2^r z√T). There is a fixed finite Galois field F_{c,r}, unramified away from the rational primes dividing 6c and containing i, such that for every
 1≤k≤m−2,
the actual finite base C_k=K F_{c,r}(E[2^k]) has an everywhere-unramified full division extension C_k([2^k]^{-1}P)/C_k, Galois group (Z/2^k Z)^2. Thus Cl(C_k) has this quotient.

## 1. Fixed good models and dyadic local division

The explicit models and depth proof in the +3 theorem work for every B=c·2^(2r), since c odd and nonzero. In detail choose F_{c,r} containing all roots θ³=−B, sqrtB, cube root c_2 of 4B, u_3 with u_3^12=3^(3+2v_3(B)), sixth root u_B of B, and i, and take the Galois closure. Defining polynomial discriminants are supported on 6c, so no other primes ramify.

At2 put X=c_2 X', Y=√B(2Y'+1), obtaining Y'^2+Y'=X'^3 of discriminant −27. At3 put X=u_3²X'+θ, Y=u_3³Y', obtaining integral coefficients 3θ/u_3²,3θ²/u_3⁴ of valuations1/2,0; original discriminant −432B² has valuation3+2v_3(B), exactly removed by scaling u_3^12. At any other prime dividing c, scaling X=u_B²X',Y=u_B³Y' gives Y'^2=X'^3+1, good outside2,3. Thus E has good reduction everywhere over F_{c,r}. Also P0=(0,±√B) is order3.

At2 the ratio Y(P)^2/B=1+x³/B is sufficiently close to1; choose P0 sign so Y(P)/Y(P0)≡1 mod4. Exactly as the +3 proof, the group difference Q=P−P0 has original x,y valuations2−2m,3−3m by the addition slope (Y+Y0)/x of valuation1−m. In the good dyadic model its formal parameter has valuation m+(r−2)/3, independent of the odd c. The formal logarithm is invertible/isometric above depth1, so [2^k] division exists locally for k≤m−2. P0 itself is divisible in its order-three subgroup. Thus all division points locally split at2 once torsion is rational; at other finite places the good-reduction [2^k] map finite étale provides unramifiedness. The remaining issue is full Kummer group, proved below.

## 2. Odd-depth witnesses outside a fixed set

We use only standard nondegenerate S-unit finiteness, e.g. Evertse–Schlickewei–Schmidt, "Linear equations in variables which lie in a multiplicative group", Annals of Math. 155 (2002), 807–836, Theorem 1.1, https://annals.math.princeton.edu/2002/155-3/p04 .

For any fixed nonzero integer d0, the squarefree kernel of 2^j+d0 eventually contains a prime outside ANY fixed finite prime set S. Indeed if all its odd-valuation primes lie in S, the squarefree part D belongs to a finite menu. For each fixed D and exponent parity write X²−dY²=−C with X a positive power of2, d squarefree fixed (D or sf(2D)), C fixed nonzero. If d=1, difference of integer squares gives finitely many X. Otherwise α=X+Y√d and barα are algebraic S'-units in a fixed quadratic field (their integral norm is fixed, only its prime factors can occur). Then α/(2X)+barα/(2X)=1 is a two-term S'-unit equation with nonzero terms, finite. This yields finitely many X for every D. Thus eventual witness exists; in particular T>1 and has q∤6c.

When c=c0³ with c0 odd nonzero, r=0, N=x³+c0³=(x+c0) Q(x), where Q(x)=x²−c0 x+c0² and x=2^m. Both limbs eventually have an odd-valuation prime outside 6c0, separately. For x+c0 use the preceding argument. For Q, suppose squarefree part lies in a fixed finite menu D, write Q=D y². Then
 (2x−c0)²−4D y²=−3c0².
If D=1 difference of squares gives finite x. Otherwise α=2x−c0+2y√D and barα are S'-units of fixed quadratic field and norm −3c0². The trace equation
 α+barα−4x=−2c0
is a three-term S-unit equation after dividing by −2c0, with fixed support. It is nondegenerate for large x: α+barα=4x−2c0 nonzero; α−4x=0 would force barα=−2c0 fixed and hence x fixed by norm; barα−4x=0 similarly forces α fixed and x fixed. Individual terms nonzero. Thus finitely many x by cited theorem. This proves eventual quadratic-limb witness as well. The gcd of the two limbs divides 3c0², since evaluating Q modulo x+c0 gives 3c0². Hence the two chosen odd-depth primes are distinct and remain odd-depth primes of the full N=T z², outside bad support.

## 3. Full Kummer over infinite torsion: noncube case

Let F_∞=F_{c,r}(E[2^∞]), Galois and unramified outside 6c, by good-reduction torsion étaleness away from2 and the original bad primes. From §2, K is ramified at some q outside 6c, so K∩F_∞=Q, with central K involution as inertia at each such odd-depth q.

The half-point x-quartic remains f(U)=U⁴−4xU³−8BU−4Bx. For all sufficiently large x it has no rational root: a rational root U integral would satisfy duplication relation x=U(U³−8B)/(4(U³+B)) and hence U³+B|9B U (the denominator cannot bezero for a genuine half). This confines U to a bounded set depending only on B, so finitely many x. The partition action is the action on the cubic roots θ, exactly as the earlier half-point proof via translation by E[2]. If B is not a rational cube, the cubic is irreducible (degree3 and no rational root), its discriminant squareclass −3, so its splitting group S3. Then the quartic group is S4: no fixed point and S3 quotient exclude nontransitive 2+2 orbits, and a transitive S4 subgroup surjecting onto S3 must be full S4. Let H be its normal closure and L the 2-torsion field.

At the actual odd-depth q outside bad set, the inertia is a nontrivial double transposition (the argument detailed below also applies). If H⊂K F_∞ its inertia would be central, impossible. The intersection H∩K F_∞ contains L and is normal; V4 irreducible under S3 implies it is L or H, latter impossible. Thus the half-field over K F_∞ has full E[2] translation group.

## 4. Full Kummer over infinite torsion: cube case with both physical limbs

If B is a rational cube, since c odd this means r=0 and c=c0³. Then L=Q(ζ_3), and the action on E[2] fixes exactly one nonzero point T_R from the rational root θ=−c0 and swaps the other two T_N,T_N'. The two distinct odd-depth witnesses q_R|x+c0 and q_N|Q(x) from §2 are both outside 6c0.

At any such good odd-depth prime, K is ramified, P reduces to a nonzero 2-torsion point, and all halves are unramified over K by finite étaleness. An inertia element nontrivial on K sends P→−P; after sign conversion its action on the half x-labels is translation by an E[2] point, whose reduction equals the reduction of P: inertia fixes residue field, so for a half R the translation σR+R reduces to 2R̄=P̄. Reduction on E[2] injective and unramified at q>3, so the translation is precisely the 2-torsion lift of the oriented root θ≡x modq. At q_R this is T_R (rational limb), while at q_N it is one of T_N,T_N' (nonrational limb), since gcd limbs divides 3c0². Thus Gal(H/L) of the half x-field contains both independent translations, hence all V4. Gal(H/Q) is consequently the semidirect V4⋊C2, with nontrivial action swapping the nonrational translations (as subgroup of S4 on the half labels). In particular the nonrational inertia is not central.

Let H'=H∩K F_∞, normal over Q and containing L. Gal(H/H') is an invariant subgroup of V4, so only {0}, the rational line <T_R>, or V4 (these exhaust invariant subspaces for the described transposition).
- If {0}, H⊂K F_∞, impossible because q_N inertia noncentral.
- If <T_R>, the q_R inertia maps trivially into H', whereas q_N inertia maps nontrivially. But in K F_∞ the inertias at BOTH physical primes equal the very same central K involution (K ramified at each, F_∞ unramified), so their images in H' must be identical. Contradiction.
- Therefore Gal(H/H')=V4 and H'=L.

This proves full halving over K F_∞ even in the reducible cube case, using actual odd-depth witnesses in BOTH limbs, not an assumed irreducible mod2 representation.

## 5. Full 2-adic tower

Over K F_∞ the full half-point field equals its x-coordinate field because fixing x and sending a half to its negative would negate P≠−P. Thus mod2 Kummer translation image is full in both cases. The same closed-submodule argument as in the +3 note lifts it to full T_2 E over K F_∞, hence every finite C_k base has full E[2^k] translation group. Combine with §1's local results and i to conclude everywhere-unramifiedness and class quotient.

The original +3 special case has an effective threshold n≥9 and no S-unit finiteness needed (T≡3 mod8, coprime3 supplies q>3). For other fixed signed shifts, and especially the perfect cube branch, the threshold here is not asserted effective. At any good physical q|N the Frobenius ceiling of the +3 theorem remains: reduced point is nonzero2-torsion, hence the higher unramified class quotient sees at most an order-two Frobenius for every actual owner. This is structural progress and a precise remaining barrier, not generic closure.
