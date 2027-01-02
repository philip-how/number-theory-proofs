# Literal factorial source-ideal hyperbola contrast and its base-change loss

2 January 2027. AI-assisted proof note; independently proof-checked within this project. No priority claim. Factorial counterpart of the audited dyadic two-source hyperbola anti-log contrast. Here a triple second difference cancels both the unknown logarithm of the factorial and the base-2 logarithm. It is an exact actual depth marker in weighted source-ideal ray coordinates, and computes the loss when transferred to the common unramified marked coordinates. Unlike the homogeneous dyadic source, a single non-Wieferich literal factorial prime can make that transfer vanish at all sufficiently high conductor levels. This is an arithmetic barrier, not a square-owner exclusion.

Fix signed nonzero integer c, large n, N=n!+c, actual exterior p>n dividing N, h=v_p(N). Choose three consecutive fixed integers j,j+1,j+2 positive, with 4^i+c and 4^i−c nonzero for each, and 4^(j+1)−c nonzero (choose j sufficiently large in terms of c). Define for i in this triple

    t_i=2^i, b_i=(t_i−c/t_i)/2, d_i=(t_i+c/t_i)/2;
    L_i=Q(sqrt(b_i²−n!)), β_i=b_i+sqrt(b_i²−n!).

For large n these fields are imaginary quadratic, and β_i has exact norm n!, because d_i²−b_i²=c. The fractional principal ideal of β_i is supported only over literal rational primes q≤n: trace 2b_i and norm n! are integral away 2 so β_i integral there, and any nonzero valuation at an odd rational prime would contribute to the norm, hence that rational prime divides n!. At 2 denominators are allowed and 2 belongs to the source set. For every q≤n there is at least one nonzero ideal valuation in this fractional principal ideal because its rational norm has positive q-valuation.

At actual exterior p sufficiently large in terms of c,j, all d_i,t_i are p-units and b_i²−n!=d_i²−N is a p-unit square modulo p, so p splits in every L_i. Orient its p-place toward the p-adic root d_i sqrt(1−N/d_i²). Then

    β_i=t_i−N/(2d_i)+O(p^(2h)),
    (β_i/t_i)²=1−N/(d_i t_i)+O(p^(2h)).

Taking the p-adic logarithm (zero on prime-to-p Teichmuller units), and using β_i/barβ_i=β_i²/n!, gives

    ℓ_i=log_p(β_i/barβ_i)
       =2i log_p2−log_p(n!)−N/(d_i t_i)+O(p^(2h)).

This is valid for h≥1 and p≥5; higher log terms have valuation at least 2h. The second difference

    T=ℓ_(j+2)−2ℓ_(j+1)+ℓ_j

cancels BOTH rational logarithms exactly, irrespective of their valuation. Since d_i t_i=(4^i+c)/2, put x=4^j and compute

    1/(16x+c)−2/(4x+c)+1/(x+c)
       =9x(4x−c)/((x+c)(4x+c)(16x+c)).

By our fixed j choice this is a nonzero rational and, for every sufficiently large exterior p, a p-unit. Thus the leading term T is −2N times this rational, with error O(p^(2h)), and

    v_p(T)=h exactly.

## Exact local ray coordinate and actual source ideals

Fix conductor p^m in each imaginary quadratic L_i. Since p split, the p-primary anti inertia coordinate is pZ_p/p^m Z_p via logarithm of the ratio of the two local components (as in the previously audited dyadic source-ray proof; global unit roots have prime-to-p order). For a p-unit fractional principal ideal (β_i), its ray anti class corresponds, up to the fixed Artin sign convention, exactly to ℓ_i. Its ordinary class vanishes, so its p-primary anti component belongs to inertia, without any hypothesis on ordinary class orders of individual source primes.

Write the fractional principal ideal as ∏_{P|q≤n}P^{v_P(β_i)}. Then its weighted sum of actual oriented source-prime ray classes, projected to the p-primary anti part, has coordinate ℓ_i. The second difference across the three quadratic fields (compare their identified scalar local log groups, not their full class groups) has exact order p^max(0,m−h). This is a literal-factorial source depth marker, valid for every sufficiently large exterior actual owner and irrespective of unknown cofactor prime factors.

## Base-change loss in the marked unramified anti group

Fix radical level a≥1, U=−n!/c, r=min(a,h−1), and the marked field K_i=L_i ζ_(p^a)((Uζ_(p^a))^(1/p^a)). The [exact CM anti filtration](actual-owner-wild-cm-anti-bank-square-depth-detector.md) gives an unramified anti image with log coordinate pZ_p/p^(a+r), from the full ray modulus p^(2a).

