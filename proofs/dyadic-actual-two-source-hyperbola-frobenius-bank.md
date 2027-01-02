# Actual dyadic source-2 ray logarithm contrast isolates the precise marked owner depth

2 January 2027. This is a source-specific arithmetic statement, not just arbitrary companion rank or tower generation. For every fixed signed odd c and sufficiently large actual p|2^n+c, two explicit imaginary rational hyperbola companions have oriented prime-over-two ordinary class order prime-to-p and an exact local anti-log contrast of valuation h=v_p(2^n+c), with the unknown base-2 Fermat logarithm eliminated. For p∤n the corresponding source Frobenius contrast in the ordinary unramified marked wild class quotient has an explicit exact order; at homogeneous exterior native rows it realizes p^(h−1) for every a≥h. No class rarity or contradiction follows.

## 1. Explicit imaginary companions and exact rational prime-2 source relation

Fix odd nonzero integer c, F=2^n, N=F+c>1, with n sufficiently large depending on c. Let p≥5 be an actual odd prime of N; automatically p∤c. For integers j from the fixed set {1,...,12} put
    t_j=2^j, b_j=(t_j−c/t_j)/2, d_j=(t_j+c/t_j)/2.
Then d_j²−b_j²=c, b_j+d_j=t_j, b_j−d_j=−c/t_j. All b_j,d_j rational 2-units at any odd prime except possible numerator factors. Since c odd, v₂(b_j)=−j−1, and b_j≠0, d_j≠0 (c cannot equal ±4^j). For n sufficiently large F>b_j² for all these finitely many j. Hence define actual same-exponent imaginary quadratic companion
    K_j=Q(√(b_j²−F)),  β_j=b_j+√(b_j²−F).
This uses rational square scaling; multiplying radicand by 2^(2j+2) gives integer and same squareclass. Norm_{K_j/Q} β_j=F=2^n.

At 2, write the radical as b_j√(1−F/b_j²). Since v₂(F/b_j²)=n+2j+2≥3, the square root exists in Q2 and may be taken in 1+4Z2. Thus 2 splits in K_j. On the branch toward +b_j the value β_j=2b_j plus a term of strictly larger 2-adic valuation (since sqrt−1 has valuation≥2), so its valuation is exactly −j. On the conjugate branch it has valuation n+j because norm 2^n. As β_j is integral outside 2 (its trace 2b_j and norm 2^n lie in Z[1/2]), its fractional principal ideal is
    (β_j)=P_j^(−j) ar P_j^(n+j),                (1)
where P_j is the oriented dyadic prime at the valuation −j branch. All other valuations zero by norm. Thus the ordinary ideal class of P_j has order dividing n+2j, because P_j ar P_j=(2). The same identity holds in invertible fractional ideals of any p-power conductor ring order, since all these ideals avoid p.

## 2. Exact local anti-log after cancelling base 2

Suppose p∤d_j. At p,
    b_j²−F=d_j²−N,
so the actual companion splits (nonzero square modp), and choose the p-embedding of the radical toward d_j. Its unique root in Qp is d_j √(1−N/d_j²), since N≡0 modp. Put h=v_p(N)≥1, and take the p-adic logarithm on p-units, with prime-to-p Teichmüller factors killed. Then in this p-embedding
    β_j=t_j−N/(2d_j)+O(p^(2h)),
    β_j/t_j=1−N/(2d_j t_j)+O(p^(2h)).
The expansion follows from the binomial analytic square root at p odd; p-unit denominators d_j,t_j. Consequently, because Norm β_j=2^n,
    R_j := (β_j/arβ_j) 2^(n−2j) = (β_j/t_j)²
          =1−N/(d_j t_j)+O(p^(2h)),
    v_p(R_j−1)=h exactly.                         (2)
This already gives a direct exact local marker for the ACTUAL dyadic prime's source S-unit, retaining the same n,c and arbitrary p-height. Taking log gives
    L_j := log_p(β_j/arβ_j)
        =(2j−n) log_p 2 − N/(d_j t_j)+O(p^(2h)).   (3)
The p-adic logarithm's higher terms have valuation ≥2h for p≥5, since v_p(N)≥1. This holds regardless of whether p is Wieferich to base2 or whether h equals base2's own Wieferich depth.

## 3. Two good indices eliminate unknown base2 log, exact h

