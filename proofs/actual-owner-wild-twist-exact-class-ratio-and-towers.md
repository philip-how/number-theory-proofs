# Exact square-sensitive ambiguous class ratio: wild cyclotomic twist versus untwisted radical

1 January 2027. General rational marked-source theorem, independent of primitive-root hypothesis or regular primes. Uses the [local higher-depth wild marked twist result](actual-owner-higher-depth-wild-cyclotomic-quotient.md) and elementary local norm comparison. It measures EXACTLY the invariant class growth and identifies a barrier: the whole ambiguous class size gain is explained by the natural cyclotomic quotient, so it cannot alone yield a further non-genus contradiction.

## Theorem

Fix odd prime p, k>=1, rational p-unit U with finite h=v_p(U−1)>=1, and assume some rational prime q≠p has v_q(U) prime to p (as for actual exterior factorial and dyadic owners with fixed shift once n large). Let
    K=Q(zeta_(p^k)),
    B=K(U^(1/p^k)),
    L=K((U zeta_(p^k))^(1/p^k)),
    C=Q(zeta_(p^(2k))).
Then B/K and L/K are cyclic degree p^k, and
    |Cl(L)^Gal(L/K)| / |Cl(B)^Gal(B/K)| = p^min(k,h−1).
In particular their ordinary ambiguous p-parts are equally sized exactly at ordinary depth h=1, and differ by the displayed exact factor at square or higher contact. Neither regularity of p nor any restriction on number/types of other source prime factors is needed.

Furthermore the quotient factor equals exactly the maximal everywhere unramified subextension degree in LC/L, which is split at p. It does not imply that full class-group cardinality ratio equals this factor, or that the full class group is exhausted by genus directions. It shows precise compatibility of the class-field construction with ambiguous class capacity.

## Proof

Global degrees from primitive rational valuation: K unramified at such q, and v_q(U) prime to p forces reduced denominator p^k for the radical, whether multiplied by root of unity or not. K contains mu_(p^k). Degree/independence of C and B over K follows from their unique degree-p Kummer lines, one rational U with nonzero q-valuation, the other root zeta_(p^k) a unit non-pth-power (next cyclotomic root not in K).

At the unique p-place of K, higher marked wild twist theorem yields local inertia for B/K of order p^M, M=max(0,k−h+1), and for L/K of order p^k, with decomposition equal inertia in both. Brief recall: for h≤k write U=V^(p^(h−1)) with p-adic V=1+pu, not pth power in abelian K_p (pure degree-p root shifted Eisenstein, nonnormal over Q_p). Degree-p lines of B_p and C_p have distinct tame characters, rational-fixed and cyclotomic omega. Their span contains no unramified line, since unramified degree-p Kummer line has omega and the omega line here is ramified cyclotomic. Thus B_p C_p/K_p total, L local full degree; when h≥k+1 U p^kth-power locally and L=C. This also proves LC/L local inertia p^M and maximum unramified quotient globally degree p^(k−M)=p^min(k,h−1) split at p; away p C unramified by base change, infinity complex.

For any finite place v of K away from p, both B/K and L/K are tame locally. Their ramification index is identical:
    e_v = p^k / gcd(p^k, v_v(U)).
Indeed after maximal unramified local base extension, all units have p^kth roots (residue char prime to p), and the remaining uniformizer radical has exactly that ramification denominator. Multiplication by zeta_(p^k) is multiplication by a unit. This formula covers negative or zero valuations. Their local residue degrees may differ, which does not affect local norm conditions on base units: in any tame local extension of ramification index e, the norm-unit subgroup consists exactly of units whose residue is an e-th power in the base residue field. Necessity follows by reducing the norm, which is the residue-field norm raised to e. Conversely the residue-field norm is surjective, so lift a unit realizing the desired residue norm before taking the e-th power; all principal units are norms in the unramified subextension followed by tame ramified extension (unramified principal unit norm surjective, and in a totally ramified tame degree-e extension base principal units are e-th powers by Hensel and thus norms). Equivalently this is the standard local norm-unit theorem for tame extensions. These arguments apply to the actual completions even if the full global local decomposition degree is smaller than p^k.