For every source q≤n, v_q(U) is a positive integer <p. The local ramification index of L_i/Q is at most 2, so the U valuation at a source place is a p-unit, and the marked radical extension over the corresponding cyclotomic local field is totally ramified of degree p^a. If f_{i,P} is its residue degree over the original L_i-place P|q, the cyclotomic base change therefore gives

    f_{i,P}=lcm(f_{L_i,P}, ord_(p^a)(q))/f_{L_i,P},
    v_p(f_{i,P})=max(0,a−d_q),

where f_{L_i,P}≤2 and d_q=v_p(q^(ord_p(q))−1). These formulas apply even if the original source place is ramified in L_i/Q; cyclotomic base change at q≠p is unramified.

Let F0 be the least common multiple of these positive residue degrees over the supporting source places in the three β ideals. Because each literal q≤n contributes a place to each ideal's norm, its valuation is

    v_p(F0)=max(0,a−d_min),   d_min=min_(q≤n) d_q.

For each supporting P choose any actual prime in K_i above it. Artin norm compatibility gives its Frobenius in the marked unramified anti image by restriction of f_{i,P} times the original source ray class. Multiply this Frobenius by the integer F0/f_{i,P} and by the actual ideal valuation v_P(β_i), then sum over the supporting places; the resulting source-generated class has coordinate F0 ℓ_i modulo p^(a+r). Consequently its triple second difference has exact order

    p^max(0,a+r−h−max(0,a−d_min)).

In particular for a≥h this is p^(min(a,d_min)−1) (with exponent nonnegative since d_min≥1). If even one literal source prime is non-Wieferich, d_min=1 and the lifted source contrast disappears in this common-multiplier transfer at every a≥h. The pointwise tilted prime-product theorem proves d_min=1 for all p≤exp((e−ε)sqrt(n)); its higher-level variant bounds d_min at much larger heights. This is a precise reason the dyadic single-source Frobenius contrast cannot be copied naively to the factorial setting: the base-change residue-degree loss is controlled by the least Fermat depth among ALL literal factorial primes.

This does not claim every possible choice of weighted source Frobenius contrasts vanishes: the common-multiplier construction is a specified exact one, which avoids dividing by nonunits. Other source class combinations may survive, as may abstract ray capacity and unrelated class group directions. The exact pre-base-change ray contrast still detects h, and none of these results excludes a genuine square owner.


---

## Addendum: Lossless actual source-ray transfer by a common totally ramified auxiliary field

2 January 2027. This resolves the specific common-multiplier base-change loss for the actual factorial hyperbola source contrast if one permits a different, explicitly constructible auxiliary field. It does not claim that the original cyclotomic-marked field has no such loss, or that this construction excludes actual squareowners. Its distinction is that EVERY literal factorial source prime is totally ramified in the auxiliary field, rather than acquiring the potentially large cyclotomic residue degree.

## 1. Pointwise auxiliary-field construction with prescribed p-local ray absorption

Fix large n, actual exterior p>n of n!+c (or any p>n for the construction alone), and integer ray conductor level m>=1. Put D=p^(m-1); let Q_p^cycl be the unique p-primary subfield of Q_p(zeta_(p^m)), cyclic totally ramified of degree D (for m=1 take Q_p). There exists a global number field J/Q of degree exactly D with:

- J has a single place above p and its completion is Q_p^cycl.
- Every literal rational prime q<=n is totally ramified in J with residue degree 1.
- J can be obtained from integer polynomial coefficient congruences and the actual n!, without any factorization of the unknown cofactor n!+c.

For m=1 take J=Q. For m>=2 choose an integral primitive generator of Q_p^cycl, with monic irreducible polynomial g(X) in Z_p[X] of degree D. For example a local uniformizer is a generator because its valuation has denominator D, so its minimal polynomial is Eisenstein. By Krasner's lemma (or continuity of simple roots and Krasner's bound), there is a finite precision p^N such that every monic degree-D polynomial whose coefficients agree with g modp^N is irreducible over Q_p and its root field is Q_p-isomorphic to Q_p^cycl. More concretely select N so a nearby root exists by the usual Hensel/Krasner argument; the root field contains that of the g root by Krasner, their degrees equal D.

Let A=n!, and choose a monic integer polynomial

    F(X)=X^D + A c_(D-1) X^(D-1)+...+ A c_1 X + A c_0,

