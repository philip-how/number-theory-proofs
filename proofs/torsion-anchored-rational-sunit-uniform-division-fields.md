# Uniform division fields for torsion-anchored rational S-units

29 December 2026. AI-assisted structural research; no priority claim. This extends the fixed-modulus and CM arguments of [Full division fields for quadratic points with fixed S-unit x-coordinate](fixed-elliptic-sunit-full-division-fields.md). It is not an exclusion of arbitrary square-owning primes.

**Theorem A (one auxiliary odd prime, all other torsion levels).** Let E/F be a fixed elliptic curve over a number field, let S be fixed, and fix a rational prime ℓ odd. Let P=(x,y) have x∈F, K=F(y) of degree at most two. With a∈F fixed, among points for which x−a is an S-unit, all but finitely many x have full ℓ-projection in the relative translation group of every m-division fiber, simultaneously for all m divisible by ℓ, over K(E[m]). There is no restriction on whether the point above a is 2-torsion. If ℓ≥5, S-integrality of x suffices. The same conclusions hold after any fixed finite extra base extension in the relative torsion field.

**Theorem B (uniform all odd moduli and exact all-modulus criterion).** Let E/Q be a fixed short Weierstrass elliptic curve, a∈Q the finite x-coordinate of a torsion point T, and S a fixed finite set of rational primes. For rational S-units u (both signs and arbitrary positive or negative valuations at primes in S), put P=(a+u,y), y²=(a+u)³+A(a+u)+B, K=Q(y). Outside finitely many u, simultaneously for every odd m≥3, the translation group of the m-division fiber over K(E[m]) is E[m]. Its degree-m² rational x-fiber is irreducible. Moreover, the same assertion holds for every m≥2 simultaneously if and only if E has no rational point of order two. Necessity means that whenever E has rational 2-torsion, for each of the remaining P there is some even m (which may depend on P) with a proper 2-projection.

In particular u=b^n for any fixed integer base b≥2 gives one cutoff in n for all these moduli. Every nonzero signed fixed shift c in b^n+c is included: writing n=3s+r, 0≤r<3, use E_r:y²=x³+b^(2r)c and P=(b^(s+r), b^r sqrt(b^n+c)), with torsion anchor (0,sqrt(b^(2r)c)) of order three. On each residue with b^(2r)c not a rational cube, the cutoff works for every m≥2. No effective enumeration of the exceptional S-units is asserted here.

## 1. Fixed ℓ, non-CM torsion group

Let A∞=F(E_tors). For non-CM E, Serre's open image theorem gives an M divisible by 2,3,ℓ with the full principal kernel H of reduction modulo M contained in the adelic image. Thus with D=F(E[M]) one has exactly

H=Gal(A∞/D)= product over q|M of (1+q^{v_q(M)} M₂(Z_q)) times product over q∤M of GL₂(Z_q).

Enlarge M as necessary to include any extra fixed torsion level. A fixed extra field independent of P may instead be absorbed into F: for quadratic points over the enlarged F the argument below gives finitely many x and proves the original claim over the smaller relative splitting field by base change. Only finitely many relevant P have K⊂D: enlarge S to accommodate the fixed data, and use Siegel finiteness of S-integral points on E over the fixed number field D. Discard these finite x.

Suppose for some m divisible by ℓ the projected translation group is proper, even after adjoining A∞. As in the fixed-division theorem, choose a cyclic line C in E[ℓ] containing the projected group, quotient φ_C:E→E_C, dual ψ_C:E_C→E, and an ℓ-division point R_ℓ of P. Then Q=φ_C(R_ℓ) belongs to E_C(KA∞), with ψ_C(Q)=P. All quotient maps and points of ker ψ_C are rational over D. Fix τ in Gal(KA∞/D) acting nontrivially on K; such a τ exists because K is quadratic and not contained in D. Put H_K=Gal(KA∞/KD). Its restriction to A∞ is a normal subgroup of H of index at most two, isomorphic to H_K. The map

f:H_K→ker ψ_C,   f(g)=gQ−Q,

is a continuous homomorphism (kernel points are D-rational), with target of order ℓ. The group of the compositum embeds into Gal(K/F)×Gal(A∞/F), and the commutator of τ with g fixes K and has restriction the corresponding componentwise commutator in H.

