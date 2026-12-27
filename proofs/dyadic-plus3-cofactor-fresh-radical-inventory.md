# Actual +3 source projection: fixed-alphabet mass and fresh radical inventory 

Direct source arithmetic for actual square owners, with no angular alignment, no invariant-ideal split support, no field-support hypothesis. The first theorem uses the unconditional moving-target Subspace Theorem input. The stronger radical and joint distinct-prime conclusions use rational abc explicitly (the explicit fixed-ε rational abc hypothesis stated below). They are restrictions on actual cofactor source projections, not absence of arbitrary p² owners or fixed-shift squarefree infinitude. AI-assisted partial result, internally checked, not externally refereed.

## 1. Actual source coordinates and the unrestricted small-ray regime

Retain the previously audited actual imaginary norm construction. For n≥3 and p≥5 prime with p²|N=2^n+3, set
- even n: y=2^(n/2), d=3;
- odd n: y=2^((n+1)/2), d=6.
Let ρ=C+D√(-d) be the actual generator of the square of the prime ideal dividing y+√(-d), of norm p², and Γ=(y+√(-d))/ρ=u+v√(-d) its actual integral cofactor. Then
    C²+dD²=p², A=u²+d v²=(y²+d)/p²,
    C u−dD v=y, C v+D u=1.
In even parity A=N/p², in odd A=2N/p². Here C,D,u,v are integers, |C|≤p, |D|≤p/√d, gcd(C,D)=gcd(u,v)=1, C,D both nonzero (d nonsquare and the representation prime p≥5).

For any integral ray (s,t)≠(0,0), possibly moving with actual p,n, put R=max(1,|s|,|t|) and
    J=t²+d s²,  L=sC−tD,  M=dsD+tC,
    U=s u+t v, V=ds v−t u.
The exact source and norm identities, valid even for J square and s or t zero, are
    p² U=y L+M,                    (1)
    M²+d L²=J p²,
    V²+d U²=J A.                  (2)
All follow by expansion; the first uses C u−dD v=y and C v+D u=1.

Consider an arbitrary infinite sequence of actual such p,n,rays with n→∞ satisfying
    log p+log(2R)=o(n),             (3)
    L M≠0.
There is no restriction on the sign or size of U, or on field/prime support. We have log|L|,log|M|,log J=o(n), because |L|,|M|≪Rp and J≪R². Since y is dyadic with log y=(log2/2)n+O(1), for large n the integer yL has absolute value exponentially larger than |M| (|L|≥1). Thus U≠0 and
    log|U|=log y+log|L|−2log p+o(1)=log y+o(n).           (4)
The exact L=0 and M=0 degeneracies are excluded intentionally; for instance choosing ray (C,−dD) gives M=0 and U=y (entirely a power of two), even for an actual owner. For ordinary primes no extra hypothesis is needed.

Condition (3) holds in particular for polynomial owner heights and any adaptive subexponential ray. Under rational abc, log p=o(n) uniformly for every actual p² owner: rad(6N)≤6N/p and abc on 2^n+3=N gives logp ≤ (ε/(1+ε))logN+O_ε(1) for each fixed ε>0. Thus under that explicit rational abc hypothesis, only the subexponential ray size must be imposed. The unconditional assertions below retain (3) explicitly.

## 2. Unconditional almost-full projection mass outside any fixed alphabet

Fix a finite set S of rational primes (enlarge to include 2). For an integer W≠0 write
    log |W_S|=Σ_{ℓ∈S} v_ℓ(W) log ℓ,
    |W_{S^c}|=|W|/|W_S|.
Then for every sequence in §1,
    log|U_S|=o(n),     log|U_{S^c}|=(log2/2+o(1)) n.       (5)
In particular neither a preset S-unit support nor a support almost confined to S up to a factor of subexponential height can hold for these projections. The mass in (5) includes multiplicity, not necessarily distinct primes. The conclusion has no assumption on the squarefree kernel of the ray field or on split-ideal asymmetry.

