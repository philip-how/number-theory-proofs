# Prime-power elliptic division ramification and conductor ladders at every actual exterior contact

29 December 2026. AI-assisted structural arithmetic note; no priority claim. Extends the degree-p and degree-p² local theorems to every prime-power division level, including all higher actual contact depths. It does not exclude a general exact-depth-two owner.

Let N_0³+B=T z₀² be any integral Mordell row, B≠0,T>0 squarefree, P=(N_0,z₀√T) a non-torsion point on E_B:y²=x³+B over K=Q√T. Let p∤6BN_0 be a prime with h=v_p(N_0³+B)>0. The earlier [dyadic](dyadic-uniform-primitive-elliptic-twist-points.md) and [factorial](factorial-primitive-elliptic-twist-points.md) rows are examples, at every good exterior prime. The [degree-one-level division theorem](elliptic-owner-division-depth-discriminant.md) fixes notations and exact order-p formulas.

Write F for a completion of K at p and δ=e(F/Q_p)=1 for even h, 2 for odd h. Let λ be [p] when p≡2 mod3 (supersingular), with Q=p², or the connected CM isogeny [π] at the chosen p-place when p≡1 mod3, with Q=p. In the ordinary case the CM field Q(ζ₃) splits at p, so [π] is defined over Q_p. Put m₀=Q−1. The tangent coefficient α of λ has absolute p-adic valuation 1, and the reduction of λ is purely inseparable of degree Q. Its formal series starts at degree Q modulo p.

At every division level k≥1 put
    s=min(k,floor((h−1)/2)),    r=k−s.
Thus for h even, h=2e, we have s=min(k,e−1); for odd h, s=min(k,(h−1)/2). We prove an exact local algebra partition, exact rational maximal algebra discriminant, full relative ramification and conductor breaks for all levels.

## 1. The formal target and primitive torsion layers

There is a rational two-torsion point S=(x₀,0) over Q_p, where x₀³=−B is the Hensel lift of N_0 modulo p. Let S_k be its unique λ^k-preimage in E[2], rational over Q_p since λ is invertible on E[2]; its existence is immediate for [p]^k, and for [π]^k use [barπ]^k as inverse on E[2] since p odd. Translation by S_k changes the λ^k-division problem of P to the purely formal equation
    λ^k(t)=t₀,
where t₀ is the parameter of P−S. Indeed purely inseparable reduction of λ^k gives unique reduction S_k for every preimage. By the exact two-torsion contact calculation, v_p(t₀)=h/2, or normalized F valuation w(t₀)=δh/2.

For p≥5 the formal logarithm is an isometric group isomorphism on the maximal ideal of F, since w(p)/(p−1)≤2/(p−1)<1; see Silverman, *Arithmetic of Elliptic Curves*, IV.6.4. Division by λ reduces the normalized depth by δ. The definition of s is precisely the maximum number of such divisions available before reaching depth zero or finishing the requested level. Thus there is a unique base formal target t₀′ of normalized valuation δh/2−δs≥1 with λ^s(t₀′)=t₀. If r>0 its normalized depth is 1.

For j≥1 write d_j=Q^(j−1)m₀, d₀=1. Over Q_p the nonzero exact λ^j-torsion parameter has an Eisenstein polynomial of degree d_j: take the Weierstrass preparation of
    g_j(t)=λ^j(t)/λ^(j−1)(t).
This division is of formal series, since g_j(t)=g_1(λ^(j−1)(t)); its constant term is α and its reduction starts in degree d_j with unit coefficient. The quotient has precisely the exact λ^j-torsion roots in the open unit disk, all simple in characteristic zero. The distinguished polynomial is Eisenstein; the primitive parameter θ_j has v_p(θ_j)=1/d_j, and its field H_j^0=Q_p(θ_j) has total ramification d_j and residue degree one.

The derivative at a primitive parameter is
    g_j′(θ_j)=(λ^j)′(θ_j)/λ^(j−1)(θ_j).
The numerator has v_p=j by invariance of the formal differential, while the denominator is primitive λ-torsion of valuation 1/m₀. The Weierstrass unit has valuation zero there, so the exact different exponent for H_j^0/Q_p is a_j=j d_j−Q^(j−1) in its normalized valuation (and its discriminant exponent is the same).

