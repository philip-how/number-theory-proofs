# Full high 2-power unramified Mordell division tower at every actual +3 row

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. This substantially strengthens the individual unramified halving theorem: every large actual +3 row has a full everywhere-unramified (Z/2^k)^2 class quotient over its finite 2^k-torsion base, for k linear in n. No claim about a fixed-degree base uniformly in k, nor squarefree infinitude.

## Theorem

Let n=3m+r (r=0,1,2), m≥3, N=2^n+3=T z² with T squarefree, B=3·2^(2r), x=2^(m+r), and E:Y²=X³+B. Let K=Q√T and P=(x,2^r z√T)∈E(K). There is a finite Galois field F_r/Q, depending only on r and unramified outside {2,3}, containing i, E[2] and the two 3-torsion points (0,±√B), such that for every integer
 1≤k≤m−2,
the field C_k=K F_r(E[2^k]) has a full everywhere-unramified division extension
 C_k([2^k]^{-1}P)/C_k,
 with Galois group (Z/2^k Z)^2.                     (1)
In particular Cl(C_k) has an explicit quotient (Z/2^k Z)^2, so its order is divisible by 2^(2k); taking k=m−2 gives exponent and logarithmic class-order lower bounds growing linearly in n. The base degree also grows with k, so no corresponding lower bound for a fixed real quadratic class number is inferred.

## 1. Fixed field and explicit good models

Choose F_r to contain the splitting field of θ³=−B, sqrtB, a cube root c_2 of 4B, a twelfth root u_3 of 3^5, and i, and take their Galois closure. All these defining polynomials have discriminants supported on 2,3 (adjoin appropriate roots of unity as needed, likewise supported there), so F_r is unramified at all rational q>3.

At every place over2, under
 X=c_2 X',   Y=√B(2Y'+1),
the curve becomes Y'^2+Y'=X'^3, since c_2³=4B. This integral model has discriminant −27, hence good reduction at2. At every place over3, choose any root θ³=−B in F_r and use
 X=u_3² X'+θ,   Y=u_3³ Y'.
The new equation is
 Y'^2=X'^3+(3θ/u_3²)X'^2+(3θ²/u_3⁴)X'.
Normalized 3-adic valuations of coefficients a2,a4 are respectively 1/2 and0, since v_3(θ)=1/3, v_3(u_3)=5/12. The discriminant of original E is −432B² of valuation5, and scaling divides it by u_3^12 of valuation5. Thus the new integral equation has unit discriminant and good reduction at3. Elsewhere E originally good. This explicitly avoids any unspecified potentially-good-reduction extension. F_r contains the 3-torsion (0,±√B) by the tangent slope zero, doubling interchanges the signs.

## 2. Full global 2-adic Kummer image, uniformly in the actual row

Let F_∞=F_r(E[2^∞]), Galois over Q and unramified at every q>3, because at good reduction q≠2 multiplication by 2^j on the elliptic integral scheme is finite étale and its torsion fields unramified. The actual T≡3 mod8 and 3∤T, so some q>3 divides T. Then K ramifies there while F_∞ is unramified, implying K∩F_∞=Q. The inertia of K F_∞/Q at such q is exactly the central C2 factor of Gal(K/Q).

By the prior +3 S4 half-point theorem (n≥6), the normal closure H of the four half-point x-coordinates has group S4, contains fixed 2-torsion splitting field L (group S3), and its inertia at this odd-depth q|T is a nontrivial double transposition. If H were contained in K F_∞, that inertia would be the image of a central subgroup and hence central in S4, impossible. Now H∩K F_∞ contains L and is normal over Q. The relative Gal(H/L)=V4 is the minimal nontrivial normal subgroup of S4; equivalently S3 acts transitively on its three nonzero elements. So the intersection is either L or H, and the latter was excluded. Therefore H K F_∞/K F_∞ has full V4.

Over K F_∞ the full point half-field equals the x-coordinate half-field: an automorphism fixing the base and x-coordinate of a half could only negate it, but that would change its double from P to −P≠P. This gives full E[2] Kummer image over K F_∞.