Take p sufficiently large depending only on fixed c (e.g. p>4^12+|c|+24). Then every d_j is nonzero modp, since 4^j+c is a nonzero integer of absolute value smaller than p. At most one j in the fixed menu has p|(n+2j), since pairwise differences of those integers are nonzero of size <p. Removing that one still leaves a run of at least four consecutive good j.

Write a_j=2j−n and f(j)=(2j−n)(4^j+c). The values f on any run of four consecutive indices cannot all be equal modulo p. Indeed
    D_j=f(j+1)−f(j)=(6j−3n+8)4^j+2c,
    D_(j+1)−4 D_j =6(4^(j+1)−c).
If three consecutive differences were zero modulo p, the second identity twice gives c≡4^(j+1)≡4^(j+2), impossible since p≥5. Thus choose two good j,k in that run for which f(j)≠f(k) modp. Both ordinary oriented 2-ideal class orders divide n+2j or n+2k prime-to-p. Subtract the two exact logs:
    T := a_k L_j−a_j L_k
       = −N [a_k/(d_j t_j)−a_j/(d_k t_k)] + O(p^(2h)).
Here the base2 log cancels identically. Since d_i t_i=(4^i+c)/2, the bracket has numerator d_k t_k a_k−d_j t_j a_j=(f(k)−f(j))/2, a p-unit. Therefore
    v_p(T)=h exactly.                              (4)
This works for any actual p above the fixed threshold, including p of arbitrarily large height and p dividing n; only the later unramified Frobenius statement will assume p∤n.

## 4. Exact meaning as a source-ideal ray coordinate

Fix conductor p^m with m≥1 in an imaginary companion K_j. Because p split, the scalar-free local p-primary ray group (equivalently anti inertia in its p-primary ray class field) is isomorphic to p Zp/p^m Zp via log ratio of the two local components. Explicitly the p-primary residue units at the two split places are each 1+pZp/(1+p^mZp); their scalar diagonal has zero anti ratio, and anti projection onto (u,u^−1) maps by ratio u², an isomorphism since p odd. Global units of imaginary quadratic K_j are roots of unity of order dividing 6, prime-to-p for p≥5, so give no p-primary relation. Thus the local log ratio identifies the exact anti inertia kernel with the displayed additive group. The same identification follows from the ring-class exact sequence with scalar-unit quotient. All orientation/log conventions fixed by chosen p-embedding; invert all signs if choosing opposite Artin convention.

Let (ell_{j,m}) be this coordinate on the p-primary anti component of the ray ideal class of P_j. This component lies in local inertia since ordinary class order divides n+2j and is prime-to-p for good indices. Choose the local principal-to-class sign convention mapping residue of γ to the class of its fractional principal ideal (γ) in the ray/order class. Applying (1) to anti parts, scalar rational ideal (2) has no anti component, so exactly
    −(n+2j) ell_{j,m}(P_j) = L_j mod p^m.           (5)
No assumption on the ordinary class number is made. In particular each L_j valuation determines the exact p-order of the corresponding actual source prime class. The weighted contrast
    −a_k(n+2j) ell_{j,m}(P_j) + a_j(n+2k) ell_{k,m}(P_k)
      = T mod p^m
in identified local coordinates has exact additive order p^max(0,m−h). At m=2 it is nonzero for h=1 and zero for h≥2; every further depth reduces exactly one power in the contrast. This is an actual two-source depth test independent of log_p 2.

One can also characterize the minimum individual source depth. Put w=v_p(log_p 2)=v_p(2^(p−1)−1). If w>h, (3) gives v_p(L_j)=h for every good j. If w<h and p∤a_j, (3) gives v_p(L_j)=w; there is at most one j in the menu with p|a_j, so good such j exist. If w=h, every L_j has valuation≥h, and the pair chosen in §3 cannot both have larger valuation since T exact h. Thus among the good menu the minimum individual L_j valuation equals min(w,h). This is a separate source-order assertion.

## 5. Ordinary unramified source Frobenius contrast in the marked twist

Assume additionally p∤n. Fix a≥1, put U=−2^n/c, r=min(a,h−1). For good j let E_j/K_j be the p-primary ray class field modulus p^(2a) and its anti subextension, and natural marked
    C_j=K_jζ_(p^a), M_j=C_j((Uζ_(p^a))^(1/p^a)).
