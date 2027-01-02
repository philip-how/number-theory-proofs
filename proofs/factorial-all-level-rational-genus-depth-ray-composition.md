# All-level literal factorial radical genus fields: exact depth jump and independent CM ray capacity

2 January 2027. The literal rational prime genus theorem extends to every radical level k>=1. Gives exact invariant factors of the maximal unramified genus subextensions and combines them with the maximal available cyclotomic-marked CM ray capacity. The depth jump is measured exactly by min(k,h-1), not just a rank jump at h>=2. This is an explicit actual-owner class-field constraint, not an owner rarity theorem.

## 1. Global radical setup

Fix nonzero integer c, large n, actual exterior prime p>n dividing n!+c, h=v_p(n!+c)>=1; put U=-n!/c. Let Qset consist of all rational primes q<=n and m=pi(n). For sufficiently large n (depending only on c), every v_q(U)=v_q(n!)-v_q(c) satisfies 0<v_q(U)<p. Indeed the fixed divisors of c are eventually more deeply present in n!, and v_q(n!)<n<p. The sign of U is a p^k-th power over Q since p is odd.

Take any multiquadratic M in which p splits completely, permitting M=Q, and write C=M(zeta_(p^k)). Define

    F=C(q^(1/p^k): q in Qset),
    B=C(U^(1/p^k)),
    K=C((U zeta_(p^k))^(1/p^k)).

At any rational q<=n (q!=p) the ramification index e(C/Q) at q is prime to p: M has degree a power of 2, and the p-power cyclotomic extension is unramified away p, so its local base change adds no ramification index. Thus valuations at primes above the q show that the rational prime classes generate a free module V=(Z/p^k)^m of p^k-Kummer classes in C. U is a primitive vector in V (each coordinate v_q(U) is a p-unit). The class of zeta_(p^k) has exact order p^k in C^×/(C^×)^(p^k) and is independent of V. Independence of rational coordinates follows first by valuations; its exact order follows from not being a pth power, since C at a p-place is Q_p(zeta_(p^k)) and does not contain zeta_(p^(k+1)). In a field containing mu_(p^k), a class not a pth power always has exact order p^k: if x^(p^j)=y^(p^k) for j<k, then x/y^(p^(k-j)) is in mu_(p^j), which consists of p^(k-j)-th powers in that field, forcing x to be a pth power.

It follows that F/C is abelian of group (Z/p^k)^m, B and K each cyclic of degree p^k, B⊂F, F∩K=C, and F K/C has group (Z/p^k)^(m+1). At every prime over a literal q<=n, its tame inertia in F K/C is cyclic of order at most p^k. B and K each already have full ramification index p^k there because the corresponding U valuation is a p-unit (a p^k-root of a valuation prime to p has leading valuation denominator p^k). Thus F/B and F K/K are unramified away p: the full source-prime inertia is absorbed; elsewhere away p all radicals are units and the Kummer extensions of units of order prime to residue characteristic are unramified. There are no real-place issues since p odd and C contains zeta_p.

## 2. Local rational image at every level

Put A_k=Z/p^k. For a rational p-unit x define

    lambda_k(x) = log(x^(p-1))/p mod p^k,

using the p-adic logarithm on 1+p Z_p. It is additive under multiplication. The kernel is exactly the p^k-th powers of rational p-adic units: split the Teichmuller part (prime-to-p roots of unity) and use the isomorphism log:1+pZ_p -> pZ_p, with multiplication by p^k on logarithms. The image of the rational p-unit group is cyclic of order p^k; a depth-one unit such as 1+p maps to a generator. On V let lambda be the linear map given by these literal prime coordinates, and write

    |im lambda|=p^s,   0<=s<=k.
    |<lambda(U)>|=p^b, b=max(0,k-h+1)<=s.

The formula for b follows because U-1=- (n!+c)/c has valuation h, and log(U^(p-1))/p has valuation h-1 exactly.

