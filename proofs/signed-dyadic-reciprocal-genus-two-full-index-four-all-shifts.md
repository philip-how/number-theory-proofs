# Exact reciprocal genus-two index-four tower for every fixed odd signed dyadic shift

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim.

Extends the +3 reciprocal genus-two joint 2-power theorem to all fixed odd signed c≠0, including reducible defining sextics (perfect cube/square/sixth-power shifts). The key is to use odd-depth inertia at distinct physical primes in every irreducible branch orbit, not just conjugates of one inertia. The threshold in n is ineffective from fixed-curve integral point finiteness.

## Statement

Fix odd c≠0. For sufficiently large n=3m+r write N=2^n+c=Tz²>0, B=c·2^(2r), x=2^(m+r), Y=2^r z√T, choose δ∈{1,2} with X²=δ x (X an integer power of2), choose α^6=δ³B. Let K=Q√T, E:y²=x³+B, and actual reciprocal points
 P1=(x,Y), P2=(α⁴/(δX²),α³Y/X³).
For a fixed finite Galois field F_{c,r,δ} unramified outside primes dividing6c, containing i, roots of U⁶+δ³B, α, ζ_3, and the good-model field from the general signed single-point theorem, put C_k=K F_{c,r,δ}(E[2^k]). Then for every k≥1 the joint translation group is exactly the index-four (2,2)-isogeny lattice reduction
 (Z/2^k)^2 × (Z/2^(k−1))^2.
For k≤floor(m/2)−1 the extension is everywhere-unramified, yielding this exact class quotient. Thus the +3 result extends to all fixed signed odd shifts. No unrestricted singleton exclusion.

## 1. Every irreducible sextic branch factor has an eventual physical odd-depth witness

Factor the fixed monic separable polynomial U⁶+δ³B into monic irreducible Z[U] factors f_j, using Gauss's lemma. Its discriminant is supported on primes dividing6c, hence distinct factors' resultants have support there. We show for each f_j and all sufficiently large integer powers X=2^a there is a prime q outside 6c with v_q(f_j(X)) odd. We use standard integral-point finiteness (Siegel) and S-unit finiteness (Evertse–Schlickewei–Schmidt theorem already cited in the general signed single-point proof).

If not, the positive value f_j(X) (positive for large X by monicity) has squarefree part in a finite menu D supported on 6c, so f_j(X)=D y². For deg f_j≥3, the fixed nonsingular hyperelliptic/elliptic affine curve D y²=f_j(X) has positive genus and therefore only finitely many integral points by Siegel's theorem. For degree1, f_j(X)=X+b with b≠0, the fixed squarefree-kernel finiteness for 2^a+b was proved by the elementary two-term S-unit norm argument in the general signed proof (no effective threshold needed). For degree2, f_j(X)=X²+bX+c' with nonzero discriminant Δ=b²−4c'. Completing square, (2X+b)²−4D y²=Δ. If D=1, fixed nonzero difference of squares gives finite solutions. Otherwise α'=2X+b+2y√D, barα' are S-units in the fixed quadratic field, norm Δ; their trace is4X+2b. If b=0, divide by4X to obtain two-term S-unit equation. If b≠0, divide α'+barα'−4X=2b by2b to obtain three-term S-unit equation. It is nondegenerate for large X: trace nonzero, and α'−4X or barα'−4X zero would force other conjugate fixed at2b, hence both fixed by nonzero norm, so only finitely many X. Finiteness follows. The constant terms of every factor are nonzero since sextic has nonzero constant. Thus every factor has the asserted witness eventually.

At such q the simple root U≡X belongs to the chosen factor; all other factors are units by resultant separation. Since X⁶+δ³B=δ³(2^(2r))N, each chosen q is an actual odd-depth prime of N (and distinct factors give distinct q). Thus K ramifies there, and at least one q outside6c exists. This establishes physical witnesses in EVERY Galois orbit of branch roots, even when the sextic is reducible.

## 2. Full genus-two Kummer by cross-prime inertia differences

Use the same genus-two curve G:δV²=U⁶+δ³B with actual Q=(X,δY), Jacobian J, and fixed branch basepoint W0. All branch roots lie in F. Good reduction at q outside6c follows from squarefree sextic and δ unit, so J torsion unramified there. The base A∞=K F(E[2^∞],J[2^∞]) has K disjoint from the rest by any chosen good odd-depth witness. At EVERY such physical q, absolute inertia τ_q nontrivial on K restricts to the SAME central involution of A∞.

For D_Q=[Q−W0] and any half R, the exact inertia formula from the +3 theorem still holds at each chosen q: τ_q R=−R+[W_i−W0], where W_i is the branch point reducing to Q at that place. This is proved by good reduction injectivity on J[2] and hyperell involution negating D_Q. For each branch factor choose its physical witness q; conjugating the inertia by g fixing K yields the same formula with W_i replaced by gW_i (the half shifts by a J[4] point), as in preceding theorem. Since every branch orbit has a witness, these conjugates provide an inertia element τ_i for EVERY one of the six branch points, all inducing the same central involution on A∞.

For any pair i,j, τ_i τ_j^{-1} then fixes A∞ and translates the half R by [W_i−W_j]. These branch differences generate all J[2], even when Galois action on branch roots is not transitive. Hence full genus-two Tate Kummer image over A∞ follows by the same closed-submodule/Nakayama argument. This replaces the transitive-Eisenstein step of the +3 proof and explicitly handles all possible reducible sextics.

## 3. Rest of the exact joint theorem

The quotient maps q1,q2 and their distinct involutions work identically for any nonzero signed B. Their pushforward product φ:J→E² is a (2,2)-isogeny, kernel the three opposite-root differences, index-four image on Tate modules containing2Tate. Its dual shows J[2^∞] already rational over F(E[2^∞]), so A∞ equals C∞. The actual pair differs from φ(D_Q) by rational two-torsion, whose compatible divisions are rational in C∞. Thus exact joint image equals φ(T_2 J), and over finite C_k cannot be larger because the same squareclass relation between P1,P2 half radicals holds, giving mod2 group size≤4. This proves exact finite group (1).

Good models at every bad prime were given in the general signed single-point theorem (at2 curve Y'^2+Y'=X'^3, at3 translate/scale with u_3^12=3^(3+2v3(B)), and at other c primes scale to Y'^2=X'^3+1). The exact P1 formal-difference depth m+(r−2)/3 and P2 formal depth m/2+r/6+1/3 are unchanged because c odd. Both divide locally through k≤floor(m/2)−1 by the isometric formal logarithm above depth1; torsion points rational over base ensure local split. At all odd places good-reduction [2^k] finite étale gives unramifiedness, and F contains i. Thus exact class quotient for all sufficiently large n.

The base degree grows with k. As before physical good owner primes reduce both points to order-two points, so their Frobenius in the higher class quotient is only order at most2. The structural theorem does not force arbitrary actual square owners to disappear.