We verify f([τ,g])=0 for every g∈H_K. For q∤M, q≥5, the component commutator lies in SL₂(Z_q). This is a perfect group; elementary matrices generate it, and conjugation by diag(u,u^−1) for a unit u with u²−1 a unit expresses each elementary matrix as a commutator. It lies in the kernel of every index-two character and hence in H_K when embedded in its q-component. Its image under f is zero. For q|M, q≠ℓ, the intersection with H_K of the q-component principal congruence subgroup is pro-q; its continuous homomorphisms to a group of order ℓ are zero. A component commutator lies in that intersection since any quadratic character kills commutators.

At q=ℓ write v=v_ℓ(M)≥1. The pro-ℓ factor lies entirely in H_K (ℓ odd); its commutator lies in 1+ℓ^{2v}M₂(Z_ℓ), contained in 1+ℓ^{v+1}M₂(Z_ℓ). Every element of the latter subgroup is an ℓth power in 1+ℓ^vM₂(Z_ℓ), by the convergent ℓ-adic matrix logarithm and exponential (divide the logarithm by ℓ). Thus f vanishes there. Finite-support products are dense in the product of these component commutator subgroups, and continuity proves f([τ,g])=0. The subgroup elements here have unique lifts fixing K; the commutator itself does too.

Now J=τQ+Q belongs to ker ψ_C⊂E_C(D), so τ^−1Q=J−Q; write V=f(g), also D-rational. Directly,

f(τgτ^−1)=τg(J−Q)−Q=J−τQ−V−Q=−V.

On the other hand f([τ,g])=0 implies f(τgτ^−1)=V. Since ℓ is odd, V=0. Therefore Q descends to E_C(KD). This holds uniformly in m, even when the varying K lies inside the unrestricted torsion field A∞.

## 2. Fixed ℓ for CM curves, and finiteness

For CM E, first replace F by a fixed finite extension over which all endomorphisms are defined, then A∞/F is abelian by the CM action. The argument of Section 1 applies with commutator identically trivial and D=F(E[ℓ]); this is the earlier CM refinement. In either case, after discarding the finite set with K⊂D, let τ be the nontrivial involution of KD/D. Correct Q by a fixed kernel point U satisfying 2U=−(τQ+Q) so that Q'=Q+U is anti-invariant and x(Q')=z∈D. Since ψ_C(U)=O, x(P)=g_C(z) for the rational x-map g_C of the fixed degree-ℓ dual isogeny. There are finitely many possible maps, independent of m.

The geometric poles of g_C correspond to the cyclic kernel of order ℓ, modulo negation, so number (ℓ+1)/2≥2. The function g_C−a has at least one zero, distinct from the poles, EVEN if the point above a is 2-torsion. Thus the combined zero/pole set contains at least three distinct points. The fixed-field three-puncture S-unit finiteness lemma from the earlier note implies finitely many z and x with g_C(z)−a an S-unit. If ℓ≥5, there are already at least three poles, giving the S-integral conclusion. Enlarging the base field for a fixed auxiliary extension only adds a fixed finite set of such data and does not invalidate the conclusion over the original smaller field. This proves Theorem A.

## 3. A uniform local-height obstruction to large prime division at torsion anchors

Write d=ord(T), finite and ≥2, t_q a formal-group parameter at the identity on a local integral model, and use v_q(q)=1. There are only finitely many possible local fields L up to isomorphism for the completions of K at each q∈S, since [K:Q]≤2. Fix local minimal models in these fields and a bound for all coordinate changes and local depths used below.

For v_q(u) sufficiently large and positive, P approaches one of T or −T if y(T)≠0: its ordinate divided by the square root of 1+(f(a+u)−f(a))/f(a), with f(x)=x³+Ax+B, is an ordinate of T in that completion. If y(T)=0 the unique limit is T, already rational. In each local field the analytic map [d] near the relevant torsion point has nonzero derivative in characteristic zero, and sends it to O. A uniformizing coordinate is x−a in the non-2-torsion case (since 2y(T)≠0); in the 2-torsion case it is y, with v_q(y(P))=v_q(u)/2+O(1), since f(a)=0 and f'(a)≠0. Thus uniformly across this finite local list,