We will need the unique ramified quadratic subfield of H_j^0. Its squareclass is independent of j. In the supersingular case E_B/F_p has trace zero, so arithmetic Frobenius squared equals [−p] on the special curve. In the usual formal parameter t=−x/y, Frobenius maps t→t^p and inversion maps t→−t (short model). Thus [p](t) reduces to −t^Q, and the quotient g_j reduces to −t^{d_j}. The constant term of the monic prepared polynomial is −p modulo p². At θ_j this gives θ_j^{d_j}/p≡1 modulo the maximal ideal; this unit is a square by Hensel and d_j is even, so √p lies in H_j^0.

In the split connected case the reduction of [π] is the composition of Frobenius and an automorphism of the good short j=0 curve; the latter acts linearly on t by a nonzero a∈F_p. Thus [π](t) reduces to a t^Q and g_j(t) to a t^{d_j}, since a∈F_p. The prepared polynomial has constant α/a modulo p². Consequently θ_j^{d_j}/p has unit residue −α/(a p), independent of j; this identifies the same ramified quadratic subfield as at level one. At level one its squareclass is −p a_p, with a_p the unit Frobenius trace of E_B/F_p, from the connected/étale character decomposition in the degree-one theorem. Hence H_j^0 contains Q_p√(−p a_p). In both cases uniqueness of the ramified quadratic subfield follows from total ramification: two distinct ramified quadratics would generate a compositum containing an unramified quadratic.

## 2. Exact algebra decomposition over the squarefree-kernel completion

The λ^k formal solutions are obtained by first allowing every λ^s-torsion shift of t₀′ and then solving the remaining λ^r equation. For the zero shift this is one branch, called j=0. If r>0 t₀′ is a uniformizer of F; hence the distinguished polynomial of λ^r(t)−t₀′ is Eisenstein of degree Q^r. Its derivative has w=δ r, so the branch has total ramification Q^r and different/discriminant exponent δ r Q^r. If r=0 the branch is the base field and this exponent is zero.

For each exact torsion level 1≤j≤s, the shifted target t₀′⊕θ_j has absolute p-valuation 1/d_j, because d_j≥4 and v_p(t₀′)≥1/2. The formal addition law has linear part t₀′+θ_j and every nonlinear term has strictly larger valuation. Over H_j=F H_j^0 this target is a uniformizer: e(H_j/Q_p)=d_j as verified below. If r>0 the remaining λ^r equation is therefore Eisenstein degree Q^r over H_j. A root generates a field containing the shifted target and hence θ_j (apply λ^r and subtract the base t₀′), so these branch extensions have no hidden factorization.

**Even h (F unramified):** H_j/F retains degree and ramification d_j and different a_j. The primitive θ_j roots are one orbit over F (the Eisenstein polynomial remains so). The branch for each j is one totally ramified field of degree Q^r d_j, with different exponent
    Q^r[(r+j)d_j−Q^(j−1)] .
Here the relative Eisenstein derivative over H_j has normalized valuation r d_j, and transitivity of different gives Q^r r d_j+Q^r a_j. The formula also holds for r=0. Together with j=0 this gives exactly s+1 field factors, whose degrees sum to Q^r(1+Σ_{j≤s}d_j)=Q^k. All are totally ramified. Summing their discriminants and using telescoping d_j gives
    d_F(k,h)= k Q^k − 2(Q^k−Q^r)/(Q−1)       (h even).

**Odd h (F ramified quadratic):** let F₀ be the unique ramified quadratic in H_j^0 just determined, independent of j. If F=F₀, the primitive torsion polynomial over F has two field factors of degree d_j/2, each totally ramified (each conjugate H_j^0 contains F, and the irreducible polynomial over Q_p splits into the two conjugate-orbits over the quadratic F). If F≠F₀, H_j^0∩F=Q_p and the polynomial remains irreducible of degree d_j; H_j=F H_j^0 is an unramified quadratic extension of H_j^0, since F F₀ contains the unramified quadratic. In this case H_j/F has ramification d_j/2 and residue degree2. Thus in either case absolute ramification d_j is unchanged, and the sum of residue degrees of the factors is2. In both cases tower transitivity through F (different exponent1) gives
    different(H_j/F)=a_j−d_j/2=(j−1/2)d_j−Q^(j−1).
