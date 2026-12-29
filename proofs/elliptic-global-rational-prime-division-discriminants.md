# Exact global discriminants of the rational prime-division fields attached to actual shifted powers and factorials

29 December 2026. AI-assisted arithmetic proof note; no priority claim. This computes the previously exceptional primes 2 and 3, as well as every other place away from the division prime, for the full degree-p² rational x-fiber field. It combines with the exact local contact-depth theorem at p. It is not a squarefree-infinitude or singleton-exclusion theorem.

## 1. Setting and statement

Let E_B:y²=x³+B for a nonzero integer B, K=Q(√T) real with T>0 squarefree (including K=Q for T=1), and P=(N,Y√T) for integers N,Y with N³+B=T Y². Assume P is non-torsion and primitive in E_B(K). Let p≥5 be a prime with p∤6BN and h=v_p(N³+B)>0. In particular this applies to actual exterior contact primes of the large shifted factorial or dyadic points in the [factorial primitive theorem](factorial-primitive-elliptic-twist-points.md) and [uniform dyadic primitive theorem](dyadic-uniform-primitive-elliptic-twist-points.md).

The quadratic twist with coefficient D=B T³ is

    E_D:y²=x³+D,   P'=(TN,T²Y)∈E_D(Q).

Under the K-isomorphism E_B→E_D, the x-coordinates of [p]-preimages are multiplied by T, so the rational x-fiber fields of P and P' are the same. The point P' is primitive over Q, since a rational division would pull back to a division of P over K. The complete p-division x-fiber polynomial is irreducible over Q, of degree Q=p². Its splitting group is the full affine normalizer of the order-p CM Cartan, as in the [companion local theorem](elliptic-owner-division-depth-discriminant.md). Let L be the field of any root. It has p real embeddings.

Put M=p²−1 and m=p−1. Then the exact maximal-order discriminant is

    disc L = (−1)^((p−1)/2) ∏_q q^d_q,

with the following exponents.

**At p** (the actual contact):
* h=1: d_p=(3p²−1)/2.
* h=2: d_p=p².
* h≥3, p≡2 mod3 (supersingular): d_p=p²−2.
* h≥4 even, p≡1 mod3 (ordinary split): d_p=p(p−2).
* h≥3 odd, p≡1 mod3: put k=1 for p≡1 mod4 and k=2 for p≡3 mod4. Then d_p=p²−1−k−3m/2.

These are the full rational degree-p² field exponents from the [companion depth calculation](elliptic-owner-division-depth-discriminant.md). They are maximal-order exponents rather than exponents of a chosen monogenic order.

**At q≥5, q≠p**, set

    t_q=6/gcd(6,v_q(D)).

Then

    d_q=M(1−1/t_q).

In particular a prime not dividing D is unramified. At an actual exterior prime q≠p of an original row with q∤6BN, even contact depth is erased, and odd depth gives d_q=M/2.

**At q=2**, put t=3/gcd(3,v₂(4D)). If the quadratic extension Q₂(√D)/Q₂ is unramified or trivial, then

    d₂=M(1−1/t).

If it is ramified, put b=2 when v₂(D) is odd, or b=1 when v₂(D) is even and the odd unit part of D is 3 or7 modulo8. Then

    d₂=M(1−1/(2t)+b/2).

These cases exhaust Q₂ quadratic squareclasses.

**At q=3**, write v=v₃(D), and u₀=D/3^v a 3-adic unit. Then

    d₃ = (3/4) M                              if D is a cube in Q₃,
         (23/12) M                            if 3∤v,
         (5/4) M                              if 3|v but u₀≠±1 mod9.

The cube case means precisely 3|v and u₀≡±1 mod9.

As p≥5, M is divisible by24; the displayed exponents at q≠p are nonnegative even integers and the p-exponents are odd. This also gives the exact quadratic discriminant squareclass

    disc L ≡ (−1)^((p−1)/2) p       in Q*/Q*².

## 2. Global rational twist group

Over M₀=Q(ζ₃), the torsion representation of E_B[p] lies in the centralizer C=(Z[ζ₃]/p)^×. Its full image is C when p∤6B: at the inert p completion the height-two formal torsion has Eisenstein degree p²−1; at the split completions the connected CM kernel gives full inertia F_p^× in one axis and the other is étale, so the complementary two axes generate C. This is the good-prime torsion calculation in the linked companion note.

The mod-p representation of E_D over M₀ is ρ'=χ_T ρ, where χ_T is the quadratic character of K/Q and ρ that of E_B. This still has full image C, even if p ramifies in K. Indeed if χ_T does not factor through ρ, its restriction to kerρ is surjective onto {±1}; hence the joint image is C×{±1}, and the product image is C. Otherwise χ_T gives a character χ:C→{±1}. In the inert cyclic group of order p²−1 divisible by4 every quadratic character has χ(−1)=1. In the split group F_p^××F_p^×, conjugation over Q exchanges the axes, and χ_T is invariant under that exchange. Thus χ is either trivial or the product of the two quadratic characters, again χ(−1,−1)=1. The map c↦χ(c)c from C to C is therefore injective (a possible nonidentity kernel element would be −1 with χ(−1)=−1), hence surjective.

