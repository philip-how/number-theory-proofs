# Critical degree-four relative square collapse over the Gaussian field

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.* An explicit rank-zero elliptic-curve argument handles one critical index-four, square-depth case where the earlier norm Faltings and polynomial-abc bounds both remain at genus one/equality.

## Statement

Let K=Q(ζ_16), ζ=ζ_16, d=8, L=Q(i) with i=ζ⁴, relative index e=4. Then the following algebraic rigidity holds:
\[
 V\in K,\quad V²\in L+L\zeta
 \quad\Longrightarrow\quad V²\in L.
\]
Likewise for ζ replaced by ζ^-1 (complex conjugation). Consequently if V² has a unique prime-ideal owner above a split rational prime p, it cannot lie in either indicated two-dimensional relative subspace. More generally if W is any fixed L-scalar times a root-of-unity times a square in K, with a genuine unique p-owner ideal, then W cannot lie in L+Lζ; see the final paragraph of the proof.

In the actual Fermat application, suppose p²|a^8+1 at unique mathfrak p as usual, and choose a balanced compensated square generator W=V², (V)=mathfrak p J with fixed inverse-class ideal J prime to p (so bank J² fixed). At any complete L-fiber (four split K primes, ignoring the owner if present) the actual source residues (a−ζ)/W cannot all be equal already modulo p, for sufficiently large p. Indeed the previous relative single-fiber collapse gives W∈L+Lζ when (Bp²)^(1/4)<c p, automatic for fixed banks. No coefficient-height bound is imposed. This is the critical h=2,e=4,j=1 case not reached by the earlier general genus>1 or moving-bank abc exclusion. The proof is elementary 2-isogeny descent plus Mordell–Weil and good reduction, without any abc/ERH input.

## 1. Exact high coefficients and elliptic reduction

The elements 1,ζ,ζ²,ζ³ are an L-basis because [K:L]=4 and ζ⁴=i. Write V=x_0+x_1ζ+x_2ζ²+x_3ζ³ with x_j∈L. Expanding its square and collecting ζ² and ζ³ coefficients yields
\[
 x_1²+2x_0x_2+i x_3²=0,\qquad x_0x_3+x_1x_2=0.
\]
These are exactly the conditions for V² to lie in L+Lζ; all wrapped powers use ζ⁴=i.

If x_0=0, the first equation gives x_1²=−i x_3², hence x_1=x_3=0 because −i is not a square in Q(i). Then V=x_2ζ² and V²=i x_2²∈L. If x_0≠0, put u=x_2/x_0, v=x_1/x_0. The second equation gives x_3/x_0=−uv. The first becomes
\[
 v²(1+i u²)=-2u.
\]
The factor 1+i u² cannot vanish on a solution (else u=0 from the equation itself), so define y=v(1+i u²). We get y²=−2u−2i u³. Set X=−2i u,Y=−2i y. Then
\[
 Y²=X³+4i X.
\]
This curve is isomorphic over L to the elliptic curve E:Y²=X³−i X via X'=(1+i)² X and Y'=(1+i)³Y, since (1+i)^4=−4. We now show E(L) consists only of its identity and (0,0).

## 2. Elementary 2-isogeny rank descent over Q(i)

