# Actual Fermat even-depth owners force a CM half-division ray-class obstruction

31 December 2026. AI-assisted global necessary condition, using the congruent-number CM point and audited all-depth Kummer calculations. Unlike the full p-primary discriminant, this extracts a condition on every global unit of a smaller tame-degree field, or a class-group eigenspace at deep owners. It does not rule out an arbitrary isolated owner: the corresponding unit congruence has not been contradicted for all actual twists.

Let n=4k, U=2^k and U^4+1=Tz² with T odd squarefree >1. The previous theorem gives the non-torsion rational point Q=(-4U²/z²,4U(1−U⁴)/z³) on E=E_{2T}:y²=x³−4T²x. Fix an actual even-depth owner p∤T, p^b||z with p≡1 mod4. Work over K=Q(i), with split p=πbarπ in Z[i]. Fix the CM identification such that [π] acts on the invariant differential by π, and let \(L=K(E[\pi])\), a cyclic extension of degree p−1. The prime \((\pi)\) of K is totally ramified in L, with unique prime P over it. Denote by \(\chi:\operatorname{Gal}(L/K)\to\mathbb F_p^\times\) the faithful action character on E[π].

**Theorem.**
1. At exact depth two, b=1, every unit \(u\in\mathcal O_L^\times\) satisfies
\[
                    u^{p-1}\equiv1\bmod P^2.
\]
Consequently any single L-unit violating this congruence excludes this actual exact-depth-two owner.
2. For b≥2, assume p²>Cn for the absolute constant in the prior fixed-curve height theorem (in particular this holds for every sufficiently large full native rank ord_p(2)=2n). Then \(\operatorname{Cl}(L)/p\) has a nonzero χ-eigenspace under Gal(L/K). Thus the p-class group has an unavoidable specified nontrivial representation, not just an unspecified factor p.
3. At b=1 the χ-eigenspace of the ray class group modulo P², reduced mod p, has a quotient whose local inertia is nonzero and which is represented by actual half-division of Q. This is the direct reason for the unit constraint in (1).

The point and local depth are the ones from the independently audited Fermat congruent curve construction. No all-good, ordinary residual factor bound, or class-number conjecture is assumed.

## 1. The tame half-torsion field and good reduction away from p

At the prime \((\pi)\), \(\mathcal O_K\) completes to Zp, and E has good ordinary reduction because p∤2T. Its split CM Tate module has two rank-one lines, one connected and one étale. The connected line is the π-primary line under the chosen differential convention, and the other line is étale/unramified. The determinant is the p-adic cyclotomic character, so the connected inertia character is cyclotomic. In particular inertia acts on E[π] through all Fp×. Since over K the CM endomorphisms are defined and E[π] is one-dimensional over Fp, the global action cannot be larger than Fp×. Thus L/K is cyclic of degree p−1, inertia at \((\pi)\) is all of it, and P is unique and totally ramified. At the opposite prime \((\bar\pi)\), the roles are interchanged: [π] is étale on the good integral model, and E[π] is unramified. These statements also show \(E(K)[p]=0\), because each separate CM p-line is moved by some inertia (at its own split prime).

At any finite place of K not dividing p, the curve has potentially good reduction: it is a quadratic twist of the fixed j=1728 curve. Its π-adic inertia character therefore has finite image in Zp×, of order dividing p−1 (Zp× has no nontrivial finite p-primary subgroup for odd p). Reduction mod p is injective on this finite image. Over L the reduction mod π is trivial by definition of L, hence the entire π-adic inertia character is trivial at all such places. The other Tate line has inverse inertia character because the determinant cyclotomic character is unramified away from p. Thus after adjoining E[π] the full Tate module is unramified at all these places; the good-reduction criterion gives good reduction of E over their completions of L, including places over 2 and primes of T. In particular multiplication by π there is étale on the good elliptic scheme, since its degree is p prime to the residue characteristic.

## 2. The global π-division class is nontrivial

At b=1, the actual local formal parameter depth \(v_p(t(Q))=1\) implies Q is not π-divisible in E(K_(π)). To see this, reduction of [π] has inseparable degree p and kernel consisting of the identity on the geometric reduced fiber, because [π] is the connected height-one isogeny. A local preimage of the formal point must therefore be formal. The formal logarithm over Qp takes such points to pZp, and acts on [π] by multiplication by π, so the local image has depth at least two. Contradiction. Hence Q is not π-divisible over K.

