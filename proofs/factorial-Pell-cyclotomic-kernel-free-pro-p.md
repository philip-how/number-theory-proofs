# Free cyclotomic kernel and exact layer generator ranks in the high actual Pell owner field

2 January 2027. AI-assisted proof note. Follow-on to the independently audited nonabelian Pell rigidity/one-relator theorem. Combines its cyclic metabelian module with the standard Ferrero–Washington mu=0 theorem and a finite-layer Kummer reflection argument. In a genuine high class-prime-to-p owner field at depth h>=3, the cyclotomic kernel is a finite-rank free pro-p group, not merely an abstract one-relator kernel. This gives a precise dichotomy for the mixed cup product and the analytic rank-two case. It is structural, not actual owner rarity.

## 1. Setup and known input

Let E=Q√(DT) be the actual signed factorial product quadratic of the preceding note, at exterior owner p>n and h=v_p(n!+s c)>=1, with t=floor((h−1)/2). Assume the explicit class-number cutoff p^(floor(h/2)+1)>C_c sqrt(D(F+s)) from that theorem so ordinary class p-part is trivial. At h=1,2 the maximal pro-p group unramified outside p is already cyclotomic Z_p. Take h>=3, t>=1.

Let G=Gal(max pro-p extension of E unramified outside p / E), Gamma=Gal(E_infty/E)=Z_p the cyclotomic quotient, H=ker(G→Gamma). By the audited theorem G is two-generated one-relator, with exact abelianization Z_p×Z/p^t, plus and anti under real quadratic conjugation. Its metabelian cyclotomic-kernel module is

    X=H^ab ≅ Lambda/(f(T)),   Lambda=Z_p[[T]], f(0)=u p^t,              (1)

where u is a p-adic unit and T acts by conjugation by a chosen lift of a cyclotomic generator minus identity. The previous proof did not assert f primitive or H free. We prove both.