with every integer coefficient A c_j congruent to the corresponding g coefficient modp^N, and additionally c_0≡1 mod rad(A) (the product of literal primes q<=n). Such coefficients exist by CRT because p>n and hence gcd(p,A)=1; the constant coefficient CRT uses also the coprime modulus rad(A). This is a finite explicit choice of congruence representatives. At any q<=n the constant coefficient has valuation w_q=v_q(A), all other nonleading coefficients have valuation at least w_q, and

    1<=w_q<n<p.

The q-adic Newton polygon is therefore the single segment joining (0,w_q) to (D,0). Every root has valuation w_q/D in lowest terms, since D is a p-power and w_q is prime to p. Every local root field has ramification index divisible by D; degree <=D forces degree and ramification index exactly D and residue degree 1. Thus F is irreducible over every literal q and gives a unique totally ramified local extension there. At p, the coefficient approximation gives the prescribed local cyclotomic p-primary field. The global polynomial is irreducible (already locally at p or q); define J by any root of F.

This construction does not require J/Q to be Galois. The only p-local input is the elementary existence of the degree-D p-primary local cyclotomic subfield and the standard Krasner stability of finite separable local extensions under sufficiently close monic coefficients.

## 2. Transfer of an actual hyperbola ray field with no source residue loss

Use any one of the literal hyperbola quadratic fields L_i and norm-n! elements beta_i from the independently audited source-ray contrast. At the actual p, L_i is imaginary quadratic split at p. Let E_i/L_i be the full p-primary ray class extension of modulus p^m O_(L_i). Set K_i'=L_i J with the same auxiliary field J just constructed.

At every p-place of K_i', the completion contains Q_p^cycl. Since the exponent-p-primary local conductor <=p^m extensions of Q_p have ramified part contained in this cyclotomic p-primary extension after unramified base change, local class field theory shows E_i K_i'/K_i' unramified at p. Away p E_i/L_i is unramified, so unramifiedness persists after any base change. There are no real places because L_i imaginary quadratic. Thus the compositum is an everywhere unramified abelian p-extension of K_i'.

Moreover K_i'/L_i is totally ramified at every literal source prime P of L_i over q<=n, with residue degree 1. Indeed J/Q_q is total degree D, and L_i's local extension has degree at most two, coprime to D. Their local intersection is trivial. One can see the full ramification index of the compositum is the product of the two ramification indices: the absolute value group contains 1/D from J (in terms of v_q) and 1/e(L_i/Q_q) from L_i, which together give 1/(D e(L_i/Q_q)) because coprime. The degree upper bound and residue field from L_i then force ramification index D relative to L_i and unchanged residue field. This works at split, inert and ramified source places alike. It also establishes that K_i'/L_i has degree D and a single extension of every source place.

Since E_i/L_i is unramified at every source q!=p whereas K_i'/L_i is totally ramified at such a place, their global intersection is L_i: any intermediate subfield of a unique total local extension is itself totally ramified with ramification index equal to its global degree, which must be one if also unramified. Therefore

    Gal(E_i K_i'/K_i') ≅ Gal(E_i/L_i)