Now let epsilon be ANY global unit of K. The condition that epsilon be a local norm at every place away from p is identical for B and L, by the preceding paragraph and no real places. In either cyclic extension, Hilbert/global reciprocity implies that if it is a norm locally at every place except p then it is a norm there as well, since the product of local norm residue symbols for a rational-in-K element is identity and there is exactly one place above p in K. (All symbols live in the corresponding global cyclic Galois group via decomposition subgroups.) Hasse norm theorem then implies it is a global field norm. Thus the two norm-unit subgroups in the base are EXACTLY equal:
    O_K^× ∩ N_(B/K)(B^×) = O_K^× ∩ N_(L/K)(L^×).
This is about norms of field elements that happen to be units, not necessarily norms of integral units.

Apply Chevalley ambiguous class-number formula separately to B and L. Both extensions cyclic degree p^k of the SAME K, with no real-place ramification, same class number factor h_K, same degree denominator p^k, same exact base unit-norm index by equality above, and same ramification indices at every finite place except p. At the unique p-place, L inertia index p^k and B index p^M. Therefore their exact cardinality ratio is p^(k−M)=p^min(k,h−1) as asserted.

## Consequences and limitation

For fixed-shift factorial/dyadic exterior actual p, take U=−F/c. The square vs ordinary criterion earlier becomes an unconditional exact ratio of ambiguous class groups of two marked natural radical fields, not merely existence of one p-divisible class quotient. Choosing k≥h−1 gives exact depth gain p^(h−1). In primitive rational source and regular p, the more explicit rank/tower formulas in Part II below apply. For arbitrary source, no assumption on base class group allows absolute p-class group to be deduced from this ratio.

The entire additional ambiguous class capacity is numerically just the maximal unramified cyclotomic quotient degree. Thus a contradiction for actual square owners cannot come solely from asserting existence of this quotient and comparing ambiguous class cardinalities: the equality already accounts for the required factor. A sharper non-invariant class restriction, actual source residue restriction, or bound on one underlying class group would be needed. No statement about fixed-shift squarefree infinitude or scarcity follows.


## Uniform version at every radical layer ell≤k

Fix the cyclotomic base K=Q(zeta_(p^k)) but replace full radical degree p^k by any p^ell, 1≤ell≤k:
    B_ell=K(U^(1/p^ell)),
    L_ell=K((U zeta_(p^k))^(1/p^ell)),
    C_ell=Q(zeta_(p^(k+ell))).
All statements of this proof remain valid with radical degree, ramification denominator and degree denominator p^ell in place of p^k. At the p-place use M_ell=max(0,ell−h+1). The degree-p lines are still rational V (if h≤ell) and zeta_(p^k), same fixed versus omega argument; C_ell and B_ell local compositum totally ramified, L_ell local full degree. The maximal unramified quotient of L_ell C_ell/L_ell has degree p^min(ell,h−1), split at p. Away from p both tame radical extensions have identical e_v=p^ell/gcd(p^ell,v_v(U)); their global norm-unit subgroups are therefore equal exactly as above. Thus, for every 1≤ell≤k,

    |Cl(L_ell)^Gal(L_ell/K)| / |Cl(B_ell)^Gal(B_ell/K)| = p^min(ell,h−1).

The fixed cyclotomic conductor k and radical degree ell are independent parameters in this identity. It still compares ordinary AMBIGUOUS sizes, not strongly ambiguous sizes (the unit subgroup consisting specifically of norms of units of each extension need not agree).


## Part II: Primitive rational source, exact higher-depth wild ambiguity and regular-prime class tower amplification

