# All actual factorial owner colors: independent paired CM division and exact joint class quotient

1 January 2027. This transfers the two different CM systems from the original positive factorial row into a single bounded-degree base, proving independent relative Kummer translations and an exact joint unramified S-class quotient for **every** exterior owner, including p inert in both quadratic CM fields. Unlike the separate Fermat native split-both argument, it does not require a direct product of torsion scalar groups: one independent residual scalar suffices. It does not assert a generic owner exclusion.

Fix c0 positive, F=n!/c0 for sufficiently large n. Write F=A_4 U^4=A_8 V^8, with respective fourth- and eighth-power-free positive A_i. Write F+1=D z², D positive squarefree. Put J=Q(A_8^(1/8)) in R, w=F^(1/4)=A_8^(1/4)V², and B=J Q(ζ8)=J K_1 K_2 with K_1=Q(i), K_2=Q(√−2). Here [B:Q]=32: the polynomial X^8−A_8 is Eisenstein at any rational q∈(n/2,n] outside c0, also over Q(ζ8), as already verified in the second-CM note. Each exterior p>n is unramified in B.

Use the actual points from the previously independently audited original factorial CM all-depth towers and the new second-CM bounded-real-base construction:
[
 E_1:y²=x³-4A_4D²x,quad
 Q_1=(-4A_4U²/z², 4A_4U(1-A_4U^4)/z³),
]
[
 E_2:y²=x³-4Dx²+2D²x,quad
 Q_2=(D(w+1)^2/w, D²z(w+1)/w^{3/2}).
]
Their CM rings are R_1=Z[i], R_2=Z[√−2]. All endomorphisms and points are defined over B. The two points are on the actual original row; no smooth-scale or projected prime is involved.

Let p>n be any actual prime at exact depth h=v_p(F+1)≥1. For each i choose λ_i generating a selected prime of norm p above p in R_i when split, and λ_i=p when inert. Let e≥1 be arbitrary, T_i=E_i[λ_i^e]≈R_i/λ_i^e, L_i=B(T_i), M_i=L_i(λ_i^{-e}Q_i), and L=L_1 L_2, M=M_1 M_2. Set
[
 b=lfloor h/2floor,quad k=lfloor(h-1)/2floor,quad
 m=e-min(e,k).
]

**Theorem.** For all sufficiently large n, uniformly every p>n and e≥1,
[
 operatorname{Gal}(M/L)=T_1oplus T_2.
]
The maximal everywhere-unramified subextension inside M/L has exact Galois group
[
 (R_1/lambda_1^{min(e,k)})oplus(R_2/lambda_2^{min(e,k)}).
]
It is also split at all L-places over p and at the common original S-bank of all B-places dividing 2F(F+1) and all odd B-places dividing w+1. Thus it is an actual quotient of the ordinary S-class group of L. The quotient is equivariant for the joint torsion scalar group Gal(L/B) acting by its separate natural coordinates. If h≥3 and e≥k, this forces a quotient of exponent p^k and order p^{k(d_1+d_2)}, where d_i=1 for split and 2 for inert. In particular its p-rank is 2 for p≡1 mod8, 3 for p≡3,5 mod8, 4 for p≡7 mod8, at all actual depth ≥3 owners. For h=2 the canonical unramified quotient is trivial, but the full independent translation theorem still holds. No additional rational Selmer parity for the second curve is needed.

## 1. Previously established individual facts over the common base

Cite the published original factorial all-depth proofs:
- proofs/factorial-CM-actual-even-owner-all-depth-S-class-tower.md;
- proofs/factorial-CM-odd-depth-all-layer-class-tower.md;
and the [second-CM proof over the bounded real base](factorial-second-CM-minus8-over-bounded-real-base.md).

They prove full respective global relative translations T_i, and at each connected local p-place exact relative decomposition=inertia subgroup T_i(m)=E_i[λ_i^m], with all opposite split p-places split. Non-p ramification vanishes over L_i. The respective S-banks split there. These conclusions remain valid after extending K_1 to B and JK_2 to B. Indeed the global additional base degree divides 16 or 2, prime to p; the relative translation extension is a p-group and hence linearly disjoint from the base change over its torsion field. For local groups, B is unramified at p, so adjoining it to the local division and torsion fields, which have a totally ramified relative p-extension, preserves the exact local subgroup and total relative ramification. Non-p unramification/splitting persists under arbitrary base change. 