These local rational classes retain the same orders over C_p=Q_p(zeta_(p^k)), and even after maximal unramified base change. Here is the needed injectivity and total-ramification argument. A generator of the rational local unit class is a depth-one unit V0 in 1+pZ_p. For any finite unramified extension L/Q_p, the polynomial (1+T)^p-V0 is Eisenstein over L, hence the root field L(V0^(1/p)) has degree p. It is not normal over L: normality would contain all roots and hence zeta_p, of degree p-1 over L, incompatible with degree p. It therefore cannot embed into the abelian cyclotomic extension L(zeta_(p^k)). The maximal unramified extension of C_p is the union of these composites L(zeta_(p^k)), since C_p/Q_p is totally ramified and unramified stages base change uniquely. Thus V0 is not a pth power even after that maximal unramified passage, and by the full-order observation in Section 1 its Kummer class has order p^k. Every rational unit class is a power of this generator, so all rational orders and the map lambda remain exact over both bases.

The zeta_(p^k) class also has order p^k after maximal unramified passage: its pth root would adjoin zeta_(p^(k+1)) and increase ramification over C_p, impossible in an unramified extension. It is independent of the rational unit line there by the tame cyclotomic Galois action. Explicitly the automorphism of C_p over Q_p corresponding to a nontrivial Teichmuller unit omega of order dividing p-1 extends trivially on Q_p's maximal unramified extension, acts as multiplication by omega on the zeta class, and fixes every rational unit class. Since omega-1 is a p-unit, applying this automorphism minus identity to a putative intersection relation forces the zeta coefficient zero in A_k, then the rational coefficient zero in its actual order. This works identically before unramified base change. Thus the rational line and cyclotomic line, and any span used below, have unchanged Kummer group size after maximal unramified passage; their associated local extensions are totally ramified.

Let F0/C be the Kummer field generated by the kernel of lambda in V. It splits completely at every p-place of C, since every kernel radicand is already a p^k-th power over Q_p. Its degree over C is p^(mk-s).

## 3. Exact maximal unramified invariant factors over marked and untwisted fields

At a p-place over C the F extension has cyclic local degree p^s and is total. B's local line in it has order p^b. The K local class U+zeta is of order p^k and is independent of the entire rational line because its zeta coordinate is primitive and lies in a distinct tame eigenspace. Hence relative local inertia at p in F K/K has exact order p^s, whereas in F/B it has exact order p^(s-b). Every p-place of C has the identical rational profile, p being completely split in M.

The unramified maximal subextensions within these finite extensions are therefore exactly

    F0 K / K,   degree p^(mk-s);
    F0 B / B,   degree p^(mk-s-k+b).

For the first assertion F0 K is unramified away p by Section 1 and split locally over K at p; its index in F K/K is p^s, the full residual inertia. For the second F0 B is likewise unramified away p and split over B locally at p. The Kummer intersection F0∩B corresponds to ker(lambda)∩<U>=<p^b U>, of order p^(k-b); thus the displayed degree has residual index p^(s-b), the full inertia. These statements are exact for these particular fields, not claims that the whole Hilbert class fields have those degrees.

In particular the difference in p-adic lengths (log_p degrees) is

    (mk-s)-(mk-s-k+b)=k-b=min(k,h-1).                                 (1)

The invariant factors can be given exactly. The marked genus group is

    G0=Gal(F0K/K) ≅ (Z/p^k)^(m-1) × Z/p^(k-s),                        (2)

where an exponent zero means a trivial factor. Indeed the image ideal p^(k-s) A_k has some coordinate generator; choose a free basis so lambda is p^(k-s) times that coordinate, yielding ker lambda ≅ A_k^(m-1) × p^s A_k. Its dual has the same invariant factors.

For the untwisted group Gal(F0B/B), duality identifies the module ker lambda / <p^b U>. If b=s this module is A_k^(m-1). For s=b=0 simply quotient V by its primitive U line; otherwise use a free basis beginning with U, normalize lambda(U) to a generator of the image, and adjust other basis vectors by multiples of U to have zero image. The kernel consists of these m-1 free lines and p^s U, and the latter is quotiented out.

If b<s, the exact untwisted invariant factors are instead

    Gal(F0B/B) ≅ (Z/p^k)^(m-2) × Z/p^(k-s+b).                         (3)

