# Two-ray asymmetric split-support screen and disjoint large-prime inventory (AI-assisted partial, 27 December 2026)

This is an unconditional quantitative restriction on actual high ordinary square owners of the fixed shift +3, continuing the [published actual cofactor angular norm theorem](dyadic-plus3-actual-cofactor-angular-norm-screen.md). It no longer assumes conjugation invariance or angular closeness, and handles arbitrary moving preset support alphabets for two nonparallel rays. It uses an S-unit equation to count possible owners and their actual ordinary periods to clear rows. It does not assert that arbitrary actual owners satisfy the two-ray support restriction, nor answer fixed-shift squarefree infinitude. 

## 1. Actual norm data and asymmetric support transfer

Use the already audited actual norm construction from the preceding angular norm theorem. For X<n≤2X, ordinary p>X, p≥5, with p²|2^n+3, let d=3 on even rows or d=6 on odd rows. There are integers a,b,C,D and (r,q)=(1,3), (1,6), or (2,3) with rq=d and
    C=r a²−q b², D=2ab, p=r a²+q b²,
    C²+dD²=p².
They arise from the actual generator ρ=C+D√(-d) of the p-ideal square dividing the actual norm element (see preceding angular construction). In particular gcd(a,b)=1, a,b nonzero for p≥5, D≠0, |D|≤p/√d<p, and gcd(C,D)=1: any common rational prime divisor would divide p, hence p|D, a contradiction.

For a nonzero integral ray (s,t) with s≠0 and J=t²+d s² nonsquare, let L=sC−tD, M=dsD+tC, ξ=M+p√J. Then
    N_{Q(√J)/Q}(ξ)=M²−Jp²=−dL².
For p>J, L≠0 and p∤L as in the previous exact invariant-ideal proof: p|L implies p|M, determinant J of the two linear forms p-unit, hence p|C,D impossible. (L=0 is impossible at nonsquare J regardless of p.)
Call a rational prime ℓ an *asymmetric split prime of the ray* if it splits in Q(√J) and the valuations of ξ at its two prime ideals over ℓ differ. This is the actual norm integer ξ just defined. Every ℓ|L outside primes dividing 2dJ is such an asymmetric split prime when p>J: ℓ≠p, and the norm equality gives M²≡Jp² modℓ, so J is a nonzero square modℓ, implying splitting, away from ramification. The difference ξ−barξ=2p√J is an ℓ-unit at those places; both ideals cannot divide ξ because conjugation swaps them. Since rational norm has ℓ-valuation 2v_ℓ(L)>0, exactly one ideal carries the whole exponent 2v_ℓ(L). Conversely any asymmetric split prime divides dL by the same norm identity. Thus outside fixed ray-bad primes, ordinary prime support of L and its actual asymmetric split-prime support coincide.

## 2. Two-ray quantitative count, no prime-height cap

Fix two nonparallel integral rays (s_i,t_i), i=1,2, with s_i≠0 and J_i=t_i²+d s_i² nonsquare, Δ=s_1 t_2−s_2 t_1≠0. Permit the rays to vary later, but fixed at any given count. Assume p>max(J_1,J_2). Let S be any finite preselected set of rational primes of size z (their values need not be small), independent of the particular p. Count actual owners for which both rays' asymmetric split-prime support lies in S outside their fixed bad primes. Set B_bad to contain the distinct rational prime divisors of
    2 d r s_1 s_2 J_1 J_2 Δ
(take absolute value); write b_bad=|B_bad|. Enlarging the set only weakens constraints. There are at most
    2^(10 z + 64 b_bad + 56)
possible primes p per fixed norm representation type (r,q), uniformly in all ray coefficients and S. In particular, summing over the at most three fixed types only adds a constant. The exact constants are deliberately loose.

By §1 every prime divisor of either L_i outside B_bad belongs to S. Also gcd(C,D)=1 and determinant Δ imply no ℓ outside B_bad can divide both L_1,L_2, because the two linear forms would force ℓ|C,D.

Work in real compositum K=Q(√J_1,√J_2), degree ≤4, unramified outside primes dividing 2J_1J_2. The roots of the two quadratic forms in a/b are
    α_{i,±}=(t_i±√J_i)/(r s_i).
Their homogeneous factorization is
    L_i=r s_i (a−α_{i,+}b)(a−α_{i,−}b).