Addendum to the [first-depth square-sensitive twist theorem](actual-owner-wild-cyclotomic-twist-square-class-detector.md) and [higher-depth marked cyclotomic extension](actual-owner-higher-depth-wild-cyclotomic-quotient.md). This is a genuine depth-sensitive exact class-group formula and, at larger depth for regular p, infinite class towers. It is not an actual repeated-owner exclusion.

## Theorem

Let p be odd, q!=p a rational prime with ord_p(q)=p−1, and U=±q^a for a nonzero integer a with p∤a, U≡1 modp. Put h=v_p(U−1)≥1, finite. Thus h=v_p(q^(p−1)−1) by LTE. For any k≥1 and 1≤ell≤k set

    K_k=Q(zeta_(p^k)),    L_(k,ell)=K_k((U zeta_(p^k))^(1/p^ell)),
    G=Gal(L_(k,ell)/K_k),
    d=min(k−1,h−1),
    s=max(0,k+ell−max(k,h)).

Then [L_(k,ell):K_k]=p^ell, and its exact ambiguous class number is

    |Cl(L_(k,ell))^G| = h_(K_k) p^(ell p^d − s).

If p is regular (p∤h_(Q(zeta_p))), then all h_(K_k) are prime to p. In that case h=1 forces NO nontrivial ordinary p-class group in every L_(k,ell); h≥2 and k≥2 gives ordinary p-class rank at least p^d−1. In fact the rank is at least ceil((ell p^d−s)/ell), so if s=0 it is at least p^d. For exact depth-two h=2, k=2,ell=1 already gives rank at least p−1. For h≥4 and regular p, choose k=h,ell=1. The natural field L_(h,1) of degree p^h(p−1) has infinite Hilbert p-class tower, by Golod–Shafarevich with rank lower p^(h−1)−1. This changes the existence/rank statement genuinely with marked owner depth; no bound on owner frequency follows.

## Proof

At every q-place of K_k, unramified over Q_q, U zeta has valuation a coprime p, so L/K cyclic degree p^ell globally and totally ramified of that degree at every q-place. Residue degree of K_k there is
    f=ord_(p^k)(q)=(p−1)p^max(0,k−h)
by ordinary LTE, hence the number of q-places is p^d. At p (unique K_k-place), L/K is totally ramified degree p^ell. If h≥ell+1, U is a p^ell-th power in Q_p, and L_p=Q_p(zeta_(p^(k+ell))). If h≤ell, U=V^(p^(h−1)) with rational local V=1+pu, nonzero Kummer class over K_k,p because its Q_p p-root degree p is Eisenstein and nonnormal, so cannot lie in abelian K_k,p. Degree-p Kummer line of L is either zeta_(p^k) (h>1) or mixed U zeta_(p^k) (h=1); the former is cyclotomic ramified, the latter non-unramified because any unramified degree-p Kummer line has character omega under the tame subgroup of Gal(K_k,p/Q_p), while mixed line has distinct rational invariant and root omega components. In either case line nontrivial, giving cyclic local degree p^ell and, since unique degree-p subextension is ramified, total ramification. (Alternatively this is the local argument of the full higher-depth LC theorem.) At every other rational prime, radical unit with residue characteristic prime to p gives unramified extension. Therefore T=1+p^d finite K_k-places ramified, all with full ramification p^ell, and no infinite ones.

Compute exact global unit norm index. At q, a unit is local norm from the tame totally ramified degree-p^ell extension iff its residue is a p^ell-th power; necessity by residue norm, sufficiency by Hensel on principal units plus scalar p^ell-th-power norm. The real units reduce inside F_(q^(f/2)), since conjugation lies in decomposition subgroup at q and acts as halfway Frobenius. Its multiplicative group has order prime to p because q^(f/2)≡−1 modp using primitive ord modulo p. Hence all real global units norm there. Root zeta_(p^k) has residue order p^k in F_(q^f), whose multiplicative order has p-valuation max(k,h) by LTE. Its image in quotient by p^ell-th powers thus has order p^s: writing a generator of the p-Sylow, this root has exponent p^(max(k,h)−k) times unit, so quotient order is p^max(0,ell−(max(k,h)−k)). This is identical at each q-place.