To verify, choose a free basis beginning with U. Since U's lambda image does not generate the full image, some other basis vector e2 does; scale e2 and normalize the lambda map to p^(k-s) times a map into Z/p^s sending e2 to 1, then adjust all other vectors except U to zero image. Write the image coordinate of U as a_0 p^(s-b) modp^s with a_0 unit if b>0, or zero if b=0. In the b>0 case take e1'=U-a_0 p^(s-b)e2, giving kernel basis as A_k e1' plus p^s A_k e2 plus the m-2 remaining free lines. The intersection with <U> is generated by p^b U=p^b e1'+a_0 p^s e2. Quotienting by this relation eliminates the cyclic torsion generator p^s e2, reducing the order of e1' to p^(k-s+b). Explicitly if its former torsion companion t has relation p^(k-s)t=0, the new relation t=-a_0^(-1)p^b e1' gives p^(k-s+b)e1'=0; the original p^k order is redundant because b<s. This also works when s=k, the torsion line initially zero. If b=0 use e1'=U itself, remove it, and retain the p^s e2 line of order p^(k-s), agreeing with (3). This proves the exact groups.

For k=1 these formulas recover the rank jump 0 at h=1 and 1 at h>=2. For larger k, the exact increase in length is (1); rank need not jump at each intermediate h because existing invariant factors can be lengthened.

## 4. Independent CM ray capacity at every depth

Now further assume M is a CM multiquadratic field of degree 2t, with p completely split, as in the pointwise actual companion constructions. This section uses only those two field properties, not any extra height bound. Let

    r=2k-b=k+min(k,h-1) >=k,
    E/M = maximal abelian p-primary ray class extension of modulus p^r O_M.

The marked K contains Q_p(zeta_(p^r)) at every p-place. Indeed locally the p^b multiple of U's Kummer class is zero, so the p^b power of the marked generator U+zeta represents the pure class p^b zeta of order p^(k-b). Its Kummer field over C_p is obtained by adjoining zeta_(p^r) (a p^k-root of zeta_(p^k)^(p^b) is zeta_(p^(2k-b))). Consequently all local ramification of E/M is absorbed over K: at a split p-place of M, local class field theory identifies the ramified abelian p-primary conductor<=p^r directions with quotients of (1+pZ_p)/(1+p^rZ_p), contained in the p-primary cyclotomic extension of conductor p^r after adjoining the maximal unramified stage. Since K_p contains the full cyclotomic field Q_p(zeta_(p^r)), the compositum with E is unramified over K at p. Away p E/M is already unramified and remains so on base change. Thus E K/K is everywhere unramified. This includes r=1, where the local wild group is trivial.

We record the size and independence of the anti part. In the p-primary ray class exact sequence the local unit group at the 2t split p-places has p-primary part (Z/p^(r-1))^(2t), whose minus eigenspace under complex conjugation is (Z/p^(r-1))^t. The image of global units has trivial minus component: for a CM unit epsilon, epsilon/bar epsilon is a root of unity by Kronecker (it is an algebraic unit whose archimedean conjugate absolute values are all 1). These roots of unity have order prime to p for all sufficiently large p, since a multiquadratic field cannot contain zeta_p for p>=5 (its cyclic Galois degree p-1 has exponent greater than two). Thus the minus local group injects into Gal(E/M). Denote this anti inertia subgroup by I^-; it has exact type (Z/p^(r-1))^t. The entire p-group decomposes into plus and minus eigenspaces because p odd.

Put E_C=EC. The intersection E∩C over M is precisely the p-primary cyclotomic subfield at level p^k: E/M is a p-extension and C/M has cyclotomic p-part degree p^(k-1), and the full p-primary cyclotomic field of conductor p^k is contained in E by the ray conductor bound and p split. Hence Gal(E_C/C) is the kernel of the restriction Gal(E/M) -> Gal(E∩C/M), not a quotient; since the latter cyclotomic group is fixed by complex conjugation, the entire anti subgroup survives inside Gal(E_C/C). Also E_C/C is unramified outside p while every nontrivial Kummer subline of K/C has a nonzero rational q-coordinate (U is primitive), making it ramified at that q. Thus E_C∩K=C, and A=Gal(E_C K/K) is identified with Gal(E_C/C), with its inherited plus/minus decomposition.