For completeness, the actual torsion scalar group of each curve contains full connected tame residue inertia except that split odd h for the second curve at p≡3 mod8 has the subgroup of squares in the tame residue group. The first curve at split p always has p≡1 mod4, so its odd quadratic twist is an invertible tame twist on connected inertia. For both inert cases N_0=p² and the same holds. At an opposite split p-place the good connected-half torsion is unramified, and twisting by D can introduce at most an order-two inertia image; after base extension this statement remains valid. 

The two curves over B can both be viewed as the same quadratic D-twists of fixed good-at-p curves: A_4^(1/4)=w/U is in J, so dividing the coordinates of E_1 by its corresponding square and cube gives y²=x³−4D²x. The fixed curves are thus y²=x³−4x and y²=x³−4x²+2x. This common twist at all p-places is important in the both-inert case.

## 2. Independent residual scalar in the joint torsion group

Write G=Gal(L/B), a subgroup of the product of the two finite abelian CM scalar unit groups. We claim that after possibly exchanging labels there exists an element g=(1,a) of G whose first scalar is EXACTLY one at level e and whose second scalar satisfies a−1 a unit modulo λ_2^e.

If at least one CM field splits at p, call it the first. Choose a B-place above its opposite split prime, where that first half torsion inertia has order≤2. There is a choice such that the other curve is connected at that place: if the other is inert it is connected everywhere; if both split, the two independent quadratic fields K_1,K_2 have B-places over every combination of their split primes (extend the corresponding embedding of their compositum, since J is linearly disjoint). At that place the second connected inertia has residue order≥(p−1)/2. Choose a scalar with residue not ±1, then square the joint inertia element. The first coordinate becomes exactly1, and the second squared residue remains nontrivial. This proves the claim for p≡1,3,5 mod8.

If both CM fields are inert (p≡7 mod8), both connected formal groups have residue CM ring F_{p²}. We give an elementary comparison at level one, sufficient for all e. On a good untwisted curve, every nonzero formal p-torsion point has formal parameter t of normalized valuation 1/(p²−1), by the primitive Lubin–Tate/Newton slope. Its residue inertia character in the chosen embedding O_{K_i}/p→F̄_p is exactly the character g↦overline{g(t)/t}, because the formal CM scalar [u] has linear coefficient equal to the differential image of u and higher terms of larger valuation. On the two good curves these inertia characters coincide under their differential residue embeddings: if t_1,t_2 are any such torsion parameters, their ratio is a unit, and inertia acts trivially on the residue of that ratio. This is independent of unramified local base degree or choices of t_i. The actual twist multiplies both good characters by the SAME quadratic sign of √D. The sign belongs to F_p and is unchanged by the F_{p²}/F_p conjugation. Consequently, under aligned embeddings of the two abstract scalar residue fields the actual inertia images are (a,a), and if just one differential embedding is conjugated, they are (a,a^p). In both cases a runs over full F_{p²}^×, because the individual connected twist inertia is full (odd sign power a↦a^{1+(p²−1)/2} is an automorphism since p²≡1 mod4).

These two alignments occur at two B-places over p. To see this with precise orientations, first fix identifications of both abstract residue fields with the unique F_{p²} using one embedding of K_1K_2 into Q̄_p. The embeddings of K_1K_2 into Q̄_p include ones preserving the K_1 embedding but conjugating K_2; they give different primes (the simultaneous Frobenius conjugation is the only nonidentity decomposition action in K_1K_2/Q). Each embedding extends to B. Thus the joint scalar group modulo p contains both graph subgroups just described, in the same fixed abstract residue coordinates. Multiplying their appropriate elements gives residue (1,a^{p−1}) with a chosen so a^{p−1}≠1. Lift this element to G at the finite level e; its first scalar has residue1 and hence p-power order. Raise to a sufficient p-power to make it exactly1, without killing the second nontrivial prime-to-p residue. This proves the claim also when p≡7 mod8.