Choose a compatible sequence Q_j with [2^j]Q_j=P. The action of Gal(Qbar/K F_∞) on the Q_j gives a homomorphism to T_2 E whose image is closed (continuous compact image) and hence a Z_2-submodule. Its reduction modulo2 is all E[2] by the preceding paragraph. A closed submodule of Z_2² surjecting modulo2 equals the whole module: choose two vectors lifting a mod2 basis, their determinant is odd and they generate over Z_2. Thus every finite level over K F_∞ has full E[2^k] translation group. Over the smaller base C_k=K F_r(E[2^k]) the Galois group of all division points is contained in E[2^k] translations (because P rational and all torsion rational), and contains the full image from K F_∞. Hence it is exactly E[2^k], proving the global degree and abelian assertion of (1).

## 3. Local unramifiedness at every q≠2

At q≠2 the curve has good reduction over the base by §1. Multiplication by 2^k on the smooth proper elliptic integral scheme is finite étale in residue characteristic ≠2; every P extends to an integral section by properness. Its division fiber is finite étale, so all division points lie in an unramified extension locally. This includes q=3 and all physical odd primes, with no index/ordinary hypothesis.

## 4. Exact linear 2-adic range and local splitting at2

Use v_2(2)=1 in any completion of C_k over2. Write Y=2^r z√T, so Y²=B+x³. Since v_2(x³/B)=3m+r is large, choose the sign of the rational 3-torsion Y0=±√B at this place such that Y/Y0 is the square root of 1+x³/B congruent to1 mod4. This root exists by Hensel and both signs account for all possibilities. In particular v_2(Y+Y0)=r+1.

Let P0=(0,Y0) and Q=P−P0. By the addition formula on the original short Weierstrass equation, the slope
 λ=(Y+Y0)/x
has exact v_2(λ)=1−m. Thus X_Q=λ²−x has valuation 2−2m. The corresponding Y_Q=−Y+λ(x−X_Q) has valuation 3−3m (the λX_Q term dominates). Both are negative for m≥3.

In the good model Y'^2+Y'=X'^3 from §1, X'_Q=X_Q/c_2 and Y'_Q=(Y_Q/√B−1)/2. The negative valuations give
 v_2(X'_Q)=2−2m−(2+2r)/3,
 v_2(Y'_Q)=3−3m−r−1,
so the standard formal parameter t=−X'_Q/Y'_Q has exact
 v_2(t)=m+(r−2)/3 ≥ m−2/3.
Hence Q lies in the formal group at identity at depth >1.

The formal logarithm of an integral elliptic formal group is an isometric local isomorphism with the additive group on the ball v_2(t)>1, with same-field inverse. One may see this directly: its invariant differential has integral power series coefficients, so log(t)=t+Σ_{j≥2}a_j t^j/j with integral a_j; all higher terms have greater valuation on this ball because v_2(j)≤j−1. The higher terms are strictly contracting there, giving inverse by iteration, and formal log carries [2^k] to multiplication by2^k. For k≤m−2, the logarithm of Q divided by 2^k still has valuation at least m−2/3−k≥4/3>1. Hence Q has a 2^k-division point in the same completion. Since P0 has order3, it has a 2^k-divisor among its own cyclic subgroup in the same field. Adding the divisors gives a local 2^k-division point of P. All other division points differ by E[2^k], already rational over C_k. Therefore the global division extension is locally SPLIT at every place above2 for this linear range. Since F_r contains i, there is no real infinite ramification. This completes everywhere-unramifiedness.

## 5. Actual owner Frobenius ceiling in the full higher quotient

For any physical q>3 dividing N, at every place of C_k above q the reduced point P is a nonzero order-two point (x unit, y zero); this includes exact erased square owners and odd-depth ramified row primes. At good reduction the full Galois action on the division fiber is identified with its reduction action, by finite étaleness. A reduced 2^k-division point R of P then has exact order 2^(k+1), and [2]R lies in E[2^k], already fixed by local Frobenius because base contains all those torsion points. Thus the translation Frob(R)−R lies in E[2], of order at most2, despite the full class quotient exponent 2^k. Every physical owner prime's Frobenius lies in the deepest order-two subgroup of that quotient.

More explicitly, its value is determined by the action on E[2^(k+1)] extending the known trivial action on E[2^k]: write the mod-2^(k+1) torsion Frobenius matrix as I+2^k M modulo2^(k+1); the resulting E[2] class is M applied to the nonzero order-two point P under the natural mod2 identifications. No generic assertion of nontriviality is made. This explains why the new high global class exponents do not by themselves prohibit an actual isolated square owner: the physical local reduction still spends at most a single 2-torsion digit.