We can compute the exact intersection with the marked genus field. The Kummer module of F0 K/C is ker lambda + <U+zeta>. An element of this module has zero rational coordinates if and only if its coefficient on U+zeta is a multiple of p^b, because exactly those multiples of U belong to ker lambda. Thus the submodule of elements supported only on the zeta direction is <p^b zeta>, of order p^(k-b). Every other nonzero rational-coordinate class gives a ramified Kummer extension at some literal q<=n by valuations (the valuation nonzero modulo p^k implies positive degree ramification). Since E_C/C is unramified there, this shows

    E_C ∩ F0 K = C(zeta_(p^r)).

Equality, not just containment, holds because E contains the p-primary cyclotomic field of conductor p^r over M. All these are abelian fields over C, so the modular subfield identity with K⊂F0K gives

    (E_C K)∩(F0 K)=K(E_C∩F0K)=K C(zeta_(p^r)).

This common field has degree p^(k-b) over K, since K and the entire cyclotomic pure line have trivial intersection over C globally. Denote its cyclic Galois group over K by J.

The compositum group over K is the fiber product A ×_J G0. The anti part A^- maps trivially to J since the shared field comes from the cyclotomic extension of M, on which conjugation acts trivially; under the identification of A with the restriction subgroup of Gal(E/M), this is just the restriction map to a cyclotomic quotient. Therefore the fiber product is

    A^- × (A^+ ×_J G0).

The plus fiber surjects onto G0 because A^+ surjects onto J. There is no need to assume that this fiber product splits as a direct product of all three factors: the required quotient is enough. The anti group A^- contains I^- of type (Z/p^(r-1))^t, hence admits a quotient of that type by the elementary divisor theorem for finite abelian p-groups (containing t independent factors of that order forces at least t invariant factors of exponent >=r-1). Combining this quotient with the plus-fiber surjection onto G0 gives an explicit quotient of the everywhere-unramified compositum group, and hence of the class group of K, of type

    (Z/p^(r-1))^t × (Z/p^k)^(m-1) × Z/p^(k-s).                        (4)

This works every k>=1 and every actual depth h>=1, with trivial factors omitted. In particular its order is p^(t(r-1)+mk-s), and its p-rank is at least t+m-1 whenever r>=2. The per-literal-prime genus length reflects the exact jump min(k,h-1) in (1), while the cyclotomic-marked ray capacity r=k+min(k,h-1) increases by the same amount relative to the ordinary h=1 baseline r=k. For k=1,h>=2, (4) recovers the prior level-one combined lower bound t+pi(n)-1 on p-rank. It is a genuinely independent quotient source, not a repeated count of the shared cyclotomic component.

## Scope

All statements are forced by the literal arithmetic of an actual exterior prime of n!+c. The genus invariant factors are exact only within the specified finite rational radical extensions; (4) is a lower bound by a concrete unramified quotient of the class group, which may have other unrelated directions. The result applies regardless of prime height and does not imply that square owners occur rarely or that any fixed shift is infinitely often squarefree.


---

## Addendum: All-level source-prime Frobenius in marked literal factorial genus fields

2 January 2027. Exact all-level source-Frobenius extension of the radical genus theorem above. It determines the largest marked rational-genus quotient in which EVERY prime above every literal factorial prime splits. In higher wild levels the source-split rank can drop to zero even while the full marked genus grows. This is exact capacity accounting, not owner rarity.

Use the all-level notation: fixed c≠0, p>n actual exterior prime of n!+c, U=−n!/c, h=v_p(n!+c). For fixed k≥1 set A_k=Z/p^k, V=A_k^(Qset) where Qset is all rational primes q≤n, a_q=v_q(U)∈{1,...,p−1}, M multiquadratic split at p, C=Mζ_(p^k), B=C(U^(1/p^k)), K=C((Uζ_(p^k))^(1/p^k)), F=C(q^(1/p^k):q≤n). Let F0 be the field of the kernel of λ:V→A_k with

    λ(e)=Σ_q e_q log(q^(p−1))/p modp^k.

The main theorem gives maximal unramified F0K/K, group dual to kerλ. The untwisted maximal unramified extension within F/B is F0B/B, with explicit invariant factors. We now impose actual source splitting at all q≤n, at every place.

For each q≤n define f_{q,0}=ord_p(q) and the integer

    d_q=v_p(q^(f_{q,0})−1)≥1,
    ρ_q=min(k,max(0,d_q−k)).