The claim does not assert that the whole torsion field compositum has product scalar group. In particular the both-inert scalar fields can have a shared norm/cyclotomic quotient. We only require the displayed independent scalar.

## 3. Global translation independence

Each M_i/B is Galois; conjugation on T_i=Gal(M_i/L_i) is the usual CM scalar action. Since an element of its scalar group has residue not1, all of T_i lies in the commutator subgroup of Gal(M_i/B): for a lift σ of such a scalar a, [σ,t]=(a−1)t and a−1 is invertible. The common torsion extension L/B is abelian, so M_i∩L=L_i (every abelian subextension of M_i/B lies inside L_i). Equivalently N_i=M_i L has relative group Gal(N_i/L)=T_i.

Now N_1∩N_2 over L would give a quotient of each T_i, equivariant under G because all extensions involved are Galois over B and the relative groups abelian. Apply the independent scalar g from section 2. It acts identically on the quotient through the first group and by a scalar a with a−1 invertible through the second. The latter scalar difference also acts invertibly on any G-stable quotient: at finite λ-power level the inverse of a−1 is a polynomial in the automorphism a (or use the finite order of this invertible additive operator to preserve submodules). Thus that common quotient must be trivial. Hence N_1∩N_2=L and Gal(M/L)=T_1⊕T_2.

## 4. Exact ramification subgroup after adjoining the other torsion field

One must not assume a composite of totally ramified fields remains totally ramified. Here the local commutator argument gives exactly the needed result.

At any B-place v above p, consider a single i and its local fields. If opposite split, its relative group remains trivial after adjoining L. If connected, the exact local relative p-group for M_i/L_i is T_i(m). Its extension over B_v is Galois, with local scalar inertia containing a residue scalar different from1 as in section 1. The same commutator reasoning shows its maximal abelian local subextension over B_v lies in L_i. The full local torsion compositum L/B_v is abelian, so adjoining it preserves the exact relative local group T_i(m). To check total relative ramification after this base change, work in the local composite over B_v: absolute inertia maps onto the scalar inertia of L_i/B_v, hence has an element with a_i−1 invertible. Its commutators with T_i(m) lie in relative inertia (inertia is normal, and the commutators fix L) and exhaust this subgroup. Thus the local relative decomposition and inertia both equal T_i(m) for each connected i, now over L. It is immaterial whether the other torsion field introduces additional wild ramification.

Let H be the subgroup of T_1⊕T_2 generated by all relative inertia subgroups in M/L at all finite places. It is G-stable, since M/B is Galois. Away from p, both individual relative extensions over L are unramified, so their composite is unramified. At p, every relative local inertia/decomposition projects to a subgroup of T_i(m), hence H⊂T_1(m)⊕T_2(m). Conversely restriction of local inertia onto each quotient extension N_i/L is surjective (standard inertia functor for finite Galois local extensions), and each curve has at least one connected B-place. By the preceding paragraph, H projects onto both full T_i(m). Apply g=(1,a) and subtract the identity: (g−1)H=0⊕T_2(m) because a−1 is a unit and the projection is full. Subtracting this entire subgroup from H shows H contains T_1(m)⊕0 too. Thus
[
 H=T_1(m)oplus T_2(m).
]
This argument also treats both inert curves with no opposite p-place, and the cases where local joint inertia could have a diagonal shape. No unjustified direct-product claim on individual local fields is needed.

The fixed field of H is therefore exactly the maximal everywhere-unramified subextension of M/L. Every p-decomposition subgroup already lies in H (its individual projections lie in T_i(m)), so all p-places split there. All common S-bank places split in each individual N_i/L and hence in M/L itself. Since B, L are totally imaginary (contain a fixed imaginary quadratic), there is no real infinite ramification condition. Artin reciprocity for ordinary class groups gives the stated joint S-class quotient and its equivariant structure.

The exact order and p-rank follow from the size of R_i/λ_i^k, with norms p or p². These are independent class obligations arising from two actual original-row points. They do not provide a class-group upper bound, and imply neither generic singleton elimination nor fixed-shift squarefree infinitude.
