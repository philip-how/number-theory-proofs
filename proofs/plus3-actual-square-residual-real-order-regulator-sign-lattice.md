# Actual +3 square residual: real quadratic conductor-unit index and sign-lattice obstruction

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

This is a pointwise intrinsic constraint on the real Pell field and its nonmaximal orders associated with the actual removed squarepart. It strengthens the ordinary norm-box bound by using the actual norm-three ratio's full congruence sign on every odd kernel/residual prime simultaneously. No arbitrary singleton exclusion claimed.

## Setup and exact statement

For n≥3 write
 2^n+3=D y²
with D positive squarefree (D≡3 mod8, 3∤D). If n even put d=D,X=2^(n/2),Y=y,C=3. If n odd put d=2D,X=2^((n+1)/2),Y=y,C=6. In either case
 K=Q(√d), O_K=Z[√d], α=X+Y√d, Nα=−C,
 β=−α/barα>1, Nβ=1.
Let ε>1 generate the totally positive norm-one units of O_K and R=log ε.
For EVERY positive z|y, let
 r_z=min{r≥1: ε^r∈ Z+z O_K}.
This is the exact index of the positive norm-one unit group of the order O_z=Z+z O_K inside that of O_K. It is finite by reduction modulo z, and ε^r has rational scalar reduction modulo z. At each odd q|D z, define σ_q∈{±1} as follows: if q|z, use the scalar sign of ε^(r_z) modulo q^{v_q(z)} (its square is 1 by norm one); if q∤z and q|D, use its sign modulo the ramified prime over q (there the two conjugates agree, so norm one again gives ±1). Where both definitions apply they agree. Put
 L=log(D z²/2),
 L_±=Σ_{q|Dz, σ_q=±1} (v_q(D)+2v_q(z)) log q,
 T=max(L_+,L_−)−log2.
Then the following exact lower bound holds:
 r_z R log3 ≥ L²/4 + max(0,T−L/2)².                (1)
In particular
 r_z R ≥ [log(D z²/2)]²/(4 log3).                  (2)
For z=y, D z²=2^n+3 exactly, so r_y R≥((n log2−log2)^2)/(4 log3). For a single actual p²|2^n+3, take z=p regardless of any other owners. If the hit is an exact singleton with squarefree cofactor, y=p and D=(2^n+3)/p², hence
 r_p R ≥ (n log2−log2)^2/(4 log3).
The order r_p divides (p−χ_{Δ_K}(p))/2 when p∤D, because the norm-one finite torus has order p−χ and scalar subgroup ±1. (At a ramified p the analogous norm-one quotient has order p.) Thus this is a genuine large-order requirement on the actual cofactor field, not a speculative model of companion residues.

Combining (2) with the elementary effective bound R h_K≪sqrt(D) log(2D) from the quadratic class-number formula, and h_K≥2^{ω(D)−1} by genus theory (Δ_K=4D or8D), gives
 r_z ≫ h_K [log(D z²/2)]²/(sqrt(D) log(2D)).
For an exact singleton with cofactor D≤n^A, this implies r_p≫_A 2^{ω(D)} n^(2−A/2)/log n; particularly meaningful in the near-height range 2≤A<4. If r_p≤J, then D log²(2D)≫ h_K² n^4/J². These are intrinsic restrictions at the true contact, although high/unknown r_p and general large cofactors remain possible.

## 1. Exact denominator and congruence facts

Since Nα=−C, α and barα are integral and their prime ideal support is over 2 and3 only. The unique prime over2 is ramified (d≡3 mod8 or even squarefree), hence its valuations in α and barα agree. Since d≡1 mod3 in both parities, 3 splits. Also α+barα=2X is prime to3, so one prime over3 occurs in α to exact exponent1 and the conjugate occurs in barα. Therefore β,β^{-1}∈O_K[1/3] have finite valuations +1,−1 at the two primes over3, zero at every other finite prime. In particular ε and β are multiplicatively independent, since β not a unit.

For all q|z, q odd, q∤3 and q∤X (y odd and 3∤y), α≡barα≡X modulo q^{v_q(z)} in O_K, so β≡−1 modulo that rational modulus. For q|D, reduction modulo the ramified prime gives √d≡0 and α,barα≡X≠0; again β≡−1. Thus β in O_z[1/3], and all elements of
 Γ_z={γ=ε^{r_z j} β^k: j,k∈Z}
