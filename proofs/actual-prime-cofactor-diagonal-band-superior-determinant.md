# Three-coordinate diagonal determinant for actual prime-square cofactors

A stronger retained-neighbor condition in the high native sector. Only three integer coordinates are necessary; the entire prime-root archimedean height cancels against the actual base valuation, leaving the log of the complementary cofactor itself. This is independent of the earlier rectangular coordinate determinant with threshold sqrt(log p log C).

Fix a homogeneous native owner p²|X+1, X=2^n, n∈(R,2R], ord_p(2)=2n, and write C=(X+1)/p² positive odd. Assume log p≥δ R^(1−ρ) with fixed δ>0, 0≤ρ<1. The same argument covers ordinary exterior owners p>R at the same height cutoff, by their unique physical row per prime (lifted period p ord_p(2)>R). Choose fixed finite menus of nonzero signed offsets d for p and a for C. Select actual retained divisors W_d|p−d and V_a|C−a on pairwise disjoint prime supports, all neighbor values nonzero. Put U=rad(prod W_d prod V_a)≤R^γ, M_P=sum log W_d, M_C=sum log V_a, and z=log C.

**Claim.** If the actual retained mass obeys

    M_P+M_C ≥ z+ηR                                  (1)

for fixed η>0, the number of such rows is O(R^(γ+(3+ρ)/4+o(1))) by the independently audited cofactor rational-graph census. At exponential p heights, γ<1/4 therefore gives density zero on prime ranks. The threshold is only the logarithmic complementary cofactor z, even when the retained prime-neighbor mass is an arbitrarily small fixed fraction of log p; the unrestricted rest of both neighbor menus is untouched.

## 1. Exact local bases

Use the three monomials (1,PC,C) where P=p²; equivalently (1,X+1,C). At the infinite place the logarithmic coordinate sum is x+z+O(1), x=n log 2. At 2 use (1,X,C), a unimodular integer basis change, which gains x in the guaranteed logarithmic divisibility sum.

For a retained q≠2 assigned to prime neighbor p−d use (1,C,PC−d² C). Its determinant relative to (1,PC,C) is ±1. Since PC−d² C=(p−d)(p+d)C, the retained q valuation of p−d is gained (regardless of any other factors of C). For a retained q≠2 assigned to cofactor neighbor C−a use (1,PC,C−a), gaining that retained valuation with unimodular change. Primes q dividing offsets do not cause problems for these integral formulas.

If q=2 is assigned a cofactor neighbor, use (1,X,C−a); this gains x and the retained valuation simultaneously. If q=2 is assigned a prime neighbor, d is odd, and

    d²(C−1/d²)=X−(p²−d²)C.

Let h=v₂(p−d). Since p−d is nonzero and |p−d|≤2^(n/2+O(1)), h<n for large R. Hence v₂(C−1/d²)≥min(n,v₂(p²−d²))≥h. The basis (1,X,C−1/d²) has 2-adically integral coefficients and determinant 1, gaining x and the retained valuation as required. This handles all overlaps with the base 2. At omitted primes the original vector is integral.

Thus the infinite place sum minus available local valuation sum is bounded by

    z−M_P−M_C+O(1) ≤ −ηR+O(1).                     (2)

This is the diagonal-band cancellation: (1,PC,C) occupies indices (u,v)=(0,0),(1,1),(0,1), where arch contribution 2u log p+v log C minus base min(u,v) log X equals only (v−u) log C.

## 2. Fixed dimension determinant and actual graph