Proof: use the primary Grieve–Wang, *Greatest common divisors with moving targets and consequences for linear recurrence sequences*, Trans. AMS, arXiv:1902.09109, Lemma 3.4 (preprint pp. 14–15). This is the same input used in the earlier moving-S-unit factor theorem. The lemma states that for S-unit projective points and nonzero moving linear forms with coefficient projective height o(point height), either along an infinite subset the sum at S of local Weil functions is <ε times point height, or two distinct coordinates have ratio of height o(point height). The Weil function convention is given in §2.1 pp.7–8 of the same primary preprint.

Apply it over Q to point [y:1], rational S augmented by infinity, hyperplane H_n: L X_0+M X_1=0. Coefficient projective height h([L:M])≤log max(|L|,|M|)=o(n), while h([y:1])=log y∼(log2/2)n, and y,1 are S-units. The ratio of the two coordinates has height exactly log y, so the exceptional ratio alternative is impossible. The point is not on the hyperplane for large n by (4). For each ε>0, applying the lemma to any hypothetical infinite violating subsequence proves
    Σ_{w∈S∪{∞}} λ_{H_n,w}([y:1])=o(log y)
in the upper-bound sense; no count uniform in moving S is asserted. At archimedean w, λ≥−log2 by triangle inequality. For each finite ℓ∈S, point max norm is 1 because y integer, and the stated Weil function is exactly
    λ_{H_n,ℓ}= [v_ℓ(yL+M)−min(v_ℓ(L),v_ℓ(M))] log ℓ.
It is nonnegative. Therefore
    Σ_{ℓ∈S} v_ℓ(yL+M) logℓ
       ≤ o(log y)+log2+log gcd(|L|,|M|)
       = o(log y).
Here gcd has logarithmic height o(n) and logy~const·n. Since U=(yL+M)/p² is a nonzero integer, its valuations at ℓ are at most those of yL+M. This proves the first part of (5); the second follows from (4). QED.

This also implies a quantitative tradeoff in the nonuniform sense: for each fixed S and each fixed η>0 there exist δ_{S,η}>0 and N_{S,η} such that for all n>N_{S,η} and actual nondegenerate rays either logp+log(2R)≥δ_{S,η} n or log|U_{S^c}|≥(log2/2−η)n. Otherwise a sequence with size ratio→0 and fixed deficit η would violate (5). No effective δ_{S,η} is extracted. The exact normalized-unit profile from the previous pass, T'=LU/J with T' supported on S, is impossible under (3) because the small L and J could contribute only o(n) prime mass outside S, contrary to (5). This removes all ray-field-support assumptions in that size regime.

## 3. Rational abc implies almost-full distinct fresh-prime mass