v_q(t_q([d]P)) = κ v_q(u)+O(1),  κ=1 if y(T)≠0, κ=1/2 otherwise.

For v_q(u) sufficiently negative, P approaches O itself, x(P)=a+u has valuation v_q(u), and the leading Laurent expansion at O on a local model gives v_q(t_q(P))=−v_q(u)/2+O(1). For a sufficiently deep formal parameter the nonzero linear term d t_q dominates higher terms of [d]t_q even when q divides d; thus

v_q(t_q([d]P)) = −v_q(u)/2+O(1).

In both regimes [d]P belongs to the formal group, and its parameter depth is at least |v_q(u)|/2−O(1). For bounded |v_q(u)| there is no assertion about [d]P, and the omitted quantity |v_q(u)| is itself bounded by a constant depending only on the fixed data. P of finite order occurs only for finitely many u, because canonical and naive x-heights differ by a bounded amount and rational numbers of bounded height are finite.

Suppose P=[ℓ]Q with Q∈E(K). Exclude a fixed finite prime set: primes in S, the prime divisors of the orders of the finite quotients E(L)/E_1(L) for every local field L above q∈S, and primes ℓ≤d. Here E_1 is the formal kernel of nonsingular reduction on the local minimal model; the quotient is finite and includes component groups. At each local place where [d]P is formal by the preceding deep regimes, [d]Q lies in E_1 since its product by ℓ lies there and ℓ is invertible on the quotient. Formal multiplication by the local unit ℓ preserves the positive formal parameter valuation exactly.

Using the Laurent expansion of x at O, translated back to the fixed rational model, the resulting negative x-valuation at these places is at least |v_q(u)|−O(1). Sum the contributions to the absolute logarithmic height over ALL places above all q∈S, counting the usual normalized local degree weights (which sum to one for each q). The bounded-valuation places lose only a fixed additive constant. Hence

h(x([d]Q)) ≥ Σ_{q∈S}|v_q(u)| log q − O(1) ≥ h(u)−O(1),

since for a nonzero reduced rational S-unit the sum on the right before subtraction equals log|numerator|+log denominator. The coordinate changes contribute only a fixed constant; in the deep regimes the negative-valuation x term dominates constants.

On the other hand the fixed-curve canonical height satisfies h(x(U))=2 ĥ(U)+O_E(1) uniformly over algebraic points, and quadraticity gives

h(x([d]Q)) = (d²/ℓ²) h(x(P)) + O_E(1+d²/ℓ²)
              = (d²/ℓ²) h(u) + O_{E,a}(1+d²/ℓ²).

Here h(a+u)=h(u)+O_a(1). Since ℓ>d, the coefficients have a uniform positive gap, for example using ℓ≥d+1. For a single sufficiently large h(u) bound this is impossible for EVERY ℓ outside the fixed finite set. No torsion-field estimate or distribution of quadratic fields is needed. This proves uniform prime indivisibility over K for all sufficiently large auxiliary primes. The finitely many rational u of bounded height can be absorbed into the exceptional set.

## 4. Large-prime torsion descent uniformly in unrestricted moduli