For a field of characteristic ≠2 and a nonsingular elliptic curve E_b:y²=x³+b x (b≠0), the standard rational 2-isogeny to E_{-4b} has kernel {O,(0,0)}, with dual isogeny ψ such that ψφ=[2]. The usual descent homomorphism α:E_b(L)→L^×/L^{×2} sends O to 1, (0,0) to b, and any point with x≠0 to its x-squareclass. Its kernel is ψ(E_{-4b}(L)); analogously the descent on E_{-4b} has kernel φ(E_b(L)). These standard 2-isogeny identities follow directly from the isogeny x-coordinate formulas; e.g. ψ has x=(x'²−4b)/(4x'), so a nonzero square x=u² has preimage by solving x'²−4x x'−4b=0 whose discriminant is 16y²/u², and then y'=±2u x'. The converse follows since ψ's x-coordinate is y'²/(4x'²). The homomorphism property follows from divisor 2(0,0)−2(O) of the x-coordinate (ordinary 2-descent). No Selmer group equality is assumed.

Here b=−i is a Gaussian unit. For any point with nonzero x in Q(i), at any Gaussian prime place a negative v(x) gives v(x²+b)=2v(x), and the equation 2v(y)=3v(x) forces v(x) even. A positive v(x) gives v(x²+b)=0, again forcing v(x) even. Zero valuations are already even. Since Z[i] is a UFD, x is therefore a square times a Gaussian unit. The Gaussian unit squareclasses are exactly {1,i}. The torsion point (0,0) realizes α-class b=−i≡i, a nonsquare, so |α(E)|=2 exactly. The isogenous curve E_{-4b}=E_{4i} is isomorphic to E by the displayed scaling; its x-coordinate scaling is a square, so its descent image also has size 2.

Moreover E(L)[2] consists exactly of O and (0,0): the other two roots x²=i are not Gaussian rational. The nonzero kernel point T' of ψ on the isogenous curve is not in φ(E(L)), for any preimage P would have [2]P=ψ(T')=O while both rational 2-torsion points lie in ker φ. Therefore ker ψ∩φ(E(L)) is trivial. The exact index computation is
\[
 [E(L):2E(L)]
 =[E(L):\psi E_{4i}(L)]\,
   [\psi E_{4i}(L):\psi\phi E(L)]
 =2\,(2/2)=2.
\]
By finite generation in Mordell–Weil, this index equals 2^rank·|E(L)[2]|=2^(rank+1), hence rank zero.

## 3. Exact torsion by good reduction

The curve y²=x³−i x has good reduction at primes above 5 and 13 (discriminant only a Gaussian unit times a power of 2). At the place over 5 with i≡3 it is y²=x³+2x. Enumeration gives exactly 2 points including infinity: at x=0 the zero ordinate, and at x=1,2,3,4 the nonzero nonsquares 3,2,3,2 respectively. Thus all torsion prime to 5 injects into a group of order 2. At the place over 13 with i≡5 the curve y²=x³−5x has 18 points including infinity (direct enumeration; one may only note 18 is prime to 5). Therefore its 5-primary torsion injects into a group with order prime to 5, so is trivial. As rank is zero, E(L) has exactly the two points O and (0,0).

Return to the finite point X=−2i u,Y=−2i y on E_{4i} isomorphic to E. It cannot be infinity; hence X=Y=0. Thus u=0 and y=0; then v=0 in the exact relation, giving x_1=x_2=x_3=0. Therefore V∈L in this branch, and V²∈L as claimed.

For root ζ^-1 the same rigidity follows by complex conjugating the entire assertion (preserving L), or repeating with i replaced by −i. Now if W=ℓ_0 ζ^k U² with ℓ_0∈L^×, k integer and U∈K, and W∈L+Lζ, absorb ℓ_0 into the relative subspace. If k even then W/ℓ_0=(ζ^(k/2)U)² and the first rigidity gives the square in L. If k odd, absorb ζ^(k−1)/2 into U, then ζ U'^2∈L+Lζ implies U'^2∈L+Lζ^-1. The conjugate rigidity gives U'^2∈L. In both cases W is a root-of-unity times an element of L. Away fixed primes any ideal generated by such an element has equal valuations at all primes above a given L-prime, since roots of unity are units and p splits relative to L. It cannot have a unique positive p-owner valuation. In particular the canonical actual W=V², with arbitrary compensated class representative J squared, is impossible after the single-fiber collapse.

## Scope

This isolates the critical square-depth index-four fiber over L=Q(i) for K=Qζ16 and intended square generator choices. It does not assert rank zero of every quartic twist, every degree-four relative field, or arbitrary unit-square bank cosets. Other actual source values may differ on all fibers. No general singleton exclusion or fixed-shift squarefree-infinitude claim.