Use n and log C bins of length at most εR, with ε small fixed relative η. Both variables range over O(R), so there are O_ε(1) such boxes. Within each box keep the common minimum n for the 2-adic base valuation and common maximum coordinate logs for the arch bound. Fix U and the assignment of its distinct primes to their retained neighbor types/offsets. All actual retained log valuations have total O(R) since the menus are fixed and neighbor absolute values at most exp(O(R)). Round each downward on mesh εR/(1+ω(U)). The grid count is O_ε,menu(1)^ω(U) by stars-and-bars; weighted total losses are O(εR). Thus (2) has strict uniform margin in each grid/box. For any three actual vectors from one such bin, if their determinant were nonzero then the above local q-unit determinant changes and determinant expansion (factor at most 3! at infinity) imply its product over the selected places <1. Since the original determinant is an integer, every omitted prime absolute value ≤1; the product formula contradicts this. Therefore each bin spans a proper rational subspace.

There are R^(γ+o(1)) possible subspaces, since ω(U)=O(logR/loglogR) and the assignments and grids cost exp(O(ω(U))). Each relation has the form

    u X+v C+w=0

with integers u,v,w not all zero. If u=0, then C is a fixed positive rational integer (or there are no rows), and there are at most four rows per dyad by the elementary same-parity square-root comparison: z0=(2^n/C)^(1/2)+O(C^(−1/2)2^(−n/2)), two same-parity exponents in one of two ratio≤1.5 subblocks give an integral difference o(1), forcing c=1 contradiction. If u≠0, then X=−(v C+w)/u is a literal rational graph of degree at most one in C. Constant graphs account for at most one exponent. Invoke the independent cofactor-parameter rational graph census (fixed-degree case, actual-squareowner-cofactor-rational-graph-census.md) to bound each nonconstant graph by O(R^((3+ρ)/4)) rows in the stated native or ordinary-exterior height range, uniformly arbitrary rational coefficient heights/support. Multiply the counts to prove the claim.

This is a graph-production theorem for actual repeated owners. No assumption that a generic p has enough retained smooth-neighbor mass is proven. The total mass cutoff is nevertheless strictly stronger than the older rectangular one whenever log C is a small fraction of log p.

## 3. Sublinear margin and block-length variant

The argument in section 2 can be localized on a cofactor band z∼Z, with any Z=R^β for fixed 0<β<1, and actual mass ≥(1+η)z (rather than (1)). Trim retained divisors by deleting individual prime factors so their retained total lies between (1+η)z and (1+η)z+log U (the maximum overshoot is O(log R)); the same supports and assignments work. Use a fixed number of z bins of width εZ inside [Z,2Z], n bins of width εZ (O(R/Z) bins), and mesh εZ/(1+ω(U)) for the trimmed local valuations. The exact same determinant bound now has strict margin ≫Z, with only constant^ω(U) grid/assignment cost and R^(γ+o(1)) times O(R/Z) subspaces. Stronger quantitative row counts in this growing short-margin sector reduce to the count per linear cofactor graph in an interval of exponents of length O(Z); the globally proved graph census gives the immediate exponent γ+1−β+(3+ρ)/4, useful at exponential prime heights for β>γ+3/4. In particular retained mass just a fixed factor above log C=R^β suffices in this sublinear range, unlike the previous R^((1+β)/2+ε) mass threshold. Any sharper short-block graph estimate can directly replace the global bound here.

No growing dimension or moving-degree graph theorem is needed for this improvement.

## 4. Linear graph divisor lock: stronger count on distinct native prime ranks

There is a better count for the three-coordinate relation than the global graph theorem when one has pairwise coprime actual primitive-rank cofactor parts. Suppose z∈[Z,2Z], Z→∞, and use the sublinear mesh of §3. In any one bin, if the physical vectors have rank at most one, their first coordinate is always 1, so all are identical and there is only one exponent. In a rank-two bin choose two distinct rows and take their nonzero integer cross product as a relation; this gives U_0 X+V_0 C+W_0=0 with integer coefficients, each of logarithmic size O(R) uniformly (all physical coordinates have logarithmic size O(R)). The capital U_0 is a coefficient, distinct from the retained support radical U.

Substitute X=p² C−1 to obtain the exact lock

    C(U_0 p²+V_0)=U_0−W_0.                          (3)