are positive norm-one elements of O_z[1/3]. More precisely
 3^{|k|}γ=A+B√d ∈O_K, with A,B∈Z, z|B,
 A²−d B²=3^{2|k|}.
Indeed denominator divisibility follows from the exact valuations of β (ramified2 absent), and z|B from scalar congruence modulo z, which is coprime3.

The map Γ_z→R² by
 γ ↦ (logγ, k log3)
is injective and its image is a rank-two lattice of covolume r_z R log3 (basis images of ε^{r_z},β). Put the L¹ norm ||γ||=|logγ|+|k| log3. Since γ>0 and norm1, for a nonidentity element B≠0 and A=3^{|k|}cosh(logγ)>3^{|k|}. Therefore the two positive integers A±3^{|k|} satisfy
 (A−3^{|k|})(A+3^{|k|})=d B²,
 A+3^{|k|}≤2 exp(||γ||).                          (3)

## 2. Two sign cosets and exact norm-factor packing

For each q|Dz, the two factors in (3) differ by 2·3^{|k|}, coprime q. Thus their product divisibility by q^{v_q(D)+2v_q(z)} (since z|B and d contains D) occurs entirely in one factor. Which factor is determined by A modulo q: since the relevant residue of γ is σ_q^j(−1)^k, we have
 A≡3^{|k|} σ_q^j(−1)^k mod q.
For q|D use the ramified prime, where B√d vanishes; for q|z use the full scalar reduction and z|B. These two reductions of the rational coefficient A agree. Therefore if j even ALL q|Dz occur in the same factor, according to the common sign (−1)^k. Equation (3) implies
 ||γ||≥log(Dz²/2)=L, for nonidentity even-j elements.   (4)
If j odd, one factor is divisible by product of weighted prime powers from σ_q=+1, the other by those from σ_q=−1 (interchanged by parity k). Hence
 ||γ||≥max(L_+,L_−)−log2=T.                         (5)
These are exact arithmetic inequalities using the actual squarepart, not selected profiles. In particular the p^{2e} term for any p^e|z survives unbroken in one norm factor, unlike a generic coefficient-size bound.

## 3. Lattice geometry

The even-j sublattice has index2 and covolume 2 r_z R log3. Its distinct same-coset points have L¹ distance≥L by (4). L^1 diamonds of radius L/2 about this sublattice have disjoint interiors, each of area 2(L/2)^2. Thus 2 r_z R log3≥L²/2, proving (2).

If T>L/2, take two periodic families of diamonds: radius L/2 centered at even-j points, and radius T−L/2 centered at odd-j points. Same-coset disjointness follows from (4), since T≤L (indeed max(L_+,L_−)≤log Dz²), so odd radius≤L/2. Cross-coset disjointness follows from (5), since sum of radii T. In a fundamental domain for the even sublattice there is one point from each family, and the total diamond area is at most its area. This gives
 2 r_z R log3 ≥ 2(L/2)^2+2(T−L/2)^2.
Combined with the simpler bound if T≤L/2 this is (1). Boundaries of diamonds have zero area, so no strictness issue.

## 4. Local-order and class consequences

The condition ε^r∈O_z means precisely scalar reduction in (O_K/zO_K)^×. Its exponents form a nonzero subgroup r_z Z. CRT shows r_z=lcm_{q^e||z} r_{q^e}. For p∤D, p∤6, the norm-one subgroup of (O_K/p)^× has order p−χ_d(p), since split case is pairs (u,u^{-1}), and inert case kernel of norm F_{p²}^×→F_p^×. Its scalars are ±1. For odd ramified p, O_K/pO_K≈F_p[e]/(e²), norm one elements are ±1+b e, scalars ±1, quotient of size p. The class-number comparison uses elementary quadratic formula R h_K≪sqrt(D) log(2D), with R either ordinary regulator or twice it. Genus lower h_K≥2^{ω(D)−1} because Δ_K=4D or8D has one additional rational ramified prime 2; narrow genus quotient has order 2^{ω(Δ_K)−1} and h_K≥h_K^+/2.

No generic bound on r_z independent of z is assumed. One may also view r_zR as the actual norm-one regulator of the order O_z. The inequality is distinct from the earlier maximal-field regulator floor: the full weight of every erased p² enters Dz², and only the exact unit-index of the actual residual conductor can absorb this weight.