Use the classical [Ferrero–Washington mu-invariant theorem](https://annals.math.princeton.edu/1979/190-2/p05) (Annals of Mathematics 109 (1979), 377–395): the unramified cyclotomic Iwasawa module of a finite abelian number field has mu=0. We use only the resulting finite generation over Z_p of the inverse limit of p-class groups, not a p-ramified main conjecture or an explicit L-function formula.

## 2. Bounded generator rank in actual cyclotomic layers

Let E_j/E be the j-th cyclotomic layer and L_j=E_j(zeta_p)=E(zeta_(p^(j+1))). The tower L_infty/L_0 is cyclotomic Z_p; L_0 is abelian over Q. At each p-place L_(j+1)/L_j is totally ramified of degree p, since the original quadratic local degree is at most two and prime to p and the cyclotomic modulus increases by one p-power layer. In particular the norm maps on p-class groups A_j=Cl(L_j)(p) are surjective: L_(j+1) intersects the unramified Hilbert p-class field of L_j trivially (one total ramified place suffices), and Chebotarev in the composite gives primes in any prescribed p-ideal class of L_j which split in L_(j+1), whose prime lifts have that norm class. Thus A_j is a quotient of the compact inverse limit A_infty for every j. Ferrero–Washington gives A_infty finitely generated over Z_p, so the p-ranks d_p A_j are bounded by a constant independent of j.

For clarity, the actual E has nontrivial squarefree D supported on literal q<=n<p; its discriminant contains some prime other than p. Hence E is not a nontrivial quadratic subfield of Q(zeta_p). The real abelian E_j has E as its unique quadratic subfield, so E_j∩Q(zeta_p)=Q as well. Thus Delta=Gal(L_j/E_j)=(Z/p)^×. Let omega be its faithful cyclotomic character.

Let S be the primes over p of L_j. At every p-place the Delta decomposition subgroup has order at least (p-1)/2>1 (p>=5): locally the cyclotomic tame degree p-1 can intersect the base's tame degree in at most a factor two; the E_j p-power layer adds no tame factor. Therefore the omega part of the S-valuation permutation module is zero. The omega component of the S-unit group mod p powers equals that of global units: tensor the valuation exact sequence with Z_p (or use p-primary completion of the free finitely generated unit/valuation modules) and apply the omega integral idempotent. Ordinary unit free part has no odd character since L_j is CM (u/bar u is torsion); its p-primary roots of unity, exactly mu_(p^(j+1)), give omega dimension one modulo p powers. Thus

    dim (U_S(L_j)/U_S(L_j)^p)_omega = 1.

The exact Kummer sequence with S allowed p-support has omega dimension

    dim V_S(L_j)_omega = 1 + dim Cl_S(L_j)[p]_omega.

This omega space is precisely the elementary abelian p-extension space over E_j unramified outside p: Kummer equivariance into mu_p cancels the omega twist, so the Galois dual over L_j has trivial Delta action; Schur–Zassenhaus gives central descent, and conversely such an extension of E_j is disjoint from L_j/E_j of prime-to-p degree and induces omega radicands. No ramification appears outside p on descent since the base extension L_j/E_j has degree prime to p and both extension degrees are p-primary for the descended extension.

Let G_j be the open subgroup of G over E_j. It is the full pro-p group unramified outside p of E_j: any finite such Galois p-extension of E_j has normal closure over E still a p-extension (the kernel is a subdirect product of finitely many conjugate p-groups), with same support. Thus d(G_j)=dim V_S(L_j)_omega. Since quotienting the ordinary class group by p-place classes cannot increase its p-primary generator rank,

    d(G_j) <= 1 + d_p A_j = O_(E,p)(1).                               (2)

This is the only use of Ferrero–Washington, via the ordinary unramified class modules and elementary finite-layer reflection. There is no appeal to a p-ramified module main conjecture.

## 3. Weierstrass form and finite-rank free kernel in the high class-free case

With the actual splitting G=H⋊Gamma given by a lift of its procyclic quotient generator (the closed subgroup generated by that lift maps isomorphically onto Gamma; it is infinite procyclic), the abelianization at E_j is

    G_j^ab ≅ Z_p × X/(((1+T)^(p^j)-1)X).

This is the elementary abelianization of a semidirect product, killing the commutators of H and the action differences of Gamma^(p^j). If f(T) in (1) were divisible by p in Lambda, then X/pX≅F_p[[T]], and reduction of the cyclotomic layer polynomial modulo p is T^(p^j). This would force d(G_j)=1+p^j, contradicting (2). Thus f modp is nonzero. Since f(0)=u p^t with t>=1, Weierstrass preparation writes f as a unit times a monic distinguished polynomial of degree

    lambda=ord_T(f modp)>=1.

Consequently X=H^ab is a free Z_p module of rank lambda, and X/pX≅F_p[T]/(T^lambda) with one nilpotent Jordan block. In particular d(H)=lambda is finite. The exact layer ranks are now

    d(G_j)=1+min(lambda,p^j),   r(G_j)=min(lambda,p^j).                 (3)

The relation rank formula follows as before from the standard global Euler characteristic for totally real E_j.

In fact H is a FREE pro-p group of rank lambda. Use the Hochschild–Serre spectral sequence for 1→H→G→Gamma→1, with trivial F_p coefficients and cd(Gamma)=1. Its low-degree exact sequences give

    0 -> H^1(Gamma,F_p) -> H^1(G,F_p) -> H^1(H,F_p)^Gamma -> 0,
    0 -> H^1(Gamma,H^1(H,F_p)) -> H^2(G,F_p)
                                  -> H^2(H,F_p)^Gamma -> 0.

The first shows the invariant dimension of the finite module M=H^1(H,F_p) is d(G)-1=1. Coinvariants by a procyclic generator have the same dimension as invariants by rank-nullity, so dim H^1(Gamma,M)=1. The global Euler formula gives dim H^2(G,F_p)=1. Thus the second exact sequence forces H^2(H,F_p)^Gamma=0. A nonzero discrete F_p-linear continuous module of a pro-p group has nonzero invariants: take a nonzero element, whose orbit under the compact group is finite, then the finite-dimensional span is a module for a finite p-group, which necessarily has a nonzero fixed vector (the group algebra over F_p is local, or use a central order-p element and induction). Apply this to the natural discrete continuous Gamma-module H^2(H,F_p). Hence H^2(H,F_p)=0, and the standard pro-p freeness criterion gives H free.

We have proved the actual high deeper-depth structure

    G ≅ F_lambda(pro-p) ⋊ Z_p,

with finite free rank lambda>=1, cyclic torsion-free abelianization module X=Lambda/(distinguished f), and exact ranks (3). There is no assumption here that lambda is uniformly small in n or p. It is an arithmetic Iwasawa invariant of the actual E.

## 4. Exact mixed cup criterion and the rank-two analytic subcase

The quadratic involution acts as minus on X and hence on H^1(H,F_p). In G the plus degree-one class is cyclotomic; the anti degree-one class restricts to the unique nonzero invariant line in H^1(H,F_p) (up to scalar choices). The Hochschild–Serre sequence above identifies H^2(G,F_p)=H^1(Gamma,H^1(H,F_p)) with the coinvariant line of H^1(H,F_p). The mixed cup of the cyclotomic class with the anti class maps under this identification to the natural image of that nonzero invariant vector in the coinvariants; this is the spectral sequence cup product of H^1(Gamma,F_p) with H^0(Gamma,H^1(H,F_p)), with no additional filtration piece because H^2(H)=0 and cd Gamma=1. For a single nilpotent Jordan block of length lambda (or its dual), the invariant line lies in the image of T exactly when lambda>1. Consequently

    mixed cup product nonzero  iff  lambda=1.

If lambda=1, H≅Z_p and G≅Z_p ⋊ Z_p. Its conjugation action is multiplication by a p-adic unit v∈1+pZ_p, with v−1 of exact valuation t, since the anti full abelianization is H/(v−1)H≅Z/p^t. Thus this subcase has explicit form Z_p ⋊_(1+u' p^t) Z_p with u' a p-adic unit (a change of cyclotomic generator may normalize the unit but is not needed). It is the rank-two nondegenerate-cup Demushkin-type case. If lambda>1, H is nonabelian free of rank lambda and the mixed cup, hence all degree-one cup products, vanish in G. This is compatible with the anti relation and Bockstein distinctions of the preceding theorem.

## 5. Optional generalization beyond class-free corridor

The bounded-generator proof (2) uses only that E is the actual real quadratic and p>=5, not the cutoff or its unit depth. Thus the cyclotomic kernel H is finitely generated for every such E even without class-prime-to-p. Here is a direct argument if no cyclic module presentation is available. The discrete vector space H^1(H,F_p) is the union of its invariants under Gamma^(p^j): every continuous character of the compact subgroup H is fixed by some open subgroup of Gamma, by continuity of conjugation and compactness of H. The inflation-restriction sequence for G_j, with cyclotomic quotient Gamma^(p^j), has H² of that quotient zero and identifies these invariant dimensions with d(G_j)-1. Their uniform boundedness from (2) gives finite d(H). Now the same Hochschild–Serre proof works with arbitrary d(G): invariant dimension of H^1(H,F_p) equals d(G)-1 by inflation-restriction; finite-dimensionality gives the same coinvariant dimension. Since r(G)=d(G)-1 by the global Euler formula for real E, the H² invariant piece is zero and thus H^2(H,F_p)=0. So H is finite-rank free also in general. What is specific to the class-free higher-depth actual owner is the cyclic Lambda presentation (1), the one-Jordan-block rank law (3), and exact anti torsion depth entering f(0).

## Scope

These conclusions use the prior actual Pell class and depth theorem, standard pro-p cohomology, elementary finite-layer omega reflection and the cited Ferrero–Washington theorem. They provide a stronger explicit nonabelian structure at high deeper-depth owners, but place no proved upper bound forcing lambda incompatible with such an owner. The low-depth procyclic case would require a genuinely noncyclotomic supported extension of the actual E to become a contradiction. None is constructed here. No unrestricted singleton rarity or squarefree-infinitude result follows.