The rational point P' has no p-division point over M₀: trace through degree2 followed by integer Bézout would give a rational division. In the split case a [π]-division point over M₀ would give a [barπ]-division point by conjugation of the CM field; combining them by Bézout in Z[ζ₃] yields a [p]-division point over M₀. Over the full torsion field M₀(E_D[p]), descent by trace through its prime-to-p degree rules out each of these divisions as well.

The translation subgroup of the p-division splitting field over the torsion field is a C-invariant F_p-subspace of E_D[p]. For inert p it is zero or full by irreducibility of the nonsplit Cartan; zero is impossible by the torsion-field descent. For split p, Cartan invariance forces a direct sum of the two axes. If one axis is missing the corresponding CM component of the division point is fixed over the torsion field, again impossible. Hence the full group over M₀ is F_p²⋊C.

The torsion field over Q contains ζ₃, since an automorphism fixing all p-torsion cannot conjugate the CM action [ζ₃] to [ζ₃²] (the difference has norm3, invertible on p-torsion). Thus over Q the splitting group lies in the affine normalizer and has twice the order over M₀, so equals that full group. The p-division fiber points have distinct x-coordinates, and fixing such a coordinate cannot negate the point since the p-multiple P' is not its negative. Therefore the rational x-fiber splitting field has this same group, and transitive translations prove degree p² irreducibility. Complex conjugation on the affine fiber is an involution, with linear part eigenvalues ±1 (determinant −1 by the Weil pairing), hence exactly p fixed labels. These are the real embeddings and give the sign.

## 3. General reduction principle away from the division prime

Work at q≠p. If E_D has good reduction, its proper smooth elliptic scheme makes [p] finite étale, so the fiber of the local point P' is unramified. If reduction is bad, j=0 integral implies potentially good and additive reduction; its formal subgroup is pro-q, the connected reduction quotient an additive q-group, and the component group has order at most4. Multiplication by p≥5, p≠q is bijective on each, hence on E_D(Q_q); choose one local p-preimage as affine origin. Inertia on the x-fiber is thus the same linear action as on E_D[p].

Over a good-reduction extension the prime-to-q torsion reduces injectively, so the inertia action can be computed by the corresponding automorphism of the special good elliptic curve. Every nonidentity automorphism ε fixing O has deg(ε−1)≤4: the degree quadratic form for elliptic endomorphisms gives deg(ε−1)+deg(ε+1)=2degε+2=4. Consequently it fixes no nonzero p-torsion point for p≥5. In all explicit good-reduction extensions below the displayed inertia action on the special curve is faithful, so the inertia group and every nontrivial ramification subgroup act freely on the M nonzero labels. A subgroup J of order u then has fixed-space dimension of its permutation representation 1+M/u.

By the conductor-discriminant formula for the permutation representation of the rational p²-degree étale algebra, if I_j are the lower inertia groups,

    d_q = Σ_(j≥0) (|I_j|/|I_0|) M(1−1/|I_j|).

This includes tame contribution M(1−1/|I_0|); it gives exact maximal-order discriminant exponents, not chosen polynomial indices. We may compute inertia after passage to an unramified extension with algebraically closed residue field, which preserves these groups.

## 4. Good-model twists at q≥5, q≠p and at 2

At q≥5 take u⁶=D over the maximal unramified field. The substitution x=u²X,y=u³Y gives Y²=X³+1, good at q. All sixth roots of units exist over this unramified field by Hensel and the algebraically closed residue field; hence the extension has tame ramification degree t_q=6/gcd(6,v_q D). Its inertia action on the good model is given by sixth-root-of-unity coordinate scaling, faithful on reduction (q∤6), so §3 gives the claimed formula, including good/unramified t_q=1.

At q=2 use instead the good model

    Y²+Y=X³          (discriminant −27).

Choose u⁶=4D and set x=u² X,y=u³(Y+1/2). This is an isomorphism to E_D since (Y+1/2)²=X³+1/4. Over the maximal unramified field the extension generated by u is the compositum of the cubic root of 4D and its square root. The cubic part is tame degree t=3/gcd(3,v₂(4D)), since units have cubic roots there. The quadratic part is precisely √D. The Q₂ quadratic classification gives either unramified/trivial or a ramified quadratic of different exponent2 for even valuation and odd unit3 or7 mod8, and exponent3 for odd valuation. For the ramified quadratic its upper break is b=d−1=1 or2. These facts also follow directly from the integral quadratic bases for odd nonsquare units and the Eisenstein quadratic when the valuation is odd. Passage to an unramified base preserves the break.