By the earlier exact wild anti-ray filtration (with k=0 CM quadratic), the anti inertia injects in the marked base change, and its maximal everywhere unramified image has quotient C_(p^(a+r−1)), i.e. log coordinates pZp/p^(a+r)Zp. All of this is the same local/global proof: p split, μ_p absent, rational U with marked depth h. The E_j^- intersection with M_j lies in a cyclotomic abelian field and hence trivial by anti conjugation; after killing the exact relative inertia subgroup, the unramified anti class quotient contains this coordinate. Unrelated ordinary class parts do not matter because the source class's anti p-primary part already belongs to the local kernel.

At the oriented source prime P_j above 2, K_j completion is Q2. C_j adds an unramified cyclotomic extension of residue degree
    f_2=ord_(p^a)(2).
The marked radical extension from C_j has degree and ramification p^a at each such place, because v₂(U)=n coprime to p (c odd), ζ a unit, and the reduced denominator of the radical valuation is p^a. Thus every actual prime of M_j above P_j has residue degree f_2 over P_j. Its Frobenius in the marked unramified anti quotient restricts to the base anti ray source class multiplied by f_2, by Artin base-change/norm compatibility. Denote its normalized log coordinate by (ell^{mathrm{unr}}_jin p Z_p/p^{a+r}Z_p), so
    −(n+2j) ell^{mathrm{unr}}_j = f_2 L_j mod p^(a+r).
Here restriction from an ordinary class to the specified anti p-quotient is understood; source fields for j,k may be different and their coordinates are compared in the common scalar log quotient, not identified as one prime.

Consequently the same weighted contrast of the two actual source Frobenius classes has order
    p^max(0, a+r−h−max(0,a−w)),                     (6)
because (4) gives valuation h, and LTE gives v_p(f_2)=max(0,a−w). This is exact, not just a lower bound on some unknown ordinary class. The individual source with L_j minimal valuation min(w,h) has Frobenius order
    p^max(0, a+r−min(w,h)−max(0,a−w)).              (7)
For a≥max(h,w), we have r=h−1, so (6) is p^(w−1), while (7) is p^(max(w,h)−1). In particular on homogeneous c=±1 exterior native owners (or any p∤n actual factor of 2^n±1), LTE gives h=w. Therefore for every a≥h the contrast (6) and one individual source (7) both have EXACT order p^(h−1) in the respective specified ordinary unramified class quotients. At a=1 for ordinary h=1 the contrast vanishes, as required.

## Scope and overlap

The [earlier one-source proof](actual-cofactor-anticyclotomic-source-depth.md) gives exact one-source anti-log from the square-root coefficient at actual ±1 cofactor, not these rational hyperbola companions with norm exactly 2^n for arbitrary signed c. Prior companion ray/tower work gives large rank but does not choose a definite physical source ideal or eliminate the unknown base2 Fermat log by a two-source contrast. The present calculation does both. We do not claim the two imaginary fields are always distinct (unnecessary because comparison uses their chosen local coordinates); no independence of their total class groups is needed. The exact source order is compatible with genus and ray group capacity, and cannot itself rule out an actual square owner. It is a source-specific structural marker, not a squarefree-infinitude argument.


---

## Addendum: Growing actual 2-source Frobenius bank in one common wild marked field

2 January 2027. Extension of the exact two-source hyperbola anti-log contrast above. This yields many independent ordinary unramified class SOURCE DIRECTIONS from the actual rational prime 2, not merely abstract rank. It does not show original square-owner rarity. The bank is smaller than arbitrary anti-ray rank, but each axis is witnessed by Frobenius of genuine oriented primes above 2 in a common field.

Fix odd signed c≠0, N=2^n+c, actual odd p|N sufficiently large, and assume p∤n for the ordinary unramified Frobenius conclusion. Write h=v_p(N), w=v_p(log_p 2)=v_p(2^(p−1)−1). For j≥1 use the rational hyperbola companions of the previous note:
    t_j=2^j, b_j=(t_j−c/t_j)/2, d_j=(t_j+c/t_j)/2,
    K_j=Q√(b_j²−2^n), β_j=b_j+√(b_j²−2^n),
with chosen p-branch toward d_j. Oriented 2-ideal P_j satisfies (β_j)=P_j^(−j) bar(P_j)^(n+j), and the local anti logarithm
    L_j=(2j−n)log_p2 − N/(d_j t_j)+O(p^(2h)).
We prove a bank of m≫_c min(√n,log p) independent quadratic companion characters with EXACT L_j depth min(w,h), and source-generated anti directions in a common marked field. All implied constants fixed with c; assume n,p large enough for the displayed bank size.