If U_0−W_0=0 then U_0≠0 for any nonempty bin (otherwise W_0=0 and V_0 C=0 forces the entire relation zero). Thus p is fixed; native rank or ordinary lifted period p>R yields at most one row. If U_0−W_0≠0, EVERY actual C in the bin divides the fixed nonzero integer U_0−W_0 of log absolute size O(R). In particular, if U_0=0, the relation either has no row or C fixed, which gives at most four rows by the elementary fixed-cofactor argument. No height assumption on a chosen abstract relation is necessary; we explicitly pick the cross-product relation from actual rows inside the bin.

For distinct positive odd prime n,n' and homogeneous 2^n+1, gcd(2^n+1,2^n'+1)=3. Moreover v₃(2^n+1)=1 for prime n>3 by LTE. Therefore the actual integers C/3^v₃(C) belonging to different prime ranks in the same bin are pairwise coprime. Each has logarithmic size ≥Z−log 3≫Z. Their product divides |U_0−W_0| by (3), so there are O(R/Z) such prime rows per bin. This count is even stronger than the preceding rational-graph estimate when Z is sufficiently large. Combining with the R^(γ+o(1)) support/grid count and O(R/Z) exponent bins of §3 gives

    #{prime n rows with log C∼R^β and M_P+M_C≥(1+η)log C}
             ≤ R^(γ+2−2β+o(1)).                       (4)

It is density zero among prime ranks whenever β>(1+γ)/2, with no moving-degree or analytic graph census required. For each such β<1 this covers the retained mass just above log C (sublinear in R), allowing arbitrary other factors of the actual neighbors. The fixed-margin theorem remains preferable in other sectors, and the global rational-graph count may be used when smaller.

More generally the same divisor-lock count works for arbitrary distinct native ranks n if each actual C has a selected divisor of logarithmic size ≫Z supported entirely on its own exact native rank (ord_q 2=2n), because these selected divisors are pairwise coprime across ranks. This is a stated additional actual cofactor-mass condition; it is automatic on prime ranks up to the fixed seed factor. It does not follow merely from p being native when n is composite.

## 5. Arbitrary fixed base and signed shift

For any integer b≥2, nonzero signed c, and sufficiently large actual N=b^n+c=p² C>0, put X=b^n=PC−c. The vector (1,PC,C) works unchanged. At every prime q|b, use (1,X,C) without a retained assignment, gaining n v_q(b). With a retained cofactor neighbor C−a, replace the last coordinate by C−a, preserving that gain and the retained valuation. With a retained prime neighbor p−d at a base prime q|b, d must be q-unit whenever the retained q valuation is positive and p≫1 (q≠p). Then use (1,X,C−c/d²), an integral-at-q determinant-one change, and

    d²(C−c/d²)=X−(p²−d²)C.

The added valuation is at least min(v_q(p−d),n v_q(b)). Thus for fixed b,c count prime-neighbor retained base-prime valuations only **capped** at n v_q(b) (or simply omit such retained primes); all other retained neighbor contributions are unchanged. In a short exponent bin one may cap by the common minimum n instead, losing at most O_b(εZ) across the fixed set of base primes; the mesh margin can absorb this. At nonbase primes the original local bases are valid. Summing base-place gains gives x=n log b, the arch sum is x+log C+O(1), and the sole determinant gap is again log C minus the effective total retained mass. All fixed/sublinear margin graph-production arguments therefore extend.

The divisor lock now reads C(U_0 p²+V_0)=c U_0−W_0 exactly. The coefficient remains of logarithmic size O_{b,c}(R) as before. On distinct prime exponents for homogeneous c=±1, the actual N values' gcd is the fixed b±1 (for plus use odd primes); LTE bounds its valuations for all sufficiently large prime exponents by fixed constants. Removing this fixed support with those bounded valuations makes the C_i pairwise coprime, so (4) holds unchanged. For nonhomogeneous c there is no automatic pairwise coprimality; use the independently stated native/private cofactor divisor condition where available, or the unrestricted rational graph census for actual ordinary exterior owners of unique physical row per p. A high owner need not have a unique row in the nonordinary independent-shift branch, which is not asserted here.