by restriction, with no ray class quotient lost. For a literal source prime P of L_i and the unique prime P' of K_i' above it, arithmetic Frobenius in the unramified extension E_i K_i'/K_i' restricts to precisely the original ray Frobenius of P because f(P'/P)=1. No common multiplier, no division by a p-nonunit, and no dependence on the least literal Fermat depth d_min remains.

Projecting to the p-primary anti part under imaginary quadratic conjugation and weighting by the actual ideal valuations v_P(beta_i) thus recovers the original principal-ideal anti log coordinate

    ell_i = log_p(beta_i/bar beta_i) mod p^m

inside the full transferred unramified anti class group. As before the weighted principal class lies in the anti inertia subgroup identified with p Z_p/p^m Z_p (not all ray class elements need be inertia). The triple second difference across these exact identified source coordinates has the original order p^max(0,m-h) at the actual depth h=v_p(n!+c), with zero versus nonzero distinction at every conductor. Taking m=h+1 gives a surviving order-p scalar contrast. This resolves the specific residue-degree loss of the original cyclotomic-marked base change, at the cost of constructing a different auxiliary field depending on p,n,m.

## 3. Simultaneous common-field realization and independent anti characters

One can place all three hyperbola fields in a common field M=L_j L_(j+1) L_(j+2), multiquadratic split at p, and use K'=M J. For sufficiently large n the three imaginary quadratic fields are pairwise distinct. More generally for any fixed finite distinct nonnegative rational b_i² (as in these hyperbola parameters after choosing j large in terms of c), their squareclasses b_i²-n! are independent for sufficiently large n. Here is an elementary proof of the stronger statement. Multiply all b_i²-n! by a common rational-denominator-clearing integer square so they become negative integers A_i=B_i - d² n! with fixed distinct integers B_i. An odd-number product is negative and not a rational square. For any fixed even subset of size 2s, its product as polynomial in the integer X=d² n! is monic with simple distinct roots B_i and is not a polynomial square. The formal square-root expansion at infinity has rational polynomial part Q(X) of degree s and remainder tending to zero. The remainder is not identically zero (otherwise the product is a polynomial square), and is nonzero for all sufficiently large X since its first nonzero Laurent coefficient dominates. The rational values Q(X) at integers have denominator uniformly bounded. Thus the positive square root of the product cannot be an integer for sufficiently large X: it is nontrivially within less than the reciprocal of that fixed denominator of Q(X), whereas any distinct integer is at least that distance away (including when Q(X) itself is an integer). An integer which is a rational square is an integer square. This proves independence for every one of the finitely many subsets. In particular the fields here give distinct quadratic characters of Gal(M/Q).

At every q<=n the same value-group argument shows K'/M is total of degree D and residue degree 1. At p, M is completely split and J supplies the prescribed p-primary cyclotomic completion. Let E be the compositum over M of all E_i M. Each E_i M/M is an abelian p-extension unramified outside p, because its base extension from L_i is coprime degree. The full E/M is likewise an abelian p-extension unramified outside p. As above E∩K'=M by total ramification at any literal q, and E K'/K' is everywhere unramified with Galois group Gal(E/M).

The ray class extension E_i/L_i is Galois over Q because the rational modulus p^m is invariant under quadratic conjugation. Thus E/M is stable under the Gal(M/Q) action on its abelian p-group. The restriction G=Gal(E/M)→Gal(E_i/L_i) is surjective for each i (E_i∩M=L_i by coprime degree). On the p-primary anti part of the i-th group this Gal(M/Q) action is the scalar quadratic character chi_i belonging to L_i: any automorphism trivial on L_i conjugates through an element of Gal(E_i/L_i), which is abelian, and the nontrivial quadratic conjugation acts by inversion on its anti part. Since the group of characters has order a power of two prime to p, the integral character idempotents act on finite abelian p-groups (divide the sum by the odd-invertible order). For each i, projecting G by the chi_i idempotent and restricting to that anti part is still surjective and kills all the other distinct chi_j anti factors. Hence the joint anti restriction G→product_i Gal(E_i/L_i)^- is surjective. This proves their independence in the common unramified extension over K', rather than only separate scalar ray coordinates.

Actual source primes still transfer correctly: for P|q in L_i and a prime of M above P, the residue degree f(M/L_i) is at most two, hence a p-unit. Indeed residue degrees over Q in a multiquadratic field are at most two even at ramified places. The additional J base change has residue degree one. Arithmetic Frobenius in E K'/K' restricts to f(M/L_i) times the original source ray class of P. Multiplying by the inverse of this scalar in the finite p-primary quotient and applying the chi_i character projection recovers the i-th oriented source ray class in its independent factor. The character projection is an algebraic combination of conjugates in Gal(E/M), which corresponds to conjugates of source primes of M over q; although K'/Q need not be Galois, all such M source primes have unique lifts to K' and yield the corresponding Frobenius. It therefore preserves the subgroup generated by actual literal source Frobenii.

Weight these recovered classes by the actual v_P(beta_i). The resulting source-generated subgroup contains the embedded anti principal-log directions ell_i in each independent anti factor. Comparing their fixed coordinates in pZ_p/p^m Z_p gives the exact scalar hyperbola contrast T of order p^max(0,m-h) with NO loss. This is a simultaneous common-field realization of the pre-base-change depth marker by genuine literal-source Frobenii in an everywhere unramified extension. We are comparing identified inertia coordinate groups, not asserting that the scalar sum is a canonical element of the whole class group without specifying a quotient map.

## Scope and remaining barrier

This construction is not the original marked radical field; it deliberately replaces the cyclotomic residue-degree losses by total ramification at the literal sources. Its degree p^(m-1) is large and depends on actual p and the detector conductor m. It shows the previously established common-multiplier loss is a feature of that specific marked construction, not an intrinsic impossibility of transferring the weighted source contrast to any unramified field. The surviving source directions do not contradict the existence of an actual squareowner: no general bound forces these source Frobenii to vanish, and no sharp class-number bound for these engineered auxiliary fields follows. No unrestricted fixed-shift squarefree-infinitude or singleton rarity result is claimed.