## 1. Effective growing squareclass independence of the actual negative companion radicands

Take J a positive integer with J≤κ_c√n and J≤(log p)/(2 log4) (small absolute or c-dependent κ). For each j=1,...,J the rational b_j has square size ≤O_c(4^J), so 2^n>b_j² for n large and every radicand Z_j=b_j²−2^n is negative. The b_j² are distinct: if t_j−c/t_j equals ±(t_i−c/t_i), algebraically either t_i=t_j, or c=±t_i t_j, impossible for fixed odd c and i,j≥1 distinct (their product even).

A nonempty odd subset product of Z_j negative, nonsquare. For an even subset of size 2d, clear dyadic shift denominators simultaneously by D=2^(2J+2). Each A_j=D b_j² is a distinct nonnegative integer with log(2+A_j)=O_c(J+1). The subset product of the Z_j has the squareclass of the integer
    ∏_{j in subset} (X−A_j), X=D 2^n,
because the even denominator D^(2d) is a square. Apply the precise polynomial square-root grid lemma from the effective literal companion theorem, with distinct shifts −A_j and C_*=max(2,A_j). That proof applies to negative shifts with |shift|≤C_* and uses x≥4C_*; here x=X≫C_*. The analytic series ∏(1−A_j u)^(1/2) has coefficients bounded on |u|=(2C_*)^−1, denominator dividing 4^i at degree i. Its polynomial truncation degree d at X differs from the positive square root by a strictly nonzero amount <4^(-d) whenever X>1+(J+2)(12C_*)^(J+2). Nonzero follows by clearing denominator of P−Q² and the same root bound. This inequality holds for n≥A_c(J+1)² by log C_*=O_c(J+1). So the even product is not square either. Thus all J true negative companion classes are independent over Q, effectively with J≈κ_c min(√n,log p).

Since 4^J≤√p and c fixed, for sufficiently large p every d_j is a p-unit (4^j+c nonzero of abs <p). Each actual p splits in every K_j because b_j²−2^n=d_j²−N. Also 2 splits in every K_j by the explicit local root argument in previous note. Hence both p and 2 split completely in any compositum of these selected fields.

## 2. Many exact minimum-depth source logarithms

Discard the at most one j∈{1,...,J} with p|(n+2j), since 2J<p. Those remaining have source P_j ordinary class order dividing n+2j prime-to-p. Now put a_j=2j−n. If w<h, equation for L_j implies exact v_p(L_j)=w whenever p∤a_j, discarding at most one further index. If w>h every remaining index has v_p(L_j)=h, since d_j t_j p-unit. Finally if w=h, after dividing by p^h and reducing modulo p the cancellation condition v_p(L_j)>h is
    (2j−n)(4^j+c) ≡ constant modp,
since both leading log2 and N/p^h are p-units. As checked in the prior contrast, f(j)=(2j−n)(4^j+c) cannot be constant on four consecutive indices: if its three consecutive differences vanish, subtracting four times one difference from the next gives c≡4^(j+1)≡4^(j+2), impossible p≥5. Divide full menu into disjoint consecutive runs of 4; discard any run containing the single bad index for n+2j. Each other run contains at least one index with exact L_j depth h, so ≫J indices have that exact minimum depth. In all cases select m≫J indices with
    p∤(n+2j),   v_p(L_j)=min(w,h).
These fields are automatically distinct and their multiquadratic generators independent by §1.

## 3. Individual actual source Frobenius order and simultaneous common field

Fix a≥1, r=min(a,h−1), U=−2^n/c. Let
    M=∏_{selected j} K_j         (compositum),
    K=Mζ_(p^a)((Uζ_(p^a))^(1/p^a)),
    K'_j=K_jζ_(p^a)((Uζ_(p^a))^(1/p^a)).
Then M has exact degree 2^m, CM, p and 2 split completely, and [K:Q]=2^m p^a φ(p^a) by the prior local degree lemma. For each j, K'_j⊂K and [K:K'_j] divides 2^(m−1) (base change M/K_j).

