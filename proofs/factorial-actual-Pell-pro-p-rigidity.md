# Nonabelian pro-p rigidity and quadratic-involution presentation at actual factorial Pell owners

2 January 2027. AI-assisted partial result. Uses as INPUT the previously published pointwise signed primitive-Pell and exact abelian class-field theorem, [factorial-valuation-residue-mass-primitive-pell.md](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-valuation-residue-mass-primitive-pell.md), Sections 4–5. It does not repeat the abelianization computation as a new result. New consequences are exact nonabelian procyclicity in its class-prime-to-p low-depth corridor, nonabelian tame-source exclusion, and the equivariant generator/relation structure at larger depth. The standard group-theoretic and cohomological inputs are identified. This constrains the actual product quadratic, not a chosen companion field; it does not exclude an actual squareowner.

## 1. Actual quadratic and prior abelian input

Fix c>=1 integer and s∈{+1,-1}, large n. Put F=n!/c (integer), F=D A², F+s=T z² with D,T positive squarefree. D>1 and log D=(log2+o(1))n. Let p>n be an actual exterior prime of N=n!+s c with depth h=v_p(N)>=1. Set e=floor(h/2), t=floor((h-1)/2). Define the actual product quadratic E=Q√(DT), with the exact-square case T=1 taken separately below.

For T>1 the cited prior theorem proves for every sufficiently large n, both signs, the literal unit beta=(A√D+z√T)² is the primitive positive norm-one generator; there is no norm-minus-one unit. Its regulator is log(4F)+O(1/F). The local anti-regulator index in the intrinsic p-adic principal unit lattice is exactly p^t, both even unramified h and odd ramified h, and the class-number bound is h(E)≪sqrt(DT). In particular the cited theorem proves the exact conjugation-equivariant abelian sequence, writing G for Gal(maximal pro-p extension of E unramified outside p / E), tau for quadratic conjugation, and C_E=Cl(E)(p):

    (G^ab)^+ ≅ Z_p (cyclotomic),
    0 -> Z/p^t -> (G^ab)^- -> C_E -> 0.                               (1)

The class group is anti under tau; the finite anti group need not split. The class-number cutoff

    p^(e+1) > C_c sqrt(D(F+s))                                         (2)

for sufficiently large fixed constant C_c ensures C_E=0, using z divisible by p^e.

Exact-square T=1 is permitted here without assuming Brocard resolved. In that case E=Q√D, h is even, and the same beta is an integral positive norm-one unit. If beta=eps^m for primitive positive norm-one eps, then eps−eps^(-1)>=sqrt D (write eps=(u+v√D)/2), so log eps >=(1/2)log D, while log beta=O(n log n). Hence m=O(log n)<p, p∤m. The direct expansion (−s)beta=1−2s(F+s)−2sAz√D has exact local depth e, so log eps also has exact depth e. The ordinary regulator is at least half log eps, hence ≫n, giving h(E)≪sqrt D by the standard real quadratic class formula and log discrim=O(n). Thus (2) suffices also here, and the same abelian sequence (1) follows by the local log lattice calculation (unramified p, anti lattice p√D Z_p, global anti log depth e, norm-minus-one if present changes only the p-unit factor two). This exact-square paragraph is the small extension needed because the cited primitive theorem deliberately assumes T>1.

## 2. Nonabelian procyclicity in the low-depth high-owner corridor

At h=1 or 2, t=0. In corridor (2) the prior abelian theorem gives G^ab ≅Z_p, exactly the cyclotomic quotient. Then G ITSELF is procyclic: every finite p-group quotient has cyclic abelianization, and a finite p-group with cyclic abelianization is cyclic by the elementary Burnside basis theorem (its Frattini quotient has dimension <=1). The inverse limit of cyclic quotients is procyclic. Since G already surjects the infinite cyclotomic Z_p group, it is precisely Z_p.

Consequently at an actual exact-square-depth exterior owner h=2 in corridor (2), EVERY finite Galois p-extension of the actual product quadratic unramified outside p is cyclotomic, including any proposed nonabelian tower. The same conclusion holds at high simple exterior owners h=1 satisfying (2); they are not being called squareowners. This is a new consequence of the prior abelian theorem, not a separate proof of its unit or regulator result.

## 3. Nonabelian tame support exclusion, including every literal source and small cofactor prime

Let S0 be the set of all literal rational primes q<=n. One may enlarge it by any primes q!=p satisfying q^f !=1 modp at every E-place above q, f<=2 being the rational residue degree. This includes every q<p for all large p since q−1 and q+1 are <p for primes q<p (q=p−1 impossible). In particular all rational prime factors q!=p of the actual cofactor N/p^h are allowed if p is the largest rational prime factor of N, or if p^(h+1)>N (making N/p^h<p). If p is only the largest REPEATED factor, larger simple q may violate the condition; we do not conflate these cases.