Then the largest subextension of F0K/K in which every place over every q≤n splits completely has exact group

    ∏_(q≤n prime) C_(p^(ρ_q)).                                      (1)

In particular at k=1 it has rank equal to the number of Wieferich bases among the small primes (d_q≥2), recovering the earlier exact formula. At any k greater than max_q d_q it is trivial. The untwisted rational-genus extension F0B/B is already split at every such place for every k. These statements concern the specified rational genus fields, not all unramified extensions of K or B.

## 1. Local rational units and q-root absorption

For every q≤n<p and every place of M over q, residue degree f_M≤2 because M/Q is multiquadratic. Hence p does not divide q^(f_M)−1 (both q−1 and q+1 are below p for n large; q=p−1 impossible for primes q and large odd p). The residue-unit and principal-unit groups are p^k-divisible at q, the latter by Hensel because q≠p. Thus every rational q-adic unit is a p^kth power in M_q, and hence in C. In particular all generators r≠q of F are trivial locally at q. As a_q is a p-unit, U=q^a_q times a p^kth-power unit, giving B/C the full q-radical local extension of degree p^k. Every source place therefore splits in F/B and in its subextension F0B/B.

In the marked local K, the q class in K_v^×/(K_v^×)^(p^k) is equal to the class of ζ_(p^k)^(−a_q^(-1)): their relation is imposed by a p^kroot of Uζ_(p^k), and the rational unit part of U has a p^kroot already in C. The marked extension over C_v is totally ramified degree p^k at q since the radicand has valuation e(C/Q) a_q prime to p. Consequently its residue field is unchanged.

## 2. Exact marked source Frobenius functional

Let f_q be the residue degree of C/Q at q. Since C is a compositum of M and the cyclotomic field unramified at q, f_q=lcm(f_M,ord_(p^k)(q)); in particular v_p f_q=max(0,k−d_q) by elementary lifting of the order modulo powers of p. By LTE,

    v_p(q^(f_q)−1)=max(k,d_q).

Let ω_q=(q^(f_q)−1)/p^k modp^k, so its truncated p-adic valuation in A_k is ρ_q. Arithmetic Frobenius in an unramified extension of K_v acts on ζ_(p^(2k)) by q^(f_q)th power, so its μ_(p^k)-multiplier exponent is ω_q. By the local q class relation from Section 1, its action on q^(1/p^k) has exponent −a_q^(-1) ω_q. Other rational prime roots are already present. Consequently on every global kerλ radicand with exponent vector e, the Frobenius at a place of K above q in F0K/K is the exact functional

    Frob_q(e)=−a_q^(-1) ω_q e_q modp^k.

All these extensions unramified at q by the general theorem. The formula does not depend on root choices because changing roots multiplies by μ_(p^k) already in the base. Each f_q is common across q-places because C/Q Galois; the computation uses the globally chosen root of unity.

## 3. Source splitting annihilator

A Kummer subfield of F0K/K splits at every q-place if and only if its corresponding submodule of kerλ is killed by every source Frobenius functional. The largest such submodule is

    W={e∈kerλ: ω_q e_q=0 in A_k for every q≤n}.

The individual coordinate constraints mean e_q∈p^(k−ρ_q) A_k, of order p^(ρ_q). They AUTOMATICALLY imply e∈kerλ. Indeed the truncated valuation of λ(q)=log(q^(p−1))/p is min(k,d_q−1). If d_q≤k then ρ_q=0, hence e_q=0. If k<d_q<2k then v_p e_q≥2k−d_q, so v_p(λ(q)e_q)≥(d_q−1)+(2k−d_q)=2k−1≥k. If d_q≥2k then λ(q)=0 modulo p^k outright. Therefore W is precisely the unrestricted direct product of those coordinate submodules, and duality yields (1).

For k=1 the earlier arithmetic normalized Frobenii and their single relation in the nonzero λ branch follow by reducing the formula. For general k, (1) shows that almost the entire explicit rational genus contribution may disappear under prescribed splitting of the literal source primes, depending on the small-prime Fermat depths d_q. By contrast the tame ramification absorption by the untwisted B already gives actual source splitting. The CM anti-ray construction may provide other independently S-split extensions, but cannot treat the full marked genus as source-split. This exact distinction is compatible with actual square depth and gives no contradiction to it.