Equivalently integral forms F_{i,±}=r s_i a−(t_i±√J_i)b have product r s_i L_i; this verifies the possible denominators explicitly. The four roots are pairwise distinct: within a ray J_i≠0, and a common root α of different rays would give both rα²−q=0 and α=0 by nonparallel coefficient matrix, impossible. Outside K-primes above B_bad each α is integral, and all root differences are units. Indeed same-ray differences 2√J_i/(r s_i) are units there, and a cross-ray coincidence modulo the prime ideal again forces rα²−q=α=0 via the unit determinant Δ, impossible since q divides d. Thus all coefficient differences used below are integral units at those places. Every β_{i,±}=a−α_{i,±}b is nonzero because J_i nonsquare and a,b rational, b≠0. The product formula shows each β is an S'-unit for S' consisting of all finite places above S∪B_bad along with the infinite places. Indeed outside those places both integral factors have unit product.

At any place ℘ outside B_bad, at most one of the four β factors can have positive valuation: if two vanished, their root difference being a unit gives b≡0, then a≡0, contradicting gcd(a,b)=1. More precisely for an ℓ∈S outside B_bad dividing L_i, ℓ is split in K_i=Q(√J_i), and the two conjugate factors vanish at opposite primes over ℓ with valuation exactly e=v_ℓ(L_i). There is no other ray factor divisible since ℓ cannot divide the other L. Hence the orientation is a choice of one of two primes of K_i above ℓ for β_{i,+}. In K the valuations extend with ramification index 1 (outside B_bad). For a given allocation of ℓ to a ray i and orientation in K_i, all valuations of the four β factors at the primes of K over ℓ are therefore fixed patterns times the single nonnegative integer e. If ℓ unused, its zero pattern is compatible with any allocation. There are at most four allocation choices per rational prime ℓ∈S\B_bad. Impossible split choices can simply be discarded; for an unused prime with no possible split orientation, use the zero pattern alone.

Select three distinct roots α_1,α_2,α_3 among the four and corresponding β_j=a−α_jb. The exact relation
    (α_2−α_3)β_1+(α_3−α_1)β_2+(α_1−α_2)β_3=0
gives a nonzero S'-unit pair
    U=−(α_2−α_3)β_1/((α_1−α_2)β_3),
    V=−(α_3−α_1)β_2/((α_1−α_2)β_3),
with U+V=1. The coefficients are units outside B_bad by the root-difference argument. Fix an allocation for every movable rational prime ℓ∈S\B_bad. The valuation vector of the pair (U,V), at all places over that ℓ, lies in a fixed at-most-one-dimensional integral subgroup (the pattern times e), since it is obtained by subtracting β valuation patterns and fixed coefficients have zero valuations there.
Form G as the inverse image in the product S'-unit group of those prescribed integer lines under the finite-place valuation homomorphism above S\B_bad. G is a subgroup (finitely generated since the S'-unit group is), containing all pairs in this allocation. Its valuation image has rank at most z. The kernel consists of pairs of S-units supported only at B_bad and infinity; its rank is at most
    2(3+4 b_bad)=6+8 b_bad
by the S-unit rank formula, since degree K≤4. Thus rank G≤z+6+8b_bad.