No finite Galois p-extension of E can ramify at any such place q!=p, EVEN NONABELIANLY. Its local decomposition group is a finite p-group. Wild inertia at residue characteristic q is a q-group, hence trivial here; the remaining tame inertia is cyclic of p-power order. If nontrivial, the local Frobenius conjugation relation on it is multiplication by q^f (or inverse under opposite Frobenius convention). The Frobenius lift lies in a p-group, so its induced action on cyclic inertia modulo its pth powers has p-power order. But multiplication by q^f modp has order dividing p−1, hence must be trivial. This would give q^f=1 modp, contrary to the assumed condition. Thus inertia is trivial. This argument requires no abelian class-field or omega Kummer descent premise.

It follows the maximal pro-p extension with allowed support p plus every literal source and every such cofactor prime is exactly the original G-extension. Combining with Section 2, at a high exact squareowner in (2) with largest-prime (not just largest-repeated) hypothesis or the explicit residue condition on all extra cofactor primes, even arbitrary nonabelian p-towers using this two-sided support cannot furnish a noncyclotomic extension of the actual E. If additionally one actual source q has Fermat depth one, its Frobenius is nontrivial in the first cyclotomic p-layer (residue degree f<=2 prime to p preserves the nonzero Fermat quotient), so imposing complete splitting at that place makes even the allowed cyclotomic supported pro-p extension trivial. This non-Wieferich source condition is not automatically proved in corridor (2); the separate pointwise prime-product concentration only guarantees it at a smaller height range.

## 4. Exact generator and relation characters, at all depths

Write T_E=(G^ab)^-, a finite group from (1). As a standard external input use the global Euler-Poincare formula for the maximal pro-p extension unramified outside all p-primes, for odd p: cohomological dimension <=2 and

    1 - dim H^1(G,F_p) + dim H^2(G,F_p) = -r_2(E).