Let E_j^-/K_j denote anti part of its p-primary ray field modulus p^(2a), so its anti inertia is cyclic C_(p^(2a−1)). The established exact anti filtration, applied with M=K_j, gives an everywhere unramified abelian p-extension W_j/K'_j: the maximal unramified subextension of E_j^- K'_j/K'_j. Its marked anti inertia image is C_(p^(a+r−1)), identified with pZ_p/p^(a+r)Z_p via log ratio of the two p-local components. The source p-primary anti part of P_j lies in inertia (ordinary class order prime-to-p); its source log coordinate is −L_j/(n+2j), as proved in the two-source contrast.

At an oriented P_j|2, K_j completion Q2, cyclotomic degree residue f=ord_(p^a)(2), and marked radical is totally tame degree p^a at 2 since v₂(U)=n and gcd(n,p)=1. Thus the actual prime of K'_j above P_j has Frobenius in W_j restricting to f times source class; exact order in its anti image is
    p^e,    e=max(0,a+r−min(w,h)−max(0,a−w)).
This follows from v_p(f)=max(0,a−w) and exact source logarithm. Its conjugate Pbar_j gives the negative of that source anti Frobenius, same residue f. This holds for all primes of K'_j above a given P_j because any place over2 has same degrees and the extension is abelian. For a≥max(h,w), e=max(h,w)−1. In particular if h≥2 then e≥1; for homogeneous actual p∤n owner (c=±1), h=w by LTE, hence e=h−1 exactly.

Since [K:K'_j] is prime-to-p, the abelian p-extension W_j/K'_j is disjoint from K over K'_j. Therefore W_j K/K is unramified abelian with exactly the same Galois group and no loss of this source order. Let W be the compositum over K of all W_j K. It is unramified abelian p-extension of K. Its Galois group maps injectively into the product of the individual G_j=Gal(W_j/K'_j) via restriction (no need to assume mutual disjointness). We show actual source Frobenius images alone span a direct product of the claimed cyclic directions in this product.

Because 2 splits completely in M, choose a prime Q_0 of M above 2 mapping to all the chosen oriented P_j simultaneously: the signs of the m independent quadratic generators correspond to each of the 2^m embeddings into Q2, so all choices possible. As σ ranges over Gal(M/Q)=C₂^m, Q_σ=σ Q_0 gives all sign combinations; its restriction to K_j is oriented P_j if character χ_j(σ)=+1, conjugate if −1. Choose any prime of K above each Q_σ. The completion of K there agrees with the corresponding K'_j completion (both obtained by adjoining the same rational radical and cyclotomic roots to Q2, since M and K_j both split completely at 2). Thus its residue degree over the K'_j place is one, and the Frobenius projection in G_j is exactly χ_j(σ) g_j, where g_j is the source anti Frobenius of order p^e just computed. The source class has no unrelated ordinary p-part, and anti Frobenius sign follows from conjugation on E_j^-; it does not require K'_j itself to be normal over Q.

The subgroup generated by these actual source Frobenius tuples is precisely ∏_{j selected}⟨g_j⟩. Inclusion one way is clear. For each selected i, take the additive sum over σ of χ_i(σ) times its Frobenius tuple. Its j-coordinate is (Σ_σ χ_i(σ)χ_j(σ))g_j, which equals 2^m g_i in coordinate i and zero elsewhere by character orthogonality. Since p odd, multiplication by 2^m is invertible on each p-cyclic factor, so the source subgroup contains every coordinate axis. This proves the direct product assertion without assuming independence of the full class groups of different fields.

Consequently the IMAGE of the subgroup of Cl(K) generated by actual primes over rational 2, in the unramified Galois quotient Gal(W/K), contains (and in the anti source coordinates equals) (C_(p^e))^m. This is a statement about a source-generated subgroup in an ordinary unramified abelian class quotient, not an assertion that the source classes generate the full class group or are independent mod p Cl(K). In particular their source-generated image has rank m and exponent p^e, with m≫_c min(√n,log p); any finite abelian p-group containing this direct product also has a quotient of that type abstractly, though that abstract quotient need not retain these same source generators if they are buried in p-powers. At homogeneous exact square owner h=w≥2 and a≥h, the actual source image is (C_(p^(h−1)))^m.

## Scope

This quantitatively strengthens the two-source contrast and the arbitrary companion anti-ray rank by producing genuinely independent directions witnessed by ACTUAL source 2 primes in one common marked field. It uses only fixed c, original n, true rational mark U, effective growing hyperbola companions with norm exactly 2^n, and local/global class transfer. The p-class exponent/depth formulas still fit the ordinary ray and genus capacity; no contradiction with an actual owner or bound on its density follows. No claim of novelty priority.