For non-CM E, Serre openness gives full independent GL₂(Z_ℓ) components in the adelic image at all sufficiently large ℓ. For CM E, the CM adelic open image theorem gives full independent local Cartan unit components over the fixed imaginary quadratic endomorphism field F_CM at all sufficiently large ℓ (outside the conductor and a finite exceptional level). Use the standard formulations in Serre, *Propriétés galoisiennes des points d'ordre fini des courbes elliptiques*, Invent. Math. 15 (1972), 259–331; D. Lombardo, [Bounds for Serre's open image theorem](https://arxiv.org/abs/1403.3813) and [Galois representations attached to abelian varieties of CM type](https://www.numdam.org/articles/10.24033/bsmf.2745/).

For any m with large ℓ|m, the relative projected translation group over K(E[m]) is invariant under Gal(overline Q/K). In the non-CM case restriction to K, quadratic or trivial, leaves SL₂(F_ℓ) in the mod-ℓ image, so the module is irreducible. In the CM case first restrict to K F_CM; its mod-ℓ image contains the squares of the full Cartan. For inert ℓ the squares contain a nonscalar element of F_{ℓ²}^× (their order (ℓ²−1)/2 exceeds ℓ−1), whose multiplication representation is irreducible. For split ℓ, a nonscalar diagonal square has precisely the two CM eigenlines; these are interchanged by an automorphism fixing K but not F_CM. Such an automorphism exists unless K=F_CM; that case has only finitely many u by Siegel, since x=a+u is S-integral over that one fixed field (enlarge S for a and the curve). Thus the mod-ℓ representation over K is irreducible in either case. These statements hold after any finite additional torsion levels because they concern the action on E[ℓ], not an assumption of independence of the m-division field.

If the mod-ℓ translation projection is proper, it is zero. An ℓ-division point R then lies in L=K(E[m]). In the non-CM case choose an adelic element identity off the ℓ-component, acting on it as a scalar v²I where v²≠1 modℓ, possible for ℓ≥5. It is a square in the open torsion image and hence has a compatible lift fixing K; its image in Gal(L/K) is central. Indeed its torsion action is central and the action on K is trivial. The cocycle g↦gR−R with values in E[ℓ] is a coboundary by Sah's identity: for central h, (h−1)c(g)=(g−1)c(h), and h−1 is invertible on E[ℓ]. Correcting R by torsion gives an ℓ-division point over K, contradicting Section 3.

In the CM case use L'=L F_CM over the field K F_CM. Its Galois group is abelian, and a square scalar v²I at ℓ gives an element fixing K F_CM whose action h−1 is invertible modℓ. Sah again descends a division point, now over K F_CM. Trace over the extension of degree ≤2, coprime to odd ℓ, and Bézout give an ℓ-division point over K: if [ℓ]R'=P then [ℓ]Tr(R')=[K F_CM:K]P; combine with [ℓ]P to obtain exact divisibility by ℓ. Section 3 excludes this.

Hence every sufficiently large ℓ has full projection for every m containing it, after a single height cutoff. There are only finitely many remaining odd ℓ, covered by Theorem A, applied with x−a=u an S-unit. Together with Nakayama's lemma on each prime-power component this proves Theorem B for all odd m simultaneously. Full translations imply irreducibility of the rational x-fiber of degree m², since two division points have the same x only if equal or opposite, and P is not 2-torsion. Galois conjugation over Q sends P to ±P and so preserves its x-fiber.

## 5. Arbitrary-base shifted powers

Set n=3s+r, 0≤r<3, and B_r=b^(2r)c, where b≥2 and c≠0 are fixed integers. Then E_r:y²=x³+B_r is fixed on each residue, and has torsion anchor x=0 of exact order three. The actual point P_n=(b^(s+r), b^r sqrt(b^n+c)) has x a rational S-unit. The preceding proof provides one n cutoff, independent of m, for all odd m, including negative fixed c (only large n with positive b^n+c matter). On each residue, absence of rational 2-torsion is equivalent to B_r not being a rational cube. The following criterion gives the corresponding all-modulus result without restricting the other prime divisors of m.

## 6. The complete all-modulus criterion for torsion-anchored families

Suppose E/Q has no rational 2-torsion. Then its 2-division cubic is irreducible, and the mod-2 image contains C₃. Restriction to a quadratic field K cannot kill this subgroup, so E[2] remains irreducible over K. The torsion anchor with rational x is not a 2-torsion point in this case. Thus the earlier fixed-modulus S-unit theorem includes m=2 and every other fixed even m for the family of Theorem B.

If a projected 2-translation group is proper for any m containing 2, irreducibility makes it zero, so a halving R lies in KA∞, where A∞=Q(E_tors), [2]R=P. We show the obstruction must already occur at one fixed torsion level.

**Non-CM case.** Use Serre openness and M divisible by 2,3 with 2-adic exponent v≥2 such that H=Gal(A∞/Q(E[M])) is the full principal kernel, as in Section 1. Write V=E[2] and H_K=Gal(KA∞/K(E[M])). This is an index-at-most-two subgroup of H by restriction. The continuous homomorphism f:H_K→V, f(h)=hR−R, is equivariant under all σ∈Gal(KA∞/K). Indeed σR−R ∈ V, and h fixes V, giving f(σhσ⁻¹)=σ f(h). The subgroup is normal since its fixed field is Galois over K.

Let H_out be the product of GL₂(Z_q) at q∤M. For h∈H_K∩H_out, the commutator with such a σ is in the product of the SL₂(Z_q) for q∤M, since the other components of h are identities. Each SL₂(Z_q) is perfect (q≥5), lies in H_K, and maps trivially under f. The entire product maps trivially by continuity. Hence f(h)=σ f(h) for all σ; the mod-2 C₃ subgroup has no nonzero fixed vector, so f(h)=0.

Each odd q|M principal pro-q subgroup lies inside H_K and maps trivially into the 2-group V. At q=2, 1+2^{v+1}M₂(Z₂) is the set of squares in 1+2^vM₂(Z₂) (v≥2 allows log/exp), so lies in H_K; its squares 1+2^{v+2}M₂(Z₂) map trivially under f. Replace M by M'=4M. Any h∈Gal(KA∞/K(E[M'])) decomposes as a product of its deep 2-component, its odd exceptional components at q|M, and its outside component. The first two belong to H_K and have zero image; therefore the outside component belongs to H_K and also has zero image. In consequence R descends to K(E[M']), independent of the original m. But the fixed-modulus theorem at M' rules this out after excluding finitely many x: an ℓ-projection at ℓ=2 would vanish over K(E[M']) because a halving is already defined there. The 2-projection is therefore full uniformly in m.

**CM case.** Let F_CM be the imaginary quadratic endomorphism field. It lies in one fixed torsion field Q(E[D₀]): choose a fixed auxiliary prime at which a nontrivial endomorphism and its conjugate induce different actions on torsion (their difference is a nonzero isogeny, so cannot kill E[ℓ₀] for all sufficiently large ℓ₀). Any automorphism fixing E[ℓ₀] must then fix F_CM, by faithfulness of the endomorphism action on that torsion at the chosen prime. Enlarge L=K(E[m]) by F_CM, and view the torsion image over K F_CM. The mod-2 image contains a three-cycle, as the irreducible cubic remains irreducible over the compositum of degree dividing four. The Galois group of the enlarged torsion field over K F_CM is abelian, so an element whose mod-2 action is a three-cycle has h−1 invertible on E[2]. Sah's identity descends the hidden halving to K F_CM, contained in K(E[D₀]). But the fixed-modulus theorem at 2D₀ says that (outside finitely many u) a halving cannot already be defined over that field, as it would make its 2-projection zero. This works for both real and imaginary K.

**Necessity.** Suppose E:y²=x³+Ax+B has a rational 2-torsion point (r,0). Write X=x−r, so y²=X(X²+αX+β) with β≠0. The duplication formula gives the exact rational identity

g(U)² = x([2]U)−r,   g(U)=((x(U)−r)²−β)/(2y(U)).

For each T'∈E[2], the ratio g(U+T')/g(U) is identically a sign, as the squares agree. The resulting character of E[2] is nontrivial: otherwise g would descend along [2] to a square root of x−r in the geometric function field of E. This is impossible because div(x−r)=2((r,0))−2(O) and the degree-zero divisor ((r,0))−(O) is not principal (its Picard class is the nonzero 2-torsion point). For any non-2-torsion P with rational x, the quadratic square root of x(P)−r belongs to a cyclotomic field by Kronecker–Weber. Choose even m divisible by a conductor of that field, so it lies in Q(E[m]) by the Weil pairing. For any m-division point S, set U=[m/2]S. Then g(U) is already rational over K(E[m]) because it equals one of the two square roots. The projected 2-translation group therefore lies in the kernel of the nontrivial character, a proper subgroup. This argument applies to every such P, without any S-unit or anchoring hypothesis. It does not contradict eventual fullness at every FIXED m, since the conductor can vary with P.

Combining Sections 1–4 with this criterion proves that uniform fullness in all moduli is exactly equivalent to absence of rational 2-torsion for these torsion-anchored rational S-unit families. In the shifted-power Mordell application this is equivalent on each residue to B_r not being a rational cube. The criterion is about division fields, not squarefree values.

All results here concern the actual global division fields of varying quadratic points. They establish no frequency bound on individual prime-square divisors of b^n+c and no resolution of Erdős #1102.