Each remaining inverse branch is totally ramified degree Q^r over its H_j, with different exponent r d_j Q^r over H_j and hence total relative different over F
    Q^r[(r+j−1/2)d_j−Q^(j−1)].
Its discriminant exponent multiplies by the corresponding residue degree. The previous j=0 branch is totally ramified degree Q^r with exponent 2r Q^r. Counting both possible primitive factors or the single residue-degree-two factor therefore gives total
    d_F(k,h)=2k Q^k−(1+4/(Q−1))(Q^k−Q^r)      (h odd).

These telescoping sums use Σ_{j=1}^s d_j=Q^s−1, Σ j d_j=sQ^s−(Q^s−1)/(Q−1), and Σ Q^(j−1)=(Q^s−1)/(Q−1). They include r=0 (all preimages shifts of a base preimage) and s=0 (single fully ramified degree-Q^k Eisenstein branch).

## 3. Rational x-fiber discriminant for all levels

The degree-Q^k induced x-map of λ^k is defined over Q_p (in the selected split completion when ordinary). The fiber of x(P)=N_0 is a finite étale algebra over Q_p, whose roots correspond to the division points over F, with sign conversion for automorphisms negating P. Even h gives unramified base change, so the rational algebra exponent is precisely d_F(k,h). Odd h gives tame ramified quadratic base change; we determine the difference by inertia orbit counts and the Swan conductor.

Over F the number of inertia orbits on the fiber is 1+2s (j0 one, each j≥1 two totally ramified fields or one residue-degree-two field). Over Q_p, inertia relative to Q_p acts on each nonzero primitive torsion orbit by the sign-twisted scalar a↦χ_T(a)a. Over the maximal unramified field containing CM, primitive λ^j-torsion is a cyclic CM module of residue cardinality Q and one-generator rank over O/(λ^j). Its full scalar inertia group over Q_p up to unramified CM base has order d_j, since the primitive field is Eisenstein and the CM centralizer on this module has precisely that order. The ramified quadratic character on inertia is the unique nontrivial quadratic character of the tame scalar quotient of order m₀ (the primitive torsion fields contain the quadratic ramified extension up to unramified twist). Hence χ_T(−1)=1 if 4|m₀ and −1 otherwise. The twisted scalar map has kernel trivial in the first case and order2 in the second; write k₀=1 and2 respectively. Thus its action has k₀ orbits on each primitive level j≥1. The inverse lifts over each such target are transitive under the target's inertia stabilizer by the Eisenstein result of §2. The zero-shift branch is already a single orbit over F. Therefore over Q_p the number of inertia orbits is 1+k₀s.

For clarity, in the odd case the sign conversion after a scalar automorphism is valid with the base t₀′ because the formal inverse of t₀ by λ^s over F is unique and transforms by the sign of P; S_k is rational and equals its own negative. Thus the target torsion shift transforms exactly by χ_T times the scalar action, even when the fiber has no rational base point.

For a permutation representation of dimension D the discriminant exponent equals D−b+Sw, where b is the number of inertia orbits and Sw the Swan conductor. Restriction across a tame ramified quadratic doubles Sw (Herbrand upper numbering). Consequently d_Qp=(d_F+D+b_F−2b_Qp)/2. The exact connected or supersingular rational exponent is
    d_Qp(k,h)=k Q^k−2(Q^k−Q^r)/(Q−1)                                    (h even),
    d_Qp(k,h)=k Q^k+(Q^r−1)/2−2(Q^k−Q^r)/(Q−1)+(1−k₀)s                   (h odd).