At p all real global units norm in L/K. Local Hilbert pairing with U zeta_(p^k) factors into pairings with rational U and root zeta_(p^k). For U and real unit, conjugation fixes arguments and inverts target mu_(p^ell), so symbol is 1 since p odd. For root radical (cyclotomic extension Q_p(zeta_(p^(k+ell)))/K_k,p), local reciprocity is restriction of rational reciprocity on norm to Q_p, and the real global unit's local norm at the unique p-place equals its global rational norm ±1, killed in the odd-degree cyclotomic quotient. Thus real global units norm at p in both depth branches. At all other places unramified extensions have every unit as local norm. For the root unit, if h≤ell then s=ell (since ell≤k), so q obstruction already has full possible order p^ell. If h≥ell+1, local L_p equals cyclotomic extension and EVERY global unit norm there by same rational norm argument, so no additional p-place obstruction. Consequently the norm index of root zeta_(p^k) modulo global norm units has exact p^s. These local conditions imply global norm by Hasse norm theorem for the cyclic extension L/K.

Finally complex conjugation in K_k gives epsilon²=(epsilon bar(epsilon))*(epsilon/bar(epsilon)), product real unit and root of unity for any global unit epsilon. The global norm quotient has exponent dividing p^ell (powers of global units norm as scalars), so squaring invertible and real units plus p-primary roots generate the quotient; prime-to-p roots killed. All real units are norms as proved. Hence exact [O_K^×:O_K^× cap N_(L/K)L^×]=p^s. Chevalley ambiguous formula gives
    |Cl(L)^G|=h_K p^(ell T)/(p^ell p^s)
             =h_K p^(ell p^d−s).

If p regular, all h_(K_k) prime-to-p by induction over K_(j+1)/K_j cyclic degree p, unique ramified p-prime, no real places: Chevalley ambiguous p-part prime-to-p if previous h prime-to-p (unit index a p-power); a nonzero finite p-class group acted on by p-group would have nonzero fixed subgroup, contradiction. Thus the induction is unconditional given regularity.

With h=1, d=0 and s=ell, so p-ambiguous size1 and full p-class group zero by same fixed point argument. For h≥2, let A=Cl(L)_(p). Its G-invariants have size p^(ell p^d−s). Norm to K kills A because h_K prime-to-p; extending this norm back to L equals product of conjugates, hence for every invariant class x, x^(p^ell)=1. So exponent of A^G≤p^ell, giving p-rank at least ceil((ell p^d−s)/ell) and hence same lower bound for A (subgroup p-rank≤ambient). This proves the stated rank amplification. For h≥4 with k=h,ell=1, d=h−1,s=1, rank≥p^(h−1)−1, degree D=p^h(p−1), unit p-rank D/2 (totally complex and contains mu_p). The sufficient Golod–Shafarevich criterion rank≥2+2 sqrt(1+D/2) for infinite ordinary p-class tower holds for all p≥3,h≥4: p^(h−1)−3≥(8/9)p^(h−1), squared is at least (64/81)p^(2h−2) >4+2p^(h+1) since p^(h−3)≥3. Thus tower infinite.

## Scope

The primitive rational base hypothesis means specifically one rational prime q source with U=±q^a and ord_p(q)=p−1. It applies to dyadic ±1, p>n, at primitive-root actual owners, not to arbitrary c with additional support unless independently reduced to this setup. Regularity is explicitly assumed for the full p-class zero/rank/tower inference; the ambiguous formula itself is unconditional. An infinite class tower is not contradictory, so this does not exclude a high-depth actual owner. Standard ingredients are Chevalley ambiguity, cyclic norm theorem, local Hilbert reciprocity and classical Golod–Shafarevich criterion, no analytic bound.