This extension uses exact actual divisibility, not approximate cofactor profiles or a conclusion for all owners.

## 6. Sublinear mass tradeoff and arbitrary depth at ±1 root offsets

More generally, on log C∈[R^β,2R^β] for fixed 0<β<1, suppose retained effective mass is at least K R^κ with fixed K>0 and κ>β. (At κ=β use the strict multiplicative margin relative log C as before.) Trim at this mass scale; n bins and valuation mesh can now have width εR^κ, and the entire log C variation is o(R^κ). The number of subspaces is R^(γ+1−κ+o(1)). Per nonconstant linear cofactor graph X=f(C), comparing root and pole distances on 1≤C≤exp(2R^β), except at most O(1) C within distance 1/2 of a root or pole, yields logarithmic spread O(R^β), hence at most O(R^β) distinct exponents. (Here linear f has at most one root and no finite pole; the same elementary bound works for any fixed-degree rational function.) Each exceptional C fixes f(C), hence n. The independent primitive-rank divisor lock bound O(R^(1−β)) is also available when the selected private cofactor masses are ≫R^β. Taking the better gives

    R^(γ+1−κ+min(β,1−β)+o(1))

rows in the homogeneous prime-rank sector. This is density zero whenever κ>γ+min(β,1−β). At κ=β with strict margin, its β>1/2 branch recovers (4).

There is a useful **all-depth** variant of this prime-rank divisor lock, with no bounded-depth requirement. Replace P=p² by P=A^e for arbitrary integer root A≥2 and depth e≥2, and suppose the only permitted retained root-neighbor offsets are d=+1 or d=−1 (cofactor offsets remain arbitrary fixed nonzero). Split into the two parities of e, so d^e is fixed in each class. At any root-neighbor prime q, replace PC−d²C by PC−d^e C; it is divisible by A−d since A^e−d^e is. At a base prime q use C−c/d^e instead, with exactly the prior capped valuation bound (d=±1 is a unit). All local determinant forms are now independent of e inside the parity class, so no union over depths and no depth cap is needed. The arch sum of (1,PC,C) is still x+log C+O(1). The exact relation lock becomes C(U_0 A^e+V_0)=cU_0−W_0.

For homogeneous c=±1 and prime n≫1, the nonnative factors of b^n+c all divide the fixed integer b±1 and occur to uniformly bounded valuations, by order and LTE. Thus a subexponential complementary C (log C∼R^β with β<1) leaves P=A^e of exponential size, containing some actual native prime factor. If cU_0−W_0=0 the integer P is fixed, so such a native prime factor determines the unique rank n (ord_q b=n or 2n according to sign). In the fixed-C branch no C of size exp(Ω(R^β)) can occur on two distinct large prime ranks, since their N values have fixed bounded gcd. In all other branches the pairwise coprime primitive C parts and the divisor lock are exactly as before. Consequently the full sublinear bound above applies to ALL actual integer root depths in this homogeneous prime-rank, subexponential complement, ±1 root-neighbor sector, including composite A and moving prime e. There is no hidden summation by depth. For other fixed root offsets this uniform parity simplification is not asserted; their d^e may genuinely depend on e.

## 7. Remove the prime-rank restriction on the same-margin homogeneous sector

In the sublinear cofactor band log C∈[Z,2Z], Z=R^β with fixed 0<β<1, one can guarantee private high-order cofactor mass of size (1−o(1))Z inside each determinant bin for **all** homogeneous exponents n∼R, not merely prime n. This yields (4) for all native or ordinary-exterior square-owner rows in the homogeneous family b^n±1, and extends the arbitrary-root ±1-offset all-depth form of §6 to every homogeneous n as well.

