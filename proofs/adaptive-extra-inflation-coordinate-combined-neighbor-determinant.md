# Unconditional extra-inflation coordinate determinant for literal primitive root and cofactor neighbors

**Scope:** AI-assisted mathematical proof note, checked by a separate review pass. The stated partial result is not a solution of either fixed-shift case of Erdős #1102.

The previous effective Subspace theorem extra-coordinate device has an elementary determinant counterpart on density-one native ranks, where the artificial inflation E, though negligible relative to the large primitive cofactor, normally still has near-linear logarithmic size and private high-order prime mass. This removes the named effective theorem input in the small-radical, fixed-relative-margin sector.

## Statement

Fix b≥2, γ<1, η>0 and a prescribed scale Z=Z(R) with Z=R^(1−o(1)), Z≤O(R). For ranks N∈(R,2R], consider arbitrary actual factorizations Φ_N(b)=P C0 with log C0∈[Z,2Z], P=A^e, A≥2,e≥2. At nonbase primes allow retained actual divisors of A±1 and of C0−a for a fixed finite menu of nonzero integer offsets, all neighbor values nonzero. Within each menu assign a prime to one strongest retained valuation; across both menus sum the two valuations when both assigned. Let M be their combined logarithmic mass, U union support radical.

Then on a density-one set of native ranks N, no such actual factorization has

    U≤R^γ,    M≥(1+η)log C0.                        (1)

The actual factors and retained choices vary arbitrarily. The same theorem holds for a bounded fixed menu of offsets at the level of P itself instead of A±1. No retained-neighbor condition is asserted for generic owners. No abc, subspace theorem or GRH is used in this argument.

## 1. Adaptive inflation with upper AND lower logarithmic bounds on a density-one set

Write Z=R exp(−F(R)), F=o(logR), allowing bounded negative F. Choose

    T=exp(2 max(0,F)+3 loglog R),
    Y=exp(sqrt(log R · log T)).

Both are R^o(1) and T<Y for large R; logY/logT→∞. For each N let d0=∏_{q|N,q≤T}q, h=N/d0, d=φ(d0). The earlier mean-log core bound implies that outside o(R) ranks, uniformly

    log d0 ≤ sqrt(log R · (1+log T))=o(log R).

On all these ranks use exact cyclotomic inflation

    Φ_d0(b^h)=E Φ_N(b), E positive integer.

Its upper logarithmic bound from the earlier adaptive proof is logE≪ R logR/T=o(Z).