For ordinary split p the full rational [p^k] x-fiber degree p^(2k) is the product of the two CM component fibers over F (Bezout for π^k and barπ^k). At the chosen place the connected component has Q=p, while the other component is unramified over F and has Q^k labels. Even h therefore gives Q^k times the connected discriminant exponent. For odd h, inertia on the opposite étale labels factors through the ramified sign, with linear part −1 for nontrivial sign. Choose a fixed affine origin for this involution (2 invertible on the odd primary module). Its orbits are one zero label and (Q^k−1)/2 pairs. The number of full inertia orbits over Q_p is then (1+k₀s)+(Q^k−1)(1+2s)/2: for the zero opposite label use the connected rational count, and for each pair inertia merges two copies of the 1+2s connected F-orbits. Over F the total number is Q^k(1+2s). The same Swan formula gives the full rational [p^k] maximal algebra exponent
    d_full(k,h)=k Q^(2k)−2(Q^(2k)−Q^(k+r))/(Q−1)                              (h even),
    d_full(k,h)=k Q^(2k)+(Q^(k+r)−1)/2−2(Q^(2k)−Q^(k+r))/(Q−1)+(1−k₀)s          (h odd),
where Q=p. In the supersingular case the previous formula with Q=p² is already for the full rational [p^k] algebra.

These agree at k=1 with every previous simple, exact-square, and higher-contact formula. Furthermore the [global monogenic division discriminant](elliptic-global-monogenic-division-discriminant.md) gives polynomial exponent k p^(2k)+(p^(2k)−1)h/2 at this good prime for the full [p^k] x-fiber polynomial. Subtracting the maximal algebra exponent above and dividing by two computes the exact local index at every level and depth.


## 4. Full local Kummer inertia at every division level

We now determine the entire relative translation inertia and its conductor filtration, not merely the algebra discriminant. Work after a sufficiently large finite unramified base extension of F containing the CM field locally (when inert) and killing all residue degrees. This does not change inertia or its normalized lower or upper groups. Equivalently one may work over the maximal unramified base and descend the finite calculation. Let O=Z_p[ζ₃] at inert p (unramified quadratic local ring), or Z_p at the chosen split prime, and use λ as its uniformizer (the connected π acts as p times a unit in the split ring). Its residue cardinality is Q. The λ^k kernel is free of rank one over O/λ^k: in the inert case the p-adic Tate module is free rank one over O (torsion-free rank two over Z_p), and in the split case the connected CM axis is cyclic. The original good torsion field over the unramified CM base has exact scalar inertia (O/λ^k)^×, since a primitive torsion parameter has total degree d_k and this is the whole scalar group's size. After a ramified quadratic base change its inertia is the index-two subgroup; write C_(k,δ) for the resulting scalar group of order d_k/δ.

Let L_k be the λ^k torsion splitting field over this local base and N_k the splitting field of the λ^k division fiber. If r=0, N_k=L_k (base preimage exists). If r>0 choose one inverse t of λ^r(t)=t₀′, where t₀′ has normalized depth1. It also solves the original λ^k equation. All other λ^k inverses differ by λ^k-torsion, so N_k=L_k(t). Its relative translation group W is contained in V_r=ker λ^r. We claim W=V_r and this entire group is inertia over the original L_k.

First t₀′ has no λ-preimage over L_k. Were x such a preimage, its cocycle c(g)=g(x)−x in ker λ for g∈Gal(L_k/F) (in formal group coordinates) would satisfy
    (u−1)c(g)=(g−1)c(u)
for any central scalar u, by comparing gu and ug. Choose u with nonidentity residue modulo λ; the scalar group's mod-λ image has size at least m₀/2>1. Then u−1 is invertible on ker λ, and shifting x by (u−1)^(-1)c(u) descends it to the base. But any λ-preimage of a formal target must be formal (purely inseparable reduction), and formal logarithm at normalized depth≥1 forbids dividing the depth-one target. Contradiction. This cocycle argument does not require the full torsion group's order to be coprime to p.

If the projection of W to ker λ under λ^(r−1) were zero, λ^(r−1)t would give the forbidden λ-preimage over L_k. Thus that projection is nonzero. It is invariant under the scalar image, which is irreducible modulo λ: in the nonsplit case its size at least (p²−1)/2>p−1 ensures a non-F_p scalar, and in the split case the connected module is one-dimensional. Hence the projection is full. Nakayama on the additive p-primary module gives W=V_r (λ acts as a p-unit multiple of p on the split axis). The same calculation over the enlarged unramified base proves that this full translation extension is totally ramified. We have in particular
    e(N_k/L_k)=Q^r,  e(N_k/F)=Q^r d_k/δ.
The original inertia group over F is an affine group
    I₀=V_r ⋊ C_(k,δ).