Use specifically the following fixed-ε rational ABC statement (as in the repository's ABC lane): for every ε>0 and relatively prime positive integers a+b=c, c≤K_ε rad(abc)^(1+ε), with K_ε independent of the triple. This section and §§4–5 are stated with that input explicitly; §2 does not use it.

For the actual source projection U in §1, one obtains the much stronger conclusion
    log rad|U|=(log2/2+o(1))n,
    log|U|−log rad|U|=o(n).                             (6)
Moreover the distinct-prime mass almost entirely avoids the original dyadic row:
    Σ_{ℓ|U, ℓ∤N} log ℓ = (log2/2+o(1))n.               (7)
For any moving preset rational-prime set S_n with Σ_{ℓ∈S_n}logℓ=o(n), the same lower/asymptotic mass persists if primes in S_n are also removed. No distribution or support assumption on actual U or A is made.

Proof of (6). In (1), signs of L,M,U may differ. Since L,M are nonzero and y|L|≫|M|, all three signed terms are nonzero; rewrite as a positive sum by moving the negative terms to the other side (if all signs match as written, usual positive sum). Divide through by G=gcd(|y L|,|M|), which also divides p²U, giving pairwise coprime positive integers a+b=c. The largest is at least |yL+M|/G, and its logarithm is at least log y−o(n), because log G≤log|M|=o(n). The radical of the primitive triple divides rad(y L M p U), hence is at most
    2 |L M| p rad|U|.
Apply abc at fixed ε to get
    (1−o(1))log y ≤ (1+ε)(log rad|U|+o(n))+log K_ε.
Let n→∞ then ε→0 to obtain log rad|U|≥log y−o(n); the opposite bound is log|U|=log y+o(n) by (4). This proves (6), and is uniform over rays satisfying a common bound log p+log(2R)≤η(n)n with η(n)→0, because all coefficient/gcd losses are uniform and K_ε independent of the triple.

For (7), use the last identity (2). If a rational prime ℓ divides U and A, then ℓ divides V², hence V. The linear map (u,v)↦(U,V) has matrix [[s,t],[-t,ds]] of determinant J. If ℓ∤J, it follows that ℓ|u,v, contradicting their gcd1. Therefore every prime common to U and A divides J; this even holds for primes of d because V²≡0 still follows from (2). Since N=p²A for even rows and 2N=p²A for odd rows, all primes common to U and N lie among divisors of J or p. Their summed distinct log contribution is bounded by log J+log p=o(n). Subtract from (6) to prove (7). No squarefreeness assumption on A (or exact p-adic depth of N) is required. Removing S_n of summed log o(n) plainly leaves the same asymptotic. QED.

Thus using the ABC input, for every actual high singleton p and every nondegenerate adaptive small ray, the actual cofactor projection has almost its entire exponential height in distinct fresh primes outside the original row. This remains a restriction on projections, not on the possibility that p² divides N in the first place.

## 4. Joint distinct fresh-prime inventory over many consecutive rays

Let m=m(n) be any positive integer function tending to infinity with log m=o(n). Use the actual p,n pair and rays (s,t)=(1,t), 1≤t≤m. With (3) for p and R=m, the above conclusions hold uniformly. There are at most two exceptional t to omit: L=C−tD can vanish at most once since D≠0; M=dD+tC can vanish at most once since C≠0. All remaining U_t=u+t v are nonzero for large n by uniform (4). The ABC input implies
    Σ_{t retained} Σ_{ℓ|U_t, ℓ∤N} log ℓ = (1+o(1))m log y.
To remove pairwise multiplicity, gcd(u,v)=1 means for any ℓ with ℓ|v there is no t with ℓ|u+t v; otherwise exactly one residue class t modℓ can be divisible. For ℓ>m, it hits at most one t in the interval. The total distinct-prime weight summed with occurrence multiplicity for ℓ≤m is bounded by
    Σ_{ℓ≤m,ℓ prime} (m/ℓ+1)logℓ = O(m log(2m)) = o(m log y)
(elementary Chebyshev estimates or prime summation suffice). Hence
    log ∏_{ℓ>m, ℓ∤N, ℓ|U_t for some retained 1≤t≤m} ℓ
        = (1+o(1)) m log y.
The upper bound follows from (4) summed over retained t, because log product of distinct primes is bounded by summed log|U_t|. Every prime in the product occurs in at most one t. We can additionally remove any moving prime set S_n with sum logℓ=o(m log y) directly from this DISTINCT inventory, or one with sum logℓ=o(n) uniformly per projection as in §3. No effective count of the number of such primes or upper bound on their sizes beyond the elementary projection height is asserted.

This conclusion allows m to grow arbitrarily subexponentially as n grows under the stipulated size regime. In particular if abc is used also to obtain uniform logp=o(n), it constrains every actual square owner (ordinary or not) through many distinct fresh prime factors of its actual cofactors' linear projections. These primes lie in the projected source values, not necessarily in any other fixed dyadic translate, and do not force the original N to lack its p² factor. The fixed-shift singleton problem remains open.

## 5. Exponential ray menus under the same explicit ABC input

The preceding subexponential menu can be extended to an exponentially large menu by averaging the actual source gcd. Assume the fixed-ε rational abc statement of §3 throughout this section; as noted there it gives log p=o(log y) uniformly among actual square owners. Fix any constant 0<δ<1/2 and let R=floor(y^δ), with y the dyadic source of §1. In the actual square owner of N, use the consecutive rays (s,t)=(1,t), 1≤t≤R:
    L_t=C−tD, M_t=dD+tC, U_t=u+t v.
Omit at most two t for which L_t or M_t is zero. Since |M_t|,|L_t|≪pR=y^(δ+o(1)) and |L_t|≥1 for retained t, yL_t dominates M_t uniformly, so U_t≠0 and
    log|y L_t+M_t|=log y+log|L_t|+o(1),    log|U_t|≤(1+δ+o(1))log y.

The exact companion determinant identity C L_t+D M_t=p² implies gcd(|L_t|,|M_t|) divides p². As y is a power of two,
    G_t=gcd(|y L_t|,|M_t|) ≤ p²·2^v_2(M_t).
Here C is odd: if C were even, the identity C²+dD²=p² would fail modulo 4 for either d=3 or d=6 and odd p. Thus for each k≥1 the congruence M_t=0 mod2^k restricts t to exactly one residue class. For nonzero M_t, v_2(M_t)≤O(log(pR)) uniformly. Summing valuation counts over k gives
    Σ_{t retained} v_2(M_t) ≤ Σ_{1≤k≤O(log(pR))}(R/2^k+1)
                             =O(R+log(pR)).
Consequently
    Σ_{t retained} log G_t ≤2R logp+O(R+log(pR))=o(R log y).
This average is the essential gain over using G_t≤|M_t| on each row separately.

Apply abc at fixed ε>0 to the signed source identity yL_t+M_t=p² U_t, reorder signs and divide by G_t as in §3. The primitive largest term is at least |yL_t+M_t|/G_t (tends to infinity uniformly because logG_t≤log|M_t|≤(δ+o)log y), and its radical is at most 2p |L_t M_t| rad|U_t|. Thus
    log rad|U_t|
      ≥ [log y+log|L_t|−log G_t+o(1)]/(1+ε)
           − log|L_t|−log|M_t|−log p−O_ε(1)
      ≥ log y−log G_t−log|M_t|−log p
           − [ε/(1+ε)](1+δ+o(1))log y−O_ε(1).
The logarithm of |L_t| cancels except for the displayed ε-loss; this is why rays as large as y^δ can be used instead of imposing logR=o(n). Sum all retained t, use log|M_t|≤(δ+o(1))logy, logp=o(logy), and the gcd average, then let ε→0 after y→∞. We obtain
    Σ_{t retained} log rad|U_t| ≥ (1−δ−o(1)) R log y.        (10)

By gcd(u,v)=1, a prime ℓ divides at most R/ℓ+1 of the U_t (or none if ℓ|v), and ℓ>R divides at most one. Remove all primes ℓ≤R from the sum in (10): the removed occurrence weight is at most
    R Σ_{ℓ≤R, prime} logℓ/ℓ + Σ_{ℓ≤R, prime} logℓ
       = R logR+O(R) = (δ+o(1)) R log y
by prime Mertens and the Chebyshev bound. All primes ℓ>R in the remaining sum are distinct across rays. Removing those dividing the original N loses at most log rad(N)≤log N=2log y+O(1)=o(R log y). Thus the **joint distinct fresh radical** satisfies
    log ∏_{ℓ>R, ℓ∤N, ℓ|U_t for some retained 1≤t≤R} ℓ
       ≥ (1−2δ−o(1)) R log y.                            (11)
Every prime counted is ≤max |U_t|≤y^(1+δ+o(1)) and occurs in only one retained t. Consequently the number of distinct such primes is at least
    [(1−2δ)/(1+δ)−o(1)] R.
Since y is dyadic, this is exponentially many distinct fresh primes in actual cofactor projections at each actual square-owning row. Uniformity follows throughout from fixed-ε abc independent of triples, uniform logp=o(logy), and the explicit average gcd count.

This extends §4 to a genuinely exponential number of rays, without a subexponential ray condition. The coefficient (1−2δ)/(1+δ) is positive for 0<δ<1/2. The conclusion still places no contradiction on the existence of the original p² owner: these fresh primes of projected cofactors may be very large and are not asserted to divide other fixed dyadic translates. All statements in this section use abc explicitly.