The good-model inertia action is faithful: an automorphism u↦εu with ε∈μ₆ scales X by ε² (or its inverse) and sends Y to ε³(Y+1/2)−1/2 with consistent sign conventions. For ε³=−1 this reduces to Y↦Y+1 in characteristic2, not the identity; any nontrivial cubic factor scales X nontrivially. Thus if the quadratic part is unramified, inertia is tame of order t as in the first formula. If it is ramified, I₀ has order2t, wild inertia has order2 with upper break b, and its lower break is t b. Indeed adjoining the tame cubic does not alter the positive upper filtration on the quadratic quotient (Herbrand quotient theorem), and the lower-to-upper slopes for the wild levels are 1/t. Applying §3 yields

    d₂=M(1−1/(2t)) + (tb)·(1/t)·(M/2),

as claimed.

## 5. An explicit good model at 3, including wild inertia

Work over the maximal unramified 3-adic base F. Take d³=D and u⁴=3d². Set

    x=−d+u² X, y=u³Y.

The resulting model is

    Y²=X³−(3d/u²)X²+X.

Here 3d/u²=±√3 has positive valuation, and reduction is Y²=X³+X in characteristic3, smooth since the cubic derivative is 1. Thus good reduction occurs over F(d,u). We now compute its exact ramification and faithful reduction action.

First, if 3 divides v₃(D), reduce D by a cube of a power of3 to a unit. The units ±(1+3 Z₃) are cubes exactly at ±(1+9 Z₃), by the 3-adic logarithm on 1+3 Z₃, hence the stated mod9 criterion. When D is a cube d belongs to Q₃. When not, F(d)/F is totally ramified degree3, with different exponent5 or3:
* If the valuation is not divisible by3, remove a cube factor and, in valuation2, use the reciprocal generator 3/d (after this normalization), giving an Eisenstein equation x³=3·unit. Its derivative 3x² has normalized valuation5.
* If the valuation divisible by3 is removed and the unit is not a cube modulo9, shift the generator by s=±1 matching its residue mod3. The polynomial (X+s)³−unit is Eisenstein since the constant term has valuation1; derivative 3(X+s)² has normalized valuation3.
Both Eisenstein calculations persist under an unramified base change and verify the stated cube criterion over F itself.

Over F(d), the valuation of 3d² normalized in its own field is odd (1+2v₃(d) in the cube case, 3+2v₃(D) otherwise). Hence adjoining u gives tame degree4, by the denominator of its Newton slope and the existence of fourth roots of unity and units over the unramified residue field. In the cube case this gives inertia degree4, tame. In the noncube case degree12. The total extension is Galois: it contains √3=u²/d and the base contains √−1, so it contains ζ₃; every conjugate of d is ζ₃^i d, and every conjugate of u is one of u ζ₄^j ζ₃^(2i) with consistent i, since fourth powers give the required ζ₃^(2i) factor. All are in the extension.

Faithfulness on reduction is explicit. For an inertia automorphism changing d to d', u to u', the good coordinate action has the form

    X ↦ (u/u')² X+(d'−d)/(u')²,
    Y ↦ (u/u')³ Y,

up to taking the inverse convention. If d'≠d then v₃(d'−d)=v₃(d)+1/2=v₃((u')²), so the translation is nonzero modulo3, and the automorphism is nontrivial. If d'=d and u'≠u, the nontrivial fourth-root coordinate scaling is nonidentity on reduction in characteristic3. Thus the good-model inertia group acts faithfully and the free-off-zero calculation in §3 applies.

When d∈F, the extension is tame inertia4 and d₃=(3/4)M.

Otherwise the intermediate cubic splitting field F(d,ζ₃) has Galois inertia S₃ of order6. Its degree-two ramified extension over the cubic field is tame, so its different exponent is 1+2d_cub with d_cub=5 or3 above. The Hilbert different sum is 5+2j because wild inertia has order3 and lasts through lower level j. It follows that j=3 or1, with upper break j/2=3/2 or1/2. Passing to the full degree12 inertia group preserves this positive upper break by the quotient property (the additional degree-two extension is tame and the wild inertia maps isomorphically). Its tame index is4, so its lower break is 6 or2 respectively. The conductor formula in §3 now reads

    d₃=(11/12)M + j·(3/12)·(2/3)M
       =(11/12+j/6)M.

For j=6 this is (23/12)M, for j=2 it is (5/4)M, proving the claimed cases.

This completes the exact non-division-prime contributions including wild primes 2 and3. The local contact calculation at the division prime supplies the remaining exponent. These field discriminants (and any known monogenic index comparators) detect the parity and depth of genuine prime contacts but do not prohibit a square divisor; indeed even contacts q≠p are explicitly erased at their own places.