Indeed inertia is transitive on the chosen primitive λ^r fiber by W, and its stabilizer of the chosen inverse acts faithfully on torsion and has order |C_(k,δ)|, giving the scalar complement. On the full λ^k fiber choose that inverse as affine origin; V_r is the submodule λ^s ker λ^k.

## 5. Exact translation upper breaks from the Eisenstein discriminants

Any positive upper ramification group H of N_k/F is normal in I₀. Its translation subgroup H∩V_r is O-stable: in the inert case the Cartan subgroup contains a scalar with non-F_p residue, which generates the unramified quadratic ring over Z_p by reduction and Nakayama; in the split case every additive subgroup of the cyclic primary module is O-stable. Therefore H∩V_r=λ^a V_r for a unique a∈{0,…,r}.

Moreover let (b,u)∈H in affine notation. Commuting with a scalar v with v−1 a unit as above gives the translation ((v−1)b,1)∈H. Ideal stability implies b∈H∩V_r. Consequently (0,u) belongs to H, and commuting with arbitrary full translations forces (u−1)V_r⊂H∩V_r. Thus the linear part of H acts trivially modulo its translation subgroup.

For each 1≤t≤r consider the primitive depth-one λ^t fiber of t₀′, which is contained in the splitting field via multiplying the chosen λ^r inverse by λ^(r−t). Its λ^t labels are V_t=ker λ^t. The H-orbits on V_t are exactly the cosets of the image of H∩V_r=λ^a V_r, by the preceding commutator argument. There are Q^min(a,t) such cosets. This computes the permutation fixed-space dimension for every positive upper group, independent of any separate linear break.

Let β_1,…,β_r be the upper times at which the translation filtration loses its successive λ-adic levels, with β₀=0; if a jump skipped levels we would assign them the same β. The totally ramified primitive λ^t inverse field has exact discriminant exponent δ t Q^t by §2 applied at depth one. The tame contribution to the Artin conductor of its permutation representation is Q^t−1 (inertia transitive). The Swan contribution, written as an integral of the positive upper codimensions, is
    Σ_(j=0)^(t−1)(β_(j+1)−β_j)(Q^t−Q^j)
       =Σ_(i=1)^t β_i Q^(i−1)(Q−1).
Equating this to δ t Q^t−Q^t+1 and subtracting successive t gives the exact, strictly increasing translated upper break ladder:
    β_t=δ t−1+δ/(Q−1),      t=1,…,r.
Thus no levels are skipped. These are the breaks of the intersections of the upper inertia filtration of N_k/F with V_r, not yet the relative upper numbering over L_k.

## 6. Relative upper breaks over the torsion field and character conductors

The upper-to-lower transform for L_k/F can be computed directly from a primitive torsion parameter. Over the unramified CM base a scalar u≡1 modulo λ^j but not λ^(j+1), j<k, satisfies
    i(u)=v_(L_k)(u(θ_k)−θ_k)=Q^j .
Indeed the formal difference is [u−1]θ_k, an exact λ^(k−j)-torsion parameter, so its absolute valuation is 1/d_(k−j); ordinary difference agrees in valuation with formal difference because formal subtraction factors as (X−Y) times a unit at these parameters. The primitive parameter θ_k is a uniformizer. Hence the positive lower torsion breaks are Q^j−1, j=1,…,k−1, and the torsion upper breaks are j. After the tame quadratic base change δ=2 (included in the torsion field over the maximal unramified field), lower numbering is unchanged and upper breaks become δj.

Let ψ_C be the Herbrand function of L_k/F taking its upper numbering to lower. The quotient rule for upper groups gives the relative upper number of the translation break β_t as γ_t=ψ_C(β_t). On the interval δ(t−1)<u≤δt, the slope of ψ_C is m₀ Q^(t−1)/δ, and ψ_C(δ(t−1))=Q^(t−1)−1. Since β_t lies in this interval, substitution yields
    γ_t=Q^(t−1)[2+(δ−1)(Q−1)/δ]−1,    t=1,…,r.
This is the exact relative upper ramification ladder over the full level-k torsion field, independent of k once t and r are fixed. At each successive break the relative group drops from λ^(t−1)V_r to λ^t V_r.