The lower bound follows from a simple second-moment argument. Let f(N)=Σ_{T<q≤Y}1_{q|N}. Its mean over R<N≤2R is μ=Σ_{T<q≤Y}1/q+O(Y/R)→∞ by Mertens and logY/logT→∞. Its variance is O(μ+Y²/R) up to an immaterial o(1): each distinct prime pair has joint probability 1/(q q')+O(1/R); sum the O(1/R) errors and marginal product errors using at most Y² pairs. Since Y=R^o(1), Chebyshev shows only o(R) ranks have f(N)=0. For all other ranks pick one q|N, T<q≤Y, absent from the retained core. The uniform cyclotomic log estimate gives

    log E = [h φ(d0)−φ(N)]log b + O_b(1)
           ≥ [φ(N)/(q−1)]log b + O_b(1)
           ≫_b R/(Y loglog(3R)).

Indeed φ(N)=N∏_{p|N}(1−1/p); omitting q increases that product by at least the factor (1−1/q)^−1, even if other primes are omitted too. The last inequality is the classical φ lower bound. Thus for an appropriately small fixed positive c_b we have, on this density-one eligible set,

    W=c_b R/(Y loglog(3R))=R^(1−o(1)),
    W ≤ log E=o(Z),     d0=R^o(1).                 (2)

The eligibility losses are harmless for density-one ranks but this argument is not silently transferred to every inherited rank of a density-one physical exponent: some inherited ranks are prime and have small inflation.

## 2. Exact local forms, determinant grids and relation heights

Put B=b^h, C=E C0, F0=Φ_d0, so F0(B)=PC. Fix d0 (there are R^o(1) possible choices), parity e, and let

    H0=floor(min(Z,W)/(d+1)^2 exp(−K logR/loglogR)).

It grows as R^(1−o(1)); choose K large enough for the uniform divisor bound on integers O(R). Split h into bins of width H0. Count at most O(R/H0+1)=R^o(1) bins. Also split log C0 into a fixed number of bins of width small εZ and trim the retained mass preserving M≥(1+η/2)log C0 while making M=O(Z). This trimming deletes units of actual prime-power factors, with overshoot≤log U=O(logR). Fix U and offset assignments, then round retained logs down to multiples of εZ/(1+ω(U)). As in the earlier determinant grid proof, at most constant^ω(U)=R^o(1) grids per U; combined rounding loss O(εZ). There are at most R^γ possible U. All degrees and menu losses are subpowers.

Use the extra-coordinate integer vector

    v=(1,B,…,B^(d−1),PC,C,E).

At base primes transform PC to B^d by subtracting the lower terms of F0, leaving C,E unchanged. At each nonbase retained prime choose the independent triangular frame with last coordinates PC−d1^e C, C−aE, E, d1=±1 (omit either translation if unassigned; use a direct fixed P-offset in the other version). The actual root/cofactor divisibility supplies the full assigned logarithmic valuations; the extra E coordinate need not supply any gain. The sum of arch coordinate logarithms minus the log of the guaranteed base gains is exactly log C+log E+O_b(1)=log C0+2logE+O_b(1). Uniform d0 is permitted by the cyclotomic log estimate O_b(1). Within a bin, column maxima at infinity and base minima vary in the polynomial terms by O_b(d² H0), negligible relative Z. Extra C and E column maxima cost at most the log C0 bin upper end +2 sup logE, and the latter is o(Z) by (2). Downward rounded retained mass remains greater by a fixed positive multiple of Z after sufficiently small ε. The determinant factorial loss O(d log(d+1))=R^o(1) is negligible.

If d+3 distinct-row vectors were independent, their nonzero integer determinant would thus have arch and finite selected-place product strictly less than one; all omitted prime valuations are nonnegative. The integer product formula contradicts this. Hence in each grid the actual vectors span a proper rational subspace. Choose a relation by actual Cramer minors (the first coordinate 1 ensures positive row rank). Subtract the lower monomials from PC, then scale each polynomial column B^j by b^(−j h0) where h0 is the first exponent in the bin. Entries after scaling are integers (b^(h−h0))^j; C,E each occur at most once per product of a minor, with log heights O(Z), o(Z). Thus scaled relation coefficients have log height O_b(d²H0+Z+d log(d+1))=O(R). Substitute B/b^h0 and clear denominators by b^(d h0), costing O_b(R) since d h0≤O(R). This yields an integral nontrivial relation

    A0(B)+V C+W0 E=0, deg A0≤d,                    (3)

all coefficients log O_b(R), independent of the particular actual support inside the grid.

## 3. Private divisor locks for the inflation or literal cofactor

Every factor of F0(B) divides b^(d0 h)−1=b^N−1. The earlier exact order/LTE argument bounds the full log mass of prime powers in F0(B) whose mod-q order is ≤d0 H0 (plus prime 2 separately) by

    O_b(d0 H0 τ(N)+log R)=o(min(Z,W)).

Here d0/(d+1)^2 is bounded uniformly by the standard φ bound, and K absorbs τ(N). Across distinct h in one bin, any shared prime has order dividing d0(h−h'), so the high-order parts above d0 H0 of E, C0 or any other factor are pairwise coprime across rows.

If F0∤A0 in (3), then E divides A0(B) and F0(B), hence E divides the nonzero integer resultant Res(F0,A0). This has log size O_b(dR)=R^(1+o(1)) by the Sylvester determinant and unit-circle roots. By (2) and the low-order bound, each E has a high-order part of logarithmic mass ≥(1−o(1))W. Their product divides the resultant, so at most R^(1+o(1))/W=R^o(1) rows occur in that grid.

If F0|A0, including A0=0, then A0=u F0 for an integer u. Divide (3) by E:

    C0(uP+V)+W0=0.

If W0≠0, C0 divides W0 and has private high-order part log≥(1−o(1))Z; at most R^o(1) rows occur. If W0=0, relation nontrivial forces u≠0 and P=−V/u fixed. To handle this branch, first split actual factorizations into large P with logP≥η Z/(10J) and small P, where J is max(1, fixed number of root/P neighbor offsets). Large fixed P contains a high-order prime by the full low-order bound; hence can occur only once in an h bin. This deals with every relation branch in the large-P sector.

In the small-P sector, the effective mass from root/P neighbors alone is at most J(logP+O(1))≤η Z/5 for large R. Therefore (1) forces the literal cofactor mass alone to exceed (1+η/2)log C0. Use the same grid argument just with vector (1,C0), assigned local forms C0−a on the second coordinate, and no base transformations. Its arch cost is logC0; the rounded cofactor valuation gains alone strictly exceed the maximum logC0 in the grid. Thus the actual two-coordinate vectors have rank one, so C0 is fixed (first coordinate1). It has a high-order prime because logC0≥Z and low-order mass is o(Z), hence at most one actual h in that bin. This step avoids incorrectly assuming a large P follows from the combined mass.

Every choice of d0, exponent bin, support U and valuation grid now contains R^o(1) qualifying rows. The total eligible count is R^(γ+o(1)), a power saving, and the ineligible ranks in (2) are o(R). This proves the unconditional statement. Actual primitive factors only are tested; ordinary LTE-only depth in a larger rank is not automatically a qualifying factorization.

## 4. Simultaneous inherited-rank exclusion for subpower retained radicals, no density loss from prime inherited ranks

Fix ξ∈(0,1), a prescribed Z(T)=T^(1−o(1))≤O(T) and prescribed u(T)≥0 with u(T)→0. For physical n, consider every N|2n, N≥n^ξ; take T a dyadic scale with T<N≤2T and test the same combined actual profile, now with U≤T^u(T), log C0∈[Z(T),2Z(T)], M≥(1+η)log C0. Then the profile is excluded simultaneously for all these inherited primitive ranks on a density-one set of physical n. This is unconditional, including all prime/inherited ranks with small inflation E. The prescribed subpower bound on U is important; we do not claim the same conclusion for an arbitrary fixed positive γ via this argument.

### One global physical exponent selection

Let R<n≤2R and range over dyadic T∈[R^ξ/2,4R]. Define the earlier small-prime cutoffs

    K_T=exp(2 max(0,log(T/Z(T)))+3 loglog T),
    K_max=max_T K_T, K_min=min_T K_T.

Then log K_max=o(logR) uniformly and K_min→∞. The full small-prime part including multiplicities of one physical exponent is

    S(n)=∏_{q≤K_max} q^v_q(2n).

Its average log is O(1+log K_max)=o(logR): for odd q use Σ_{j≥1}Pr(q^j|n)≤1/(q−1)+O(logR/(R logq)), j bounded by log(2R)/logq; sum against log q and the floor errors K_max logR/R=o(1), then add the bounded extra 2 contribution. Hence Markov outside o(R) gives one deterministic uniform cap

    log S(n) ≤ sqrt(log R·(1+log K_max)) = o(log R).       (4)

Also outside o(R) physical exponents every prime q>K_min dividing 2n does so only once. Indeed a repeat q²|2n (q odd for large R) requires q≤sqrt(4R) and has relative count ≤1/q²+1/R; sum gives O(1/K_min+R^−1/2)=o(1).

Choose a real δ_R→0 sufficiently slowly that every uniform subpower exponent loss appearing below (core cap (4) expressed in base T logarithms, sup_T u(T), loglog-log divisor losses O(1/loglogR), near-linear Z errors and harmless loglog factors) is o(δ_R), and δ_R logR/loglogR→∞. Such choice exists because ξ is fixed and each listed loss tends to zero uniformly. For example choose the square root of their maximum and loglogR/logR, enlarging constants harmlessly. Outside another o(R) physical exponents no distinct prime divisors q1<q2 of 2n, both ≥R^(ξ/3), satisfy

    log q2−log q1 ≤3 δ_R logR.                         (5)

To see this, q1 q2≤4R for such a pair. The fraction of physical exponents divisible by their product is O(1/(q1 q2)), including the floor error since q1q2≤4R. For each q1≥R^(ξ/3) the reciprocal-prime sum of q2 between q1 and min(4R,q1 R^(3δ_R)) is O_ξ(δ_R+o(1)) by Mertens uniformly in q1. The sum of 1/q1 over R^(ξ/3)≤q1≤4R is O_ξ(1). Summing expected pairs proves (5) outside o(R).

For each surviving physical exponent and any tested N, write

    N=m·q1⋯qk,

where m is the full K_T-smooth part of N and the qi>K_T are distinct omitted primes. All m divide S(n); hence m=T^o(δ_R), uniformly by (4) and the choice of δ_R. Use d0=rad m and h=N/d0, as in §1. In particular inflation log E=o(Z(T)) by the same upper estimate. The next two cases avoid requiring large E for every rank.

### Zero or one omitted prime: menu of fixed actual inflation values

If k=0, E=1. If k=1, q=q1∤m occurs to exponent one by the physical selection. The primitive-root polynomial identities give

    Φ_d0(X^(m/d0)) = Φ_m(X),
    Φ_m(X^q) = Φ_m(X) Φ_(m q)(X).

Thus the inflation E is exactly Φ_m(b), independent of the omitted prime q. This includes m=1 (Φ_1(b)=b−1). Across all eligible ranks on the scale T within the current physical dyad, there are at most T^o(δ_R) choices of m by the one deterministic cap; hence at most that many choices of (d0,E). Fix each choice in turn. Use the original vector (1,B,…,B^(d−1),PC,C), C=E C0. For a literal original cofactor-neighbor assignment translate C to C−aE, now by the FIXED integer coefficient aE on the 1 coordinate. Even if E is numerically huge, the determinant local transform remains integer triangular with determinant one and the exact divisibility C−aE=E(C0−a) supplies the retained gain. No coefficient-height bound on that fixed translation is needed by the integer determinant product formula. Only the extra arch cost logE=o(Z(T)) arises.

Run the same rank-deficiency grid with H0=floor(Z(T)/(d+1)^2 exp(−K logT/loglogT)), which is T^(1−o(δ_R)) uniformly. The resulting relation A0(B)+VC=0 has log coefficients O(T) by the earlier scaled-minor argument (not depending on the translation coefficient). If F0∤A0, C divides the resultant and has private high-order mass log≫Z(T). If F0|A0, a nontrivial relation fixes P; the large-P versus small-P split of §3 applies unchanged. Polynomial-root and zero-relation alternatives are harmless exactly as in the earlier proof. Thus at most T^o(δ_R) rows per grid; with the support cap T^u(T) and fixed-E menu the total number of eligible ranks in this case is T^o(δ_R), a power saving.

### At least two omitted primes: private E lock even at sublinear inflation log size

Let k≥2 and let q_min=min qi. If q_min>N^(1/2−δ_R), pick any other omitted prime q2>q_min. They both exceed R^(ξ/3) for all large R, since N≥R^ξ. Also q2≤N/q_min<N^(1/2+δ_R), so log q2−log q_min<2δ_R log N≤3δ_R log R, contradicting (5). Therefore q_min≤N^(1/2−δ_R), and the exact φ inflation inequality gives the deterministic lower bound

    logE ≥ W_T=c_b T^(1/2+δ_R)/loglog(3T).

No second moment of the rank N itself is needed; this follows from the one physical-exponent selection. In the extra-coordinate determinant of §§2–3 choose H0=floor(W_T/(d+1)^2 exp(−K logT/loglogT)); since Z(T)=T^(1−o(δ_R)), the smaller W_T suffices. All per-bin polynomial height extrema and low-order log mass are o(W_T) and hence o(Z(T)), while log E=o(Z(T)) exactly as before. The number of h bins is at most T/H0+1=T^(1/2−δ_R+o(δ_R)). Relation coefficients again have log O(T). If E is locked to the resultant, its private high-order mass has log≥(1−o(1))W_T, and the number of rows per relation is at most T^(1+o(δ_R))/W_T=T^(1/2−δ_R+o(δ_R)). The C0- and P-lock branches, including small P, give smaller row bounds as before since log C0≥Z(T) and W_T=o(Z(T)). The support/valuation grids and d0 menu cost T^o(δ_R) by the caps. Thus the number of eligible actual ranks in this second case is

    T^(1−2δ_R+o(δ_R)) ≤ T^(1−δ_R)

for all sufficiently large R, uniformly across all tested scales. This count holds for the set of ranks satisfying the displayed deterministic eligibility conditions, regardless of the physical exponents used to deduce them. It is therefore legitimate to count their physical multiples.

Finally each exceptional rank N∼T divides 2n for at most O(R/T) physical n in the dyad, because T≤4R. Sum both rank-case bounds over dyadic T≥R^ξ/2. The small omitted-prime case contributes R^(1−ξ+o(1)) times at most O(logR) scales. The many omitted-prime case contributes at most

    O(R logR · exp(−(ξ+o(1)) δ_R logR))=o(R),

by the choice of δ_R. Add the single o(R) physical selection loss from (4), repeated omitted primes, and (5). This proves the stated simultaneous inherited-rank result on density-one physical exponents. No independence between rank eligibility and physical multiples has been assumed.

For fixed γ>0 the same second-case count has exponent γ+1−2δ+o(1) with fixed δ>γ/2; the close-pair exclusion then loses O_ξ(δ) rather than o(1) of physical exponents. The subpower-radical theorem above avoids that loss by letting δ_R→0 slowly.