Apply F. Beukers and H.P. Schlickewei, *The equation x+y=1 in finitely generated groups*, Acta Arith. 78 (1996), 189–199, Theorem 1.1 (primary PDF https://webspace.science.uu.nl/~beuke106/s-units.pdf). It bounds the number of solutions in the Q-closure of a finitely generated subgroup of (C*)² of rank h by 2^(8h+8), hence also in that subgroup itself. Embed K in C. Each allocation has at most 2^(8z+64b_bad+56) pairs U+V=1. Summing over at most 4^z allocations gives the advertised 2^(10z+64b_bad+56).

Finally each solution pair determines a unique rational projective a:b through w=β_1/β_3, recovered from U via its fixed coefficient. Since w=(a/b−α_1)/(a/b−α_3), w≠1 and a/b=(w α_3−α_1)/(w−1). A primitive integer (a,b) with that ratio is unique up to simultaneous sign, hence p=r a²+q b² uniquely determined. This finishes the quantitative count. No assumption on p-height, on magnitudes of prime values in preset S, or on coefficient angular sizes.

For fixed rays, b_bad is fixed. An ordinary p>X can own at most one n∈(X,2X], so for |S_X|≤κ log X, fixed κ<1/(10 log 2), the count is O_fixed(X^(10κ log 2))=o(X/log X). Therefore on relative-density-one prime rows (and density-one integer rows) all such actual square owners are absent, at **all** heights, with S_X allowed to move arbitrarily but preset for the count. One ray may have its asymmetric support arbitrary beyond S_X; the conclusion is for the intersection of two support restrictions. In particular if S_X consists of primes ≤B with B=κ log X loglog X and fixed κ below the same threshold, prime number theorem gives |S_X|=(κ+o(1))log X, and the same clearance holds. Also if the common alphabet is allowed to be any subset of ≤k primes from a preset universe of M primes, direct union bound gives ≤2^(64b_bad+56) Σ_{j≤k} binom(M,j)2^(10j) possible p per type. This does not count arbitrary k-prime supports with unbounded prime values unless a preset universe is supplied.

## 3. Growing ray menu forces many distinct large asymmetric split primes

Take any κ>0 with 10 κ log 2<1, put
    R=floor(sqrt(log X)), B=κ log X loglog X,
and let the ray set consist of primitive positive pairs 1≤s,t≤R with both t²+3s² and t²+6s² nonsquares. Distinct rays are nonparallel. There are ≫R²≈log X such rays: a union bound for gcd(s,t)>1 removes at most R² Σ_{k≥2}1/k² < R², and the square-J cases for either d contribute at most O_ε(R^(1+ε)) since t²+d s²=v² implies (v−t)(v+t)=d s², counted by τ(d s²) per s. Thus choose both parity-valid rays once for all.

For any actual high ordinary p>X, p>J_i for these rays eventually. The number of distinct bad rational primes per pair is b_bad=O(log(2R))=O(loglog X), since |2 d r s_1 s_2 J_1 J_2 Δ|≪R^8. All these bad primes are actually ≤B for large X, as each factor s_i,J_i,Δ has magnitude O(R²)=O(log X). Use S_X={primes≤B}, size (κ+o(1)) log X. If a given actual p has two rays with no asymmetric split prime exceeding B, §2 counts it in that pair's preset-alphabet screen. The total exceptional owner primes over all pairs and types is at most
    O(R^4) · 2^(10 |S_X| + O(loglog X)) = X^(10κ log 2 + o(1)) = o(X/log X).
This bound has no prime-height cap. By ordinary unique-owner period the same bound applies to excluded rows.

On every retained row (relative density one on prime exponents, and density one on all integer exponents), for **each** actual ordinary p>X, all but at most one ray in the moving menu has at least one asymmetric split prime ℓ>B. Such ℓ divides L_i since it exceeds d; and no such prime can occur for two distinct rays, because then it would divide their nonzero determinant Δ whereas |Δ|≤2R²<B eventually. Hence every actual ordinary high square owner on these retained rows supplies **≫log X distinct rational primes exceeding B**, each an asymmetric split prime for a different actual norm ray. This is a simultaneous, growing, disjoint-prime inventory, with no assumption of bounded angular closeness, no initial p-height bound, and no assumption about varying-p Fermat-quotient distribution.

The conclusion does not imply that a square owner is impossible: the many primes divide different artificial-but-exact ray values L_i, of size O(Rp), not necessarily the original N or its cofactor simultaneously. Their distinctness derives from determinant coprimality and their large size from the quantitative S-unit count. Generic L_i can have large split prime divisors, so no squarefree infinitude conclusion follows.


## 4. A single owner-ray / actual cofactor-ray **source** S-unit screen

This separate result uses the fixed source power of two and the actual cofactor, not just the rational norm profile of p. Fix one ray (s,t) with s≠0, J=t²+d s² nonsquare, and p>J. Retain C,D,L,M,ξ as above. In the actual norm construction, put y=2^(n/2) on even n, or 2^((n+1)/2) on odd n, and write the actual cofactor Γ=(y+√(-d))/(C+D√(-d))=u+v√(-d) with integer coordinates. The preceding exact construction gives
    u=(yC+dD)/p², v=(C−yD)/p², C v+D u=1.
Define U=s u+t v. Thus
    p² U=y L+M.                                            (5)
We count actual owners for which the asymmetric split support of the single norm ray lies in a preset rational alphabet S outside the fixed exceptional primes, and **the actual integer cofactor projection U is also S-supported**, allowing fixed exceptional primes. The following unconditional all-height bound holds for fixed ray:
    #candidate p ≤ exp(A·(|S|+1)),                          (6)
where A is a constant depending on the fixed ray/type but not on the values of primes in S, X, or p-height. This includes U=0 with a fixed finite exception count. Consequently if |S_X|=o(log X), relative-density-one prime exponent rows (and density-one integer rows) exclude every such actual ordinary p>X at any height. For fixed S the set of possible p is finite, even without taking owner-row counts. The distinction from §2 is that only one owner ray is assumed support-restricted, but its paired actual cofactor projection U must also be support-restricted. There is no assumption on angular smallness of either L or U.

First handle U=0. Since C v+D u=1, gcd(u,v)=1. The rational line su+tv=0 fixes (u,v) up to sign as a primitive integral pair, so its cofactor norm A_0=u²+d v²>0 belongs to a fixed finite set (in fact one value for this fixed ray and d). Exact actual source factorization gives y²+d=A_0 p². If A_0 is a square, (√A_0 p−y)(√A_0 p+y)=d, finitely many p. Otherwise K'=Q(√A_0) is fixed real quadratic. Let α=y+p√A_0; norm−d, so α and bar α are algebraic integers supported only above the fixed primes dividing d. Since y is a positive power of two, the equation
    α/(2y)+bar α/(2y)=1
is in a fixed S-unit group. Beukers–Schlickewei Theorem 1.1 gives finitely many pairs of ratios. For each such pair their product is −d/(4y²), which fixes positive y, hence p. This proves a finite bound independently, not merely density-one, for U=0.

Assume now U≠0. L≠0, p∤L as above. Enlarge S by the fixed primes dividing 2dJ, the ray coefficients, and the fixed exceptional set in the hypotheses. By §1, L is a rational S-unit; so is U by hypothesis. The actual ξ=M+p√J is an integral algebraic S-unit in K=Q(√J), since its rational norm is exactly −dL² (all finite ideal factors above this enlarged S). Define
    z0=ξ/L,   T=L U.
Then z0 is an algebraic S-unit in K with rational norm exactly −d (not assumed unit outside the enlarged S at primes dividing d), so bar z0=−d/z0. T is a rational nonzero S-unit. The integer y is a rational S-unit since 2 is included. Also
    p = (ξ−bar ξ)/(2√J)= L(z0+d/z0)/(2√J),
    M = (ξ+bar ξ)/2= L(z0−d/z0)/2.
In particular the sign in bar z0 is negative. Substitute these exact expressions into (5), multiply by 4J, and divide by L to obtain
    T(z0+d/z0)^2 = 4J y+2J(z0−d/z0).
Expanding gives the six-term exact S-unit relation
    T z0² + 2d T + d² T z0^(−2) − 4J y − 2J z0 + 2Jd z0^(−1) = 0.    (7)
All terms are nonzero. The coefficients are fixed nonzero rational constants for this ray/type, and the exponent of z0 in the selected term −2J z0 is 1, distinct from the exponent of z0 in every other term.

Choose an inclusion-minimal vanishing subsum of (7) containing −2J z0. It has at least two terms and no proper nonempty vanishing subsum: if such a subsum omitted the selected term, remove it to get a smaller vanishing subsum containing that term; if it contained the selected term, minimality is directly contradicted. Divide by the negative of the selected term (i.e., by 2J z0), so the remaining m terms, 1≤m≤5, give an S-unit equation with sum 1 (signs already in coefficients). It is nondegenerate because no proper nonempty subsum of those remaining terms vanishes. Every normalized term has the form c_i T^{a_i} y^{b_i} z0^{e_i}, where c_i is fixed nonzero rational, a_i,b_i,e_i are fixed integers, and e_i≠0 (the other z0 exponents are 2,0,−2,0,−1, subtract 1). The rank of the S-unit group in the fixed quadratic K is at most 1+2|S| after the fixed enlargement, so the product group in m coordinates has rank O(|S|+1), uniformly in the values of the prescribed primes.

Use the primary theorem of J.-H. Evertse, H.P. Schlickewei and W.M. Schmidt, *Linear equations in variables which lie in a multiplicative group*, Ann. of Math. 155 (2002), 807–836, Theorem 1.1, https://arxiv.org/abs/math/0409604 (primary paper also https://annals.math.princeton.edu/2002/155-3/p04). It bounds nondegenerate solutions to a linear equation of sum 1 in a finite-rank multiplicative group of dimension m by exp((6m)^(3m)(rank+1)). For m=1 there is just one solution. The resulting bound is exp(O(|S|+1)) for each of finitely many possible minimal subsums. We can absorb the fixed c_i into the group or retain them as coefficients; numerator/denominator primes fixed by the ray.

Fix one of the remaining normalized coordinates for a given subsum, and strip its known coefficient c_i. Every solution then gives a value κ from a list of size exp(O(|S|+1)) satisfying
    T^a y^b z0^e=κ, e≠0.
Taking the rational field norm yields
    (T^a y^b)^2 (−d)^e=N_K κ.
Thus T^a y^b, a nonzero rational number, has at most two possible values, and each determines z0^e. The latter has at most |e| possible z0 in K (|e|≤3 here), also when e<0 by inversion. For each resulting z0, p/L=(z0+d/z0)/(2√J) is a single fixed nonzero rational when an actual solution exists. Because gcd(p,L)=1 and p positive prime, its reduced numerator has absolute value exactly p, fixing at most one candidate p without any need to bound |L| or distinguish n. This proves (6) including the finite U=0 part. The ordinary period p·ord_p(2)>X gives the stated all-height row-count consequence.

This cross-source bound treats T and z0 as algebraic S-units over a **fixed** ray field; no claim is made of uniform group-counting across arbitrary varying fields, or of a small support alphabet automatically available for arbitrary actual owners. Unlike a two-L norm-only screen, it crucially uses equation (5), hence the actual dyadic y and the actual cofactor. It shows that in the high singleton branch a support-restricted owner ray forces its corresponding cofactor projection to have a prime outside the same preset alphabet on all but density-zero rows (at all prime heights). No generic square-owner exclusion is implied.

## 5. Variable and adaptive ray source screen; normalized support version

The preceding source relation can be made field-uniform and does not require fixed rays. Here allow any choice of integral ray (s,t) for each actual owner, with J=t²+d s² nonsquare (automatically positive), L=sC−tD, M=dsD+tC, U=su+tv, and the same actual y, Γ as in §4. Let S be any preset finite rational prime alphabet (enlarge by 2,3, an absolute constant). The following is unconditional:

**(a) Joint support for an adaptive ray.** If J,L and nonzero U are all S-supported, there are exp(O(|S|+1)) possible actual ordinary owner primes p>X, and at most that many rows in (X,2X], with constants absolute for the fixed d∈{3,6}. We may include U=0 with the same bound. The ray may depend arbitrarily on p,n, and there is no bound on its size, on p-height or on prime magnitudes in S. As in §4, |S_X|=o(log X) yields relative-density-one prime clearance at all heights for this specified joint-support branch.

**(b) Weaker normalized support and direct ROW count.** Write J=D_0 f², D_0 squarefree. Assume D_0 is S-supported, M≠0, U≠0, the asymmetric split-prime support of ξ=M+p√J outside the fixed primes of d is contained in S, and the nonzero rational number T'=L U/J is an S-unit. Then there are exp(O(|S|+1)) possible actual ROWS n, even without the ordinary-period hypothesis or a prime-height bound. No individual smoothness of f,J,L,U is needed if these normalized conditions hold. The alphabet is preset, not chosen freely per row.

Proof for U≠0. The exact identity M²−Jp²=−dL² implies L≠0 because J nonsquare. Put K=Q(√D_0), ξ=M+p√J, z0=ξ/L with norm −d as before. Under joint support (a), ξ and z0 are S-units directly from their norms and the support of L; T'=L U/J is also an S-unit. Under the weaker hypothesis (b), z0 is likewise an S-unit: at a prime ℓ outside S and d, if ℓ splits in K the no-asymmetry condition forces the two valuations of ξ equal, each v_ℓ(L) by its norm; if ℓ is inert, the one ideal of residue degree two has valuation v_ℓ(L); if ℓ is ramified, the one ideal of residue degree one has valuation 2v_ℓ(L). Each equals the valuation of the rational integer L at that prime ideal. Thus dividing by L cancels every finite valuation outside the prescribed set. This argument works even when ℓ divides J or L to high depth; no coprimality assumption is used for it. All fields K are real quadratic and there are at most 2^|S| choices because D_0 is squarefree supported on S.

Divide the exact source equation (7) by J to obtain
    T' (z0+d/z0)^2 = 4y+2(z0−d/z0),
or
    T' z0² + 2d T' + d² T' z0^(−2) − 4y − 2z0 + 2d z0^(−1)=0.   (8)
All coefficients now depend only on d∈{3,6}, not ray parameters. For each K, the same minimal-vanishing-subsum proof containing the unique z0-exponent-1 term gives exp(O(|S|+1)) possible z0: the group rank of S-units in a real quadratic field is at most 1+2|S|, independent of discriminant, and the product of ≤5 copies has rank O(|S|+1). ESS Theorem 1.1 is field-uniform. Each resulting fixed ratio T'^a y^b z0^e with e≠0 pins z0 up to ≤2|e| choices by taking the rational norm, exactly as §4. Multiplying by the ≤2^|S| fields preserves exp(O(|S|+1)). In particular no coefficient-height bound or fixed-field assumption across different candidate rays is used.

For (a), discard p∈S first: at most |S| such ordinary owners hit rows in (X,2X]. For p∉S, every resulting z0 determines
    p f/L=(z0+d/z0)/(2√D_0) ∈Q.
The numerator of this nonzero rational in lowest terms has p as its sole rational prime divisor outside S, since f and L are S-supported and the factor p is a prime outside S. Thus this value determines at most one possible p, independently of the ray, L or f. This proves the count (6)-form for U≠0 in (a), even if M=0. In fact M=0 would give J p²=dL², impossible for p outside S under joint support, but this is not needed.

For (b), once z0 is fixed, use the actual source equation again as the fixed two-term equation
    [(z0+d/z0)^2/(2(z0−d/z0))] T' − [2/(z0−d/z0)] y = 1.
Both coefficients are nonzero: z0 real nonzero with z0+d/z0≠0, and M=L(z0−d/z0)/2≠0 by hypothesis. T',y are rational S-units. The Beukers–Schlickewei bound with these fixed coefficients gives exp(O(|S|+1)) possible pairs, uniformly in z0 (scale the S-unit product group by the two constants, adding at most the single rank-one generator given by the pair of constants; the field remains K). In particular finitely many possible y, of the prescribed count. Each y determines n uniquely for a prescribed d/parity construction, and there are just two parity choices. Multiplying the counts of fields, z0 and y proves the stated row bound without having to identify p, so no ordinary assumption is needed for (b). The condition M≠0 must not be dropped in this normalized version: when z0²=d the constant term of this two-variable source equation vanishes and the count argument no longer pins y.

Finally handle U=0 in (a), with J,L S-supported and J nonsquare. Equation (5) gives M=−y L; the norm equation then gives Jp²=(y²+d)L², so J=A_0 L² with A_0=(y²+d)/p²=N(Γ) an integer S-supported. (The integrality is already established by the actual cofactor construction; the identity C v+D u=1 also guarantees that Γ is primitive.) If A_0 is a square, factor (p√A_0−y)(p√A_0+y)=d, finitely many y and a finite absolute set of possible p. Otherwise write A_0=D' g_A², D' squarefree S-supported, g_A a positive S-supported integer. Work in one of at most 2^|S| real quadratic fields Q(√D'). Put α=y+p g_A√D', norm−d, so α and bar α are S-units (supported only above d). Equation α/(2y)+bar α/(2y)=1 again has exp(O(|S|+1)) possible ratios by BS, uniformly in field discriminant. Their product −d/(4y²) fixes positive y, hence α; its coefficient of √D' is p g_A, with g_A supported on S. For p outside S the sole prime divisor outside S of this coefficient identifies p. Discarding p∈S as before only costs |S| ordinary owners. This proves the uniform adaptive U=0 claim and completes (a). These arguments are count bounds with no unproved distribution assumption. Neither (a) nor (b) asserts that generic actual owners have such a jointly restricted adaptive ray.

The restriction M≠0 in (b) is substantive: take the adaptive ray (s,t)=(C,−dD). Then M=0, L=p², U=y, J=dp², D_0=d, z0=√d, T'=y/d. Thus the normalized support conditions apart from M≠0 hold for every actual owner with S containing just 2 and 3; this degenerate ray provides no restriction.