See S. Fujii, Osaka J. Math. 45 (2008), 41–60, [equation (1), p.41](https://ir.library.osaka-u.ac.jp/repo/ouka/all/10271/ojm45_01_02.pdf#page=2), stated there for arbitrary number field k with references to NSW Sections 8 and 10. Here E is real quadratic, r_2(E)=0. Put u=d_p(T_E)=dim_Fp(T_E/p T_E). By (1) the generator rank is d(G)=1+u, hence relation rank r(G)=u. We can also determine the tau eigenspaces of both cohomology groups.

For H^1(G,F_p) the plus dimension is one (cyclotomic), the minus dimension u, by duality with G^ab/p. For H^2, consider the equivariant coefficient exact sequence with trivial action

    0 -> F_p -> Q_p/Z_p ->^(p) Q_p/Z_p -> 0.

Its cohomology sequence injects H^1(G,Q_p/Z_p)/p into H^2(G,F_p). The first group is the cokernel of multiplication by p on Hom_cont(G^ab,Q_p/Z_p). The plus component Q_p/Z_p is p-divisible and contributes zero; the anti component is T_E's finite dual and its quotient by p has dimension u. The injection is therefore an isomorphism by the already computed relation rank u. In particular

    H^2(G,F_p) is entirely tau-anti.                                 (3)

This proof uses the Euler characteristic, not any extra vanishing/Leopoldt hypothesis for H^2(G,Q_p/Z_p). The trivial coefficient actions used here have the same involution functoriality throughout.

Consequences: cup products of two anti degree-one classes are plus and hence zero in (3); likewise plus-plus products vanish (also by alternating graded commutativity at p odd). Only mixed cyclotomic/anti cup products can be nonzero. Thus all genuinely anticyclotomic pairs have zero cup obstruction in this full ramification group, at every actual depth and class group.

In corridor (2), if t>=1 then u=1 by (1), so G has exactly two minimal generators and one defining relation. The mod-p Bockstein anti character is nonzero if and only if t=1: use 0→F_p→Z/p²→F_p→0, where the anti nonzero homomorphism G→F_p cannot lift to Z/p² when its anti abelian factor is C_p, but can lift when that factor is C_(p^t) with t>=2. The cyclotomic character always lifts. For t=1 the nonzero anti Bockstein already spans H². For t>=2 the entire Bockstein is zero; the mixed cup product may or may not vanish, and we assert neither without further arithmetic input.

## 5. Exact equivariant one-relator presentation and cyclic metabelian module in higher-depth class-free case

Continue in corridor (2) with t>=1. Since E/Q is quadratic and the maximal pro-p extension is stable under conjugation, Schur–Zassenhaus (or inverse limits of complements in its finite p-by-2 quotients) allows choosing an order-two automorphism tau of G inducing quadratic conjugation. In the Frattini quotient G/Phi(G) its eigenspaces have dimensions one and one. Choose a cyclotomic lift x fixed by tau and an anti lift y inverted by tau. Here the plus lift is possible by coprime fixed-point lifting: in a finite p-group with order-two automorphism, a fixed coset modulo an invariant normal subgroup has a fixed representative (conjugacy of the two complements in the semidirect product of the subgroup with the involution); compact inverse limits give the same statement for pro-p groups. For the minus lift, if u lifts a nonzero anti Frattini class, y=u tau(u)^(-1) gives tau(y)=y^(-1) and represents twice that nonzero class, still a generator. Thus x,y topologically generate G. Rescale x by a Z_p-unit if desired so its cyclotomic image is a chosen topological generator.

Take free pro-p group P on X,Y, tau(X)=X, tau(Y)=Y^(-1), mapping equivariantly and minimally onto G by the chosen lifts. Write R for the kernel. In a minimal presentation the relation vector space R/(R^p[R,P]) (closed subgroups understood) is dual to H^2(G,F_p) by the five-term sequence, equivariantly. It is one-dimensional and anti by (3). If v lifts its generator, rho=v tau(v)^(-1) lifts twice that generator and satisfies tau(rho)=rho^(-1). Hence R is the closed normal subgroup generated by this single anti relator: the pro-p normal-generation form of the Frattini/Nakayama argument applies to the relation module (if the normal closure of the lift were smaller, pass to a finite p-group quotient in which the remaining normal subgroup is nontrivial; its quotient by p-powers and ambient commutators is nonzero, contradiction).

Thus there is an actual presentation

    G = <X,Y | rho>_pro-p,
    tau(X)=X, tau(Y)=Y^(-1), tau(rho)=rho^(-1).

The image of rho in P^ab=Z_p X ⊕ Z_p Y is (0,u_0 p^t) for a p-adic unit u_0. This follows exactly from G^ab=Z_p (plus) × C_(p^t) (minus), since the chosen Y is a minus generator modulo p and therefore maps onto the full cyclic anti group, and the closed normal relation image is generated by the displayed relator. In particular the anti relator has exact abelian power index p^t, detected by the arithmetic owner depth.

As a useful further form, let H be the kernel of G→Z_p of the cyclotomic tower. The maximal abelian pro-p quotient H^ab is a cyclic module over Lambda=Z_p[[T]], with T acting as conjugation by X minus identity. More exactly

    H^ab ≅ Lambda/(f(T)),   f(0)=u_0 p^t.

To justify without assuming G metabelian: in the free pro-p P, the kernel of P→Z_p (X→generator, Y→0) is the closed normal closure of Y. Its abelianization is the free compact rank-one Lambda module, with generator Y and action by X. One elementary universal-property proof uses the semidirect product Lambda ⋊ Z_p: the free group maps to it by Y→1 and X→generator; in the quotient of P by commutators of its cyclotomic kernel, that kernel is abelian and topologically generated by X-conjugates of Y, giving a surjective continuous Lambda module map in the reverse direction, inverse because both maps send the cyclic generator to itself. The extension by Z_p splits via X. The relator lies in that free cyclotomic kernel; its abelianized image is f(T) times Y. Killing its closed normal closure in the abelianized kernel kills exactly the closed Lambda submodule generated by this vector (conjugation by the kernel is now trivial). This gives the asserted module for H^ab and the constant term from full abelianization. Tau acts by minus identity on this module, fixing T because it fixes X. No claim is made about the other coefficients of f, its Iwasawa invariants or whether G is itself metabelian.

## Scope and missing arithmetic implication

The genuinely new additions are nonabelian procyclicity/support exclusion, exact involution characters of the cohomology/relations, and the one-relator presentation in the high deeper-depth case. The primitive regulator, depth index and abelian sequence are explicitly inherited from the already published theorem, not claimed again. To turn these constraints into a contradiction one would need a genuinely noncyclotomic Galois p-extension of the very actual product quadratic E under the low-depth high-owner corridor, with the permitted support, or an incompatible higher-depth relation/module constraint. None has been constructed by the hyperbola companions (different fields), marked rational genus banks (different bases), or elementary cofactor S-unit profiles. No unrestricted actual singleton exclusion or fixed-shift squarefree-infinitude theorem follows.