At b≥2 the height hypothesis assures that Q is not p-divisible over Q, by the fixed-curve degree-two Northcott argument established in the prior note. If Q=[π]R for R∈E(K), its rationality gives Q=[barπ]barR by conjugation. Choose \(a,b'\in\mathbb Z[i]\) with \(a\pi+b'\bar\pi=1\). Then \(Q=[p](a\bar R+b'R)\). Such a K-rational p-division point must be rational, because its difference from its conjugate is K-rational p-torsion and \(E(K)[p]=0\) from §1. This contradicts the height-bound nondivisibility. Thus Q is not π-divisible over K in either stated range.

Nondivisibility persists over L, since [L:K]=p−1 is prime to p: if Q=[π]R_L, summing the L/K conjugates of R_L provides a K-point whose π-multiple is \((p-1)Q\), and \((p-1,\pi)=1\) in the CM ring, so Bézout combines it with Q to give a K-rational π-preimage. Consequently if R is a π-preimage of Q, the field \(M=L(R)\) is cyclic of degree p over L: differences of preimages are E[π]⊂E(L), and the translation Galois subgroup is nonzero. It is Galois over K, and conjugation by \(\sigma\in\operatorname{Gal}(L/K)\) acts on \(\operatorname{Gal}(M/L)\) by multiplication by χ(σ), as follows directly from its translation action on the preimage torsor.

## 3. Exact conductor at the actual owner; all other places unramified

At places of L of residue characteristic not p, §1 gives good reduction, and [π] extends to a finite étale isogeny of the good elliptic scheme. Properness extends Q to a section, so its preimage is finite étale over the valuation ring: adjoining it is unramified. At any place over \((\bar\pi)\), [π] is the étale p-isogeny of the good ordinary model, and the identical argument applies. There are no real ramified places because K is imaginary.

It remains to analyze the unique place P. The base completion of K at (π) is Qp and L_P/Qp is totally ramified of degree p−1. At b≥2 the rational formal logarithm shows that Q is π-divisible already over Qp: \([\pi]\) maps formal pZp to p²Zp exactly under the log, and the parameter depth of Q is b≥2. All π-preimages then belong to L_P because the torsion is there. Thus M/L is unramified at P as well (indeed split).

At b=1, the formal parameter of a preimage R has valuation 1/p by height-one Weierstrass preparation of \([\pi](t)-t(Q)\); its monic prepared degree p polynomial is Eisenstein (constant of valuation one, all lower coefficients p-divisible, mod p first nonzero degree p). Thus the non-Galois division field over Qp is totally ramified of degree p. Its compositum with the prime-to-p degree L_P has degree p(p−1) over Qp and is totally ramified: the ramification degree must be divisible by both p and p−1; the upper degree bound is their product. This is precisely M_P since all other preimages differ by the π-torsion.

For any nonzero π-torsion S over L_P, \(v_p(t(S))=1/(p-1)\) by the height-one first-level torsion calculation. Let \(w=t(S)/t(R)\), of valuation \(1/[p(p-1)]\), a uniformizer of M_P over Qp. A nontrivial automorphism over L_P sends R to R+S' with S' a nonzero π-torsion point. The parameter difference \(t(R+S')-t(R)\) has valuation \(1/(p-1)\), by the formal difference law; both preimage parameters have valuation 1/p. Hence
\[
 v_p(\sigma(w)-w)=\frac{2}{p-1}-\frac2p
                 =\frac{2}{p(p-1)}.
\]
In the normalized valuation of M_P this is exactly two for every nonidentity automorphism. The cyclic p-extension of L_P has sole lower and upper jump one, hence conductor exponent two. In particular its inertia is the whole degree-p translation group.

## 4. The ray-class obstruction

For b≥2, M/L is unramified at every finite place and there are no real places. By global class-field theory its cyclic group C_p is a quotient of the ordinary ideal class group Cl(L). This quotient is Gal(L/K)-equivariant by naturality of reciprocity, with the character χ proved in §2. Consequently Cl(L)/p surjects onto the one-dimensional χ-representation; since the base group order p−1 is prime to p, its Fp-representations are semisimple and the χ-eigenspace is nonzero. This is the asserted class-group requirement.

For b=1, the extension M/L has conductor exactly P², and by class-field theory its order-p Galois group is a quotient of the ray class group Cl_{P²}(L), again equivariant for χ. Its ramification is nontrivial at P. The exact ray sequence is
\[
 \mathcal O_L^\times \longrightarrow
    (\mathcal O_L/P^2)^\times \longrightarrow
    \operatorname{Cl}_{P^2}(L) \longrightarrow
    \operatorname{Cl}(L) \longrightarrow 1.
\]
The residue field is Fp because L/K is totally ramified of degree p−1 at (π), hence the local group in this sequence has order p(p−1). Its unique p-primary subgroup is the order-p group U_1/U_2. Its image in the ray class group must be nonzero: otherwise every cyclic degree-p ray quotient has trivial inertia at P, contrary to M/L. Therefore no global unit can have a nonzero p-primary component mod P². Raising a unit to p−1 kills the prime-to-p component and is invertible on the p-primary component. We conclude
\[
               u^{p-1}\equiv1\bmod P^2
               \qquad(u\in\mathcal O_L^\times)
\]
as claimed, and the surviving local p-line maps onto the actual χ-quotient.

This argument uses only the finite tame-degree field L, rather than the much larger full division fields. It gives a potential direct contradiction at exact depth two via one explicit unit of L whose first local digit is nonzero. We do not exhibit such a unit for every varying actual twist T; in fact the proven condition says it cannot exist on an actual owner. The unrestricted singleton obstruction remains open.


# The actual Fermat half-division extension splits throughout the cofactor support

31 December 2026. AI-assisted strengthening of the half-division ray-class obstruction. It replaces all global units by all S-units supported at the actual bad cofactor and, at deeper owners, the ordinary class group by the class group with the bad prime classes removed. Still no unconditional contradiction for the unrestricted native owner.

Retain the setting and fields \(K=\mathbb Q(i)\), \(L=K(E[\pi])\), \(M=L(\pi^{-1}Q)\) from the preceding half-division note. Thus E=E_{2T}, U=2^k, U^4+1=Tz², and Q=(-4U²/z²,4U(1−U⁴)/z³). For actual owner p∤T, p^b||z, assume b=1 or the previous high-rank p²>Cn condition guaranteeing nontrivial global half-division. Let S be the finite set of all primes of L above rational 2T, disjoint from P over (\pi). Write \(\mathcal O_{L,S}\) for the S-integer ring.

**Theorem.** Every prime in S splits completely in M/L. Hence:
- If b=1, every S-unit \(u\in\mathcal O_{L,S}^\times\) has \(u^{p-1}\equiv1\bmod P^2\). Units here may have nonzero valuations at **any** primes of the actual squarefree cofactor T or over 2.
- If b≥2, the quotient \(\operatorname{Cl}(L)/(\langle[\mathfrak q]:\mathfrak q\in S\rangle+p\operatorname{Cl}(L))\) has a nonzero χ-eigenspace. Equivalently the S-class group modulo p has the specified nontrivial representation.

## 1. Splitting at odd primes of the cofactor

Let q be an odd rational prime dividing T, and let v be any place of L above q. At q≠p the earlier half-division proof gave good reduction of E over L_v. Over the unramified extension of L_v of degree at most two adjoining sqrt(2T), the quadratic twist E_{2T} is isomorphic to E_1:y²=x³−x. This extension is indeed unramified: E_1 has good reduction away from 2, and the inertia of its quadratic twist is precisely the twist character times the unramified prime-to-q Tate character. Since E has already acquired good reduction over L_v, that twist character is trivial on inertia. Equivalently one may use the inertia character of the π-adic CM line, on which twisting by a quadratic character multiplies that character by ±1, and whose reduction is faithful on finite prime-to-p inertia.

Under the isomorphism the scaled x-coordinate of Q is
\[
                     -\frac{2U^2}{U^4+1}.
\]
Its v-adic valuation is strictly negative because q|T and q∤2U, so the point on the good integral E_1 is in the formal group (coordinates of points with nonidentity reduction on a good integral Weierstrass model are integral). Since q≠p, the endomorphism [π] is a unit on the formal group: its linear coefficient π is a local unit, and its integral formal power series has an integral compositional inverse. Thus Q has a unique formal π-preimage on the untwisted good model over that unramified extension.

This formal preimage descends to L_v on E_{2T}. Indeed the Galois descent action on E_1 is the ordinary local Galois action composed with at most the sign involution, preserves its formal subgroup, commutes with [π], and fixes the displayed image of the original Q in the twisted sense. Therefore it fixes the unique formal preimage in the same descent sense. This gives one π-preimage over L_v; all the others differ by π-torsion already rational over L_v. Thus M/L splits at v, not just unramifies.

## 2. Splitting at the prime over 2

Over any completion of K above 2, the original integral (possibly bad) Weierstrass equation of E_{2T} has its standard formal group at infinity. By the earlier point construction, adding the rational 2-torsion point (0,0) to Q gives, up to the irrelevant simultaneous sign convention for the y-coordinate, a point
\[
         X'=T^2z^2/U^2,\qquad
         Y'=T^2z(1-U^4)/U^3.
\]
Both T,z and 1−U^4 are 2-adic units, so the formal parameter \(-X'/Y'\) has valuation k>0. The displayed negative x and y valuations −2k,−3k (for rational v2 normalized by v2(2)=1) certify this point lies in the formal group at infinity of that integral equation.

The CM generator [i] acts on these coordinates by \((x,y)\mapsto(-x,iy)\), preserving the integral formal group over the local ring of K. Integer multiplication is integral too, so every CM endomorphism [π] is integral on this formal group. Its derivative is π, a unit at 2 because its norm is the odd prime p. Therefore its formal power series has integral compositional inverse, and P'=Q+(0,0) is π-divisible over K_2. The rational 2-torsion group is preserved and [π] acts invertibly on it (π is coprime to 2 in Z[i]); thus (0,0) is also π-divisible there by a 2-torsion point rational over K. Subtracting the two preimages shows that Q has a π-preimage over K_2, hence over every completion of L above it. As before its π-torsion already lies in L, so every such place splits completely in M/L.

## 3. Consequences for S-units and S-class groups

At b=1, the exact conductor P² theorem realizes M/L as a cyclic order-p ray class quotient with local inertia at P nonzero. The Artin symbols of all primes in S are identity by §§1–2. A principal fractional ideal (u) with u an S-unit is supported entirely on S, so its ideal Artin symbol is also identity. Since P∉S, the residue of u in \((\mathcal O_L/P²)^\times\) is defined locally (S-denominators are units at P). Reciprocity identifies its local ray image with the inverse of its ideal Artin image. That image is therefore identity. The p-primary local subgroup \(U_1/U_2\) is cyclic of order p and maps injectively onto the nonzero relative inertia in M/L, so u has trivial p-primary component in this local residue. Equivalently \(u^{p-1}\equiv1\bmod P²\).

At b≥2, M/L is everywhere unramified. Its class group quotient of order p kills the classes of all primes in S by complete splitting. Hence the unramified χ-representation persists in the S-class quotient mod p; semisimplicity for Gal(L/K) of order p−1 gives the exact eigenspace statement.

The stronger unit restriction now allows every algebraic S-unit whose nonzero valuations lie only over the actual bad cofactor or 2, not just ordinary units. The theorem provides a potential concrete exclusion criterion: exhibit such a unit with a nonzero first P-adic digit in its p-primary residue. Simple homogeneous torsion-coordinate ratios tend to have first correction of degree at least four at a split j=1728 formal point, so they do not immediately yield this contradiction. No claim of a universal violating S-unit is made.


# The actual Fermat half-division field splits the entire neighboring cyclotomic rank bank

31 December 2026. AI-assisted addendum to the two audited half-division ray-class and cofactor S-unit results. This is a direct link to the ordinary sibling and all lower-rank layers of the actual repeated owner, not just the bad reduction cofactor. It still leaves unrestricted native owner existence open.

Retain \(n=4k,\ U=2^k,\ U^4+1=Tz^2\), point Q on E_{2T}, actual even-depth owner p∤T with p^b||z, and \(K=\mathbb Q(i),\ L=K(E[\pi]),\ M=L(\pi^{-1}Q)\). As before assume b=1 or the absolute p²>Cn high-rank bound for b≥2. Let P be the unique prime over (\pi) in L. Let \(\mathcal S\) be all primes of L above rational primes q≠p dividing
\[
                 2(2^{2n}-1)=2(U^8-1).
\]
Thus \(\mathcal S\) includes the whole actual plus-row factor bank other than p, every earlier cyclotomic factor of \(2^{2n}-1\), and 2. In particular it includes all ordinary sibling factors of the actual native degree-2n cyclotomic row, as well as all proper-rank companions.

**Theorem.** Every prime of \(\mathcal S\) splits completely in M/L. Consequently at b=1 all \(\mathcal S\)-units satisfy \(u^{p-1}\equiv1\bmod P^2\); at b≥2 the \(\mathcal S\)-class quotient mod p has a nonzero χ-eigenspace. The same Gal(L/K)-equivariant ray or class quotient as before represents the actual half-division extension.

## Proof

The audited preceding cofactor S-unit note already proves splitting at every place above 2T. If q≠p divides U^4+1 but not T then q|z, q is odd, q∤U, and E_{2T} has good reduction at q. The Q coordinate \(x=-4U^2/z^2\) has strictly negative valuation, so Q lies in the formal subgroup at good reduction. The endomorphism [π] is invertible on this formal group, its derivative π being a local unit since q≠p. Therefore Q has a π-preimage locally over K, and every π-preimage rational over the completion of L since the torsion is there. Splitting follows. This includes additional repeated factors distinct from p and needs no singleton assumption.

Now let q be odd dividing U^4−1. It is automatically distinct from p and coprime to Tz, since gcd(U^4−1,U^4+1)=1 away from 2, so E_{2T} has good reduction there. The point
\[
                 Q=(-4U^2/z^2,\ 4U(1-U^4)/z^3)
\]
has y-coordinate zero mod q. Its x-coordinate is a nonzero residue and satisfies
\[
     x(Q)^2=\frac{16U^4}{z^4}\equiv\frac{16}{z^4},
     \qquad
     (2T)^2=\frac{4(U^4+1)^2}{z^4}\equiv\frac{16}{z^4}\pmod q.
\]
Hence Q reduces to one of the two rational 2-torsion points \((\pm2T,0)\), with sign chosen according to its residue. Subtract that rational torsion point to obtain a rational point formal at q. Its formal π-preimage exists uniquely since π is a q-adic unit. The chosen 2-torsion point also has a rational π-preimage over K because π is coprime to 2 in the CM ring and the full 2-torsion is K-rational. Adding these preimages gives a single π-preimage of Q over each completion of K at q. Every π-preimage therefore belongs to the respective completion of L, which proves complete splitting at all its places.

The two cases exhaust the newly included primes, since \(U^8-1=(U^4-1)(U^4+1)\). Together with the earlier splitting at 2T they prove the claim. The statements on S-units and class groups follow exactly as in the audited cofactor S-unit proof: any S-supported ideal has trivial Artin symbol, and at b=1 the local inertia of \(U_1/U_2\) is injective into the actual cyclic degree-p extension of conductor P². At b≥2 it is everywhere unramified, hence factors through the class group killing the S-prime classes. The χ character of the target is unchanged.

More generally, for any other good prime q≠p at which some integer m prime to p has [m]Q formal, the same conclusion holds: [π] is invertible on the formal subgroup, so [m]Q=[π]R for a local point R; Bézout in Z[i] between m and π then gives a local π-preimage of Q. This elementary generalized criterion does not assert that arbitrary later dyadic rank descendants satisfy the condition. The explicit whole-rank-bank conclusion above uses the actual congruent curve coordinates and exact reduction to formal or 2-torsion for every factor of \(2^{2n}-1\).

The restriction now couples an actual native p to the entire proper-order bank of the same rank, through the actual splitting of the half-division extension. To exclude an exact depth-two owner it would suffice to find a non-primary S-unit with support on this rank bank, or show that the ray quotient is generated by classes forced to split. Neither is proved universally here; all statements remain necessary conditions for actual even-depth owners.