Therefore every nontrivial relative character of exact additive order p^t has conductor exponent γ_t+1, namely
    2 Q^(t−1)                         for h even,
    ((Q+3)/2) Q^(t−1)                 for h odd.
Here the additive order is the λ-primary height: in the inert case λ=[p] and in the split connected case λ and p are associates in the local CM ring. For r=0 there are no such nontrivial relative characters.

The relative extension is abelian and totally ramified, so the conductor-discriminant formula, summing over Q^t−Q^(t−1) characters of each exact order, gives its exact different/discriminant exponent over L_k:
    d(N_k/L_k)= C_δ (Q^(2r)−1)/(Q+1),
where C_1=2 and C_2=(Q+3)/2. This is also zero for r=0. Together with the torsion-field different and the tower formula it gives the full splitting-field different over F:
    d(N_k/F)= Q^r[(k−(δ−1)/2)d_k−Q^(k−1)] + C_δ (Q^(2r)−1)/(Q+1).
These are normalized top-field different exponents, not discriminant exponents when residue degree is nontrivial. The torsion residue degrees equal those at level one: in the inert case the CM unramified quadratic is present and the extension is fully ramified over that CM base (for odd h the ramified quadratic becomes the unique torsion quadratic after CM base change); in the connected split case the unique torsion quadratic is as in §1. The proof of full relative ramification means the residue degree does not increase on adjoining the inverse. Thus multiplying the last different by that residue degree gives the exact local discriminant over F.

At k=1 and h=2 these formulas recover weak ramification (relative upper break 1, conductor2); at h=1 they recover (Q+1)/2 relative upper break and conductor (Q+3)/2. Higher levels now have an exponentially growing explicit conductor ladder; deeper owner contact h truncates the number r of nontrivial levels.

## 7. Exact global Kummer tower inertia and the largest unramified subextension

Assume now that the actual row point has full global p^k-division translation group over its full p^k torsion field, as established for the primitive dyadic rows by the [odd composite theorem](dyadic-odd-composite-division-fields.md) and the corresponding composite argument for the [factorial primitive points](factorial-primitive-elliptic-twist-points.md). This is an additional global hypothesis of this section, not required for the local formulas above. Let L=K(ζ₃,E_B[p^k]), N the global full [p^k]-division splitting field. Its relative abelian Galois group is V≅(Z/p^k)^2.

At primes above p the local calculation of §4 shows that the relative inertia group is exactly p^s V in the inert case. In the ordinary split case it is precisely p^s times the connected axis at one CM place, and p^s times the complementary connected axis at the conjugate place. The opposite étale division axis is unramified there. All other places are unramified over L: in good reduction [p^k] is finite étale (residue characteristic different from p), and in bad additive potentially good reduction multiplication by p^k is an automorphism on local points as the connected additive quotient, component of order ≤4, and formal pro-q group are all prime to p in the relevant sense. The field L contains ζ₃ and is totally imaginary.

Consequently the subgroup generated by all relative inertia groups is **exactly p^s V**, and the largest everywhere-unramified subextension of N/L has exact Galois group
    V/p^s V ≅ (Z/p^s)^2.
In particular the class group of the actual torsion field L has this quotient, so its class number is divisible by p^(2s). This counts the entire unramified portion of this particular Kummer extension, not the entire p-class group or its other extensions. For h=1,2 it has no nontrivial unramified subextension. For h≥2k+1 the entire relative tower at level k is everywhere unramified.

The relative local conductor of any global character is explicit. In the inert case a character of order p^t, 0≤t≤k, restricts to inertia with order p^max(t−s,0). It is unramified if t≤s; otherwise its conductor exponent at every owner place is C_δ Q^(t−s−1), by §6. In the split case decompose the character into the two CM-axis characters of orders p^(t₁),p^(t₂); at each CM place use the same formula with its connected component order only (and Q=p), the other component adding no ramification. Thus the full local ramification orders and the conductor filtration of the global actual Kummer extension are now determined at every level by the true owner depth.

These higher-level class and conductor statements impose precise arithmetic consequences at any actual exterior repeated owner. They do not rule out such an owner: the torsion field and ray class groups grow with p,k,T, and no contradiction with the prescribed ray quotient or its unit images is inferred. Nor is the relation an abelian extension of the original small real field without the torsion base.