Let H0=floor(Z exp(−K logR/loglogR)), where fixed K is larger than the absolute constant in the standard uniform divisor bound τ(2n)≤exp(O(logR/loglogR)) for n∼R. Then H0=Z R^−o(1)→∞. Use exponent bins of width H0 rather than εZ, retaining the same cofactor bins and valuation mesh. The number of exponent bins is still R/Z·R^o(1), and the determinant arch loss from variation of n only decreases, so its strict (1+η)log C retained-mass margin is unchanged.

For any actual N=b^n±1 and any odd q|N, r_q=ord_q b divides 2n. Its native factor Φ_{r_q}(b) contributes exactly v_q(b^r_q−1) to the valuation: q does not divide any proper cyclotomic factor of b^r_q−1, by its exact order. Since q is odd, LTE gives
    v_q(N)≤v_q(b^r_q−1)+v_q(2n);
for the plus sign use N|b^(2n)−1. The total mass of all prime powers in N having r_q≤H0 is consequently at most
    Σ_(r|2n, r≤H0) log Φ_r(b) + log(2n) + O_b(log R)
    ≪_b H0 τ(2n)+log R = o(Z).
The extra O_b(log R) covers the prime 2 by elementary LTE when b is odd (if b even it is absent). In the sum use log Φ_r(b)≤log(b^r−1)≤r log b. The extra q-adic exponents sum to at most log(2n), since each odd prime is counted once. These bounds are uniform in n.

Thus every actual C with log C≥Z has a selected divisor C_hi supported on orders >H0 with log C_hi≥(1−o(1))Z. For two distinct rows n,n′ in the same bin, any shared prime q of those orders would imply b^n≡b^n′≡−c modq (c=±1), hence r_q divides |n−n′|≤H0, impossible. The selected C_hi are therefore pairwise coprime across distinct rows **without an assumed primitive cofactor mass or prime exponent**.

Apply the cross-product relation and divisor lock (3) or its signed-base variant. If its right side is nonzero, every C_hi divides the fixed nonzero relation integer of logarithmic height O(R); their disjointness gives O(R/Z) rows per bin. If the cofactor C is fixed, its high-order portion is nontrivial, so it can occur on only one row in that bin. If the lock's right side is zero then P is fixed; for prime roots with native or ordinary physical uniqueness this already gives ≤1 row. Even for the arbitrary integer root A^e in §6, P has logarithm ≍R since log C=O(R^β), whereas the total low-order mass in N is o(Z). Thus P itself must contain some prime of order>H0, and fixed P can occur on only one row in the bin. Rank≤1 also fixes the row.

The support/grid count remains R^(γ+o(1)) per exponent bin, and R/Z·R^o exponent bins multiply the O(R/Z) row bound. Therefore
    #{all homogeneous n∼R in this actual sector} ≤ R^(γ+2−2β+o(1)).
Here the root may be any actual native or ordinary-exterior prime-square owner, or any integer A^e with e≥2 for the ±1 root-neighbor offsets; in the latter case only parity splits are needed as in §6. In fact fixed P uniqueness inside the short bin uses its high-order component rather than primality/rank, so the square-root case in this sublinear complement range also needs no native/ordinary uniqueness assumption. This achieves density zero for β>(1+γ)/2 on integer exponents and consequently on prime exponents as well.

For larger retained-mass scales R^κ with κ>β one can still use these short bins to retain the same count, or use the wider bins of §6 with the trivial per-linear-graph bound O(R^β), giving exponent γ+1−κ+β. The stronger wider-bin divisor-lock estimate using min(β,1−β) still requires prime ranks or a private-cofactor condition in those wider bins. We do not assume it there automatically. The crucial order divisibility r_q|2n is specific to homogeneous shifts: no corresponding arbitrary independent-shift claim is made.
