# Proportional Hall matchings for actual factorial simple cofactors

*AI-assisted partial result, December 2026. Proof checked internally; no external referee or priority claim.*

**Main result.** On selected saturated-simple-mass rows of a fixed unit factorial shift, distinct exact-once primes can be assigned simultaneously throughout any fixed block ratio less than the golden ratio. The same proportional matching holds across growing integer and rational shift menus, under the specified retained-mass condition. A separate full-rank criterion uses bounded simple-factor count. This does not exclude a prime-square owner on any unrestricted actual row.

Fix nonzero integer b and nonzero polynomial f∈Z[T], S_n=|b n!+f(n)|>1 for large n. Fix dyad-scale block I=[X,X+H], 1<=H<=X, and selected rows n where T_n divides S_n, is a product of distinct exact-once primes (the retained simple part), and

    log T_n >= kappa X log X                                    (1)

for some fixed kappa>0. No assumptions on the size of the omitted factor W_n=S_n/T_n or on simple prime heights; (1) holds e.g. if W_n has log=o(X logX), as for polynomial-height singleton repeated owners after discarding negligible low simple mass. It also follows with some fixed kappa from the [fixed-integer simple-mass theorem](factorial-truncated-prime-power-mass-and-transfer.md) under its stated assumptions; no reliance on that theorem here.

## 1. Shared-prime span budget

For any subset A of m selected rows in I, let k_p be the number of T_n in A divisible by prime p, and call p shared if k_p>=2. Order its occurrences n_1<...<n_k. At consecutive occurrences of gap h, p divides the actual nonzero marker D_{n_i,h} f(n_i)-f(n_{i+1}), with D the factorial ratio, as in the published mass bound. Its absolute logarithmic size is <= h log(2X)+C_f log X, uniformly for large X. Therefore

    (k_p−1) log p <= (n_k−n_1)log(2X)+C_f(k_p−1)log X
                      <= H log(2X)+C_f H log X.

Because k_p/(k_p−1)<=2, this proves

    k_p log p <= C'_f H log X                              (2)

for all shared p (absolute constant for either unit shift, since the marker is simply D−1). No assumption on p>n needed in the polynomial case. 

## 2. Strong Hall deficiency bound in every short block

For any A as above, let d=number of distinct primes appearing in the T_n. If d>=m, Hall is already satisfied. If d<m, then by (2) the total logarithmic mass of all shared primes across the selected rows is <=C'_f d H log X <=C'_f m H log X. Each row having no UNIQUE prime in A has ALL its retained mass in the shared part, total >=kappa X log X by (1). Thus at most C'_f m H/(kappa X) such rows. All other rows each have a prime unique in this very subset A, and choosing one for each gives distinct neighbors. Consequently for every subset

    m-d <= C'_f m H/(kappa X).

For M total profile rows in I, Hall deficiency <=floor(C'_f M H/(kappa X)); add that many universal dummy right vertices, match all rows, delete dummy matches. There is one simultaneous assignment of distinct exact-once primes in T_n to all but O_f,kappa(MH/X) selected rows. In particular:
- if H=o(X), covers a 1-o(1) proportion of profile rows in every such block;
- if H=o(sqrt X), or more explicitly C'_f(H+1)H<kappa X, the integer deficiency is zero since M<=H+1: FULL matching in every subset of each block.

This gives much longer full-matching windows than adjacent-ratio entropy (which gave logarithmic lengths for full rank/matching). The latter still contributes a stronger rank theorem in general; the present argument only uses neighbor counts.

Sharper unit-shift constant is 2: p|D−1 implies log p<h log(X+H), hence shared mass per p<=2H log(X+H). If all retained T_n have log T_n=(1-o(1))n log n uniformly, full matching follows for H<=c sqrt X with fixed c<1/sqrt2 (up to lower-order constants); one may take any smaller safe c.

## 3. Full rational rank in a bounded simple-factor-count profile

Suppose additionally the retained simple prime count t_n=omega(T_n) satisfies t_n<=T on all profile rows in the block (or mean <=T on each support under consideration). If a nontrivial rational multiplicative relation among T_n existed, take its nonzero support A of m rows. Every prime appearing in that support would have to occur at least twice, since a prime unique to n forces that coefficient zero. Thus d<=mT/2 and all retained log mass is shared. By (2) it is <=C'_f mTH logX/2, contradicting (1) whenever C'_f TH<2 kappa X. Hence the whole selected profile family has FULL rational multiplicative rank in every block with TH=o(X), in particular H=o(X/log X) for t_n=O(log X). No height restriction on W_n, only the retained simple mass (1). This complements the near-one adjacent ratio method, which supplies rank even with unrestricted t_n but typically requires small W_n.

If t_n not uniformly bounded, the exact support inequality necessity is (sum_{n∈A} t_n)/m >= 2 kappa X/(C'_f H). Therefore every nonzero multiplicative relation must have average simple-factor count on its support of that order; a relation cannot be supported entirely on fewer-simple-factor rows under this mass condition.

## 4. Application to actual square owners and polynomial simple-prime floors

If R_n is full repeated part and log R_n=o(XlogX), e.g. any genuine singleton p² owner of polynomial height, choose T_n=S_n/R_n; simple mass (1) holds uniformly on a selected profile satisfying that bound. The elementary mass theorem ([truncated-mass theorem](factorial-truncated-prime-power-mass-and-transfer.md), commit c5a39c678aec8e4f8dc27b2cf830a560eea91edf) also allows retention only of simple primes >Y=(2X)^a, any a<3/2, because on density-one ambient dyad rows the ordinary prime log mass below Y is o(XlogX). More precisely for gamma>2a/3, gamma<1, low mass <=X^gamma outside o(X) ambient rows. For selected profile rows satisfying these two bounds, T_n=product_{q^1||S_n, q>Y}q still meets (1). Hence in each block H=o(sqrt X) one gets a full distinct exact-once-prime Hall matching with every assigned prime >n^a, for every subset of the qualifying rows. In larger short blocks H=o(X), all but O(MH/X) qualifying rows can be matched. The ambient low-mass exceptional result does not assert density of the singleton owner profile or an all-rows condition for individual blocks.

No global matching across different blocks (the same simple prime may occur in different blocks). Full rational rank under the factor-count hypothesis does not preclude each row having one additional square owner. The fixed-shift squarefree-infinitude questions remain open.

Relation to earlier work: the integer marker D f(n)-f(n+h) is the standard actual transfer marker (Lai 2026, Lemma 2.1, Luca–Shparlinski 2005), used in our published mass theorem. Global ordinary matching by convariance (Dec 2026, Thm 1.1) differs from this elementary local exact-once matching derived from logarithmic mass per shared prime and Hall. No novel marker or general ordinary matching claim.


## 5. Proportional interval full Hall, direct and fractional refinements

The earlier shared mass bound gives stronger Hall than its deficiency estimate alone suggests. In a subset, let U be the number of rows with at least one prime unique in the subset, r=m-U. Unique primes give at least U distinct neighbors. All r other rows have log retained mass >=kappa Xlog X in shared factors alone. For unit shift each shared prime has total mass <=2H log(X+H); hence there are at least r kappa Xlog X/(2H log(X+H)) distinct SHARED primes. If H<=cX with fixed c<kappa/2, this is >=r for all large X, giving d>=U+r=m. Thus FULL Hall (not merely near-full) on every such proportional block. For polynomial f with earlier constant C'_f use any fixed c<kappa/C'_f. This uniform subset argument needs neither owner-height nor coefficient restrictions. In particular a true singleton polynomial owner with almost all simple mass retained admits full matching throughout any unit-shift block [X,(1+c)X], c<1/2.

A stronger fractional Hall argument expands the unit-shift interval to a ratio R<phi=(1+sqrt5)/2 when the retained simple mass is saturated, uniformly log T_n>=(1-o(1))F(n), F(n)=log(n!). For each row n and retained prime q put weight w_{n,q}=log q/log T_n. The row sum is exactly one. It suffices to show the column sum at each q is <=1, since summing weights over any subset of rows then gives its size at most the number of neighbors.

For q unique, weight <=1 trivially. For k>=2 occurrences n_1<...<n_k, actual marker D-1 yields log q<=F(n_{i+1})-F(n_i) for each adjacent gap. Let F_min=F(X), F_max=F(floor(RX)), rho=F_max/F_min=R+o(1). For k=2, writing u=F(n_2)/F(n_1)<=rho, the normalized sum satisfies

    log q * (1/F(n_1)+1/F(n_2)) <= u-u^(-1) <= rho-rho^(-1).

For k>=3, summing the gap inequalities gives (k-1)log q<=F_max-F_min, and hence sum log q/F(n_i)<=k/(k-1)(rho-1)<=1.5(rho-1). Both upper bounds are bounded below one by a constant depending on fixed R<phi. Replacing F(n) by log T_n>=(1-o(1))F(n) preserves strict capacity for large X. Hall gives a FULL matching of distinct retained exact-once primes to all selected saturated-mass rows in a proportional block ratio <phi. This works with large-prime retention (section 4) and arbitrary row subsets, no coefficient bounds. It is a matching theorem rather than a rational-rank theorem.

An elementary optimization of the weight argument shows the two-occurrence bound is the maximum for a gap-only model: with t=log q/F_min and k occurrences, F(n_i)>=F_min+(i-1)log q. Therefore sum log q/F(n_i)<= sum_{j=0}^{k-1} t/(1+j t), increasing in t and t<=(rho-1)/(k-1). At the endpoint, convexity of x↦1/x gives the equispaced average <=(1+1/rho)/2, so the sum<=k/(2(k-1))(rho-rho^(-1))<=rho-rho^(-1). For k=2 extreme interval endpoints saturate this bound. This is sharp for THESE fractional weights and gap-only constraints; it is not a counterexample to actual Hall for larger ratios.

A separate whole-dyad variant: if every retained prime occurs at most twice across the selected saturated-mass rows in [X,2X], then Hall deficiency is o(X), even though R=2 exceeds phi. For any subset use unique primes for their rows; among the remaining rows n>=(1+eta)X, each shared q has log q<=X log(2X)<log T_n for large X, so each needs at least two shared primes. Since each shared prime occurs at most twice, #shared>=#late remaining rows. Early rows number <=eta X+1, so deficiency<=eta X+1 for every fixed eta>0 and sufficiently large X; let eta→0. This assumption can also be imposed after discarding high-multiplicity primes if discarded log mass is o(F(n)) uniformly. It is not established for all actual rows.

## 6. Simultaneous small-height shifted factorial menu matching

Let R<phi fixed. Select any pairs (n,c) with X<=n<=RX, c∈Z nonzero and |c|<=X^delta, delta<=1/2; at most one copy of each pair. Let S=n!+c>0. For each pair retain the product T of its exact-once primes q>2X^delta (optionally omit more), with uniform log T>=(1-o(1))F(n). Then ALL selected pairs simultaneously have a matching to distinct such simple primes.

Indeed a given retained q cannot appear in two different shifts at the same n, because q>2X^delta and their nonzero difference has size <=2X^delta. Thus its k occurrences have distinct increasing indices n_i with k<=(R-1)X+1. For two adjacent occurrences the actual marker c_i D−c_(i+1) is nonzero (D>=X+1>|c_(i+1)| and |c_i|>=1), divisible by q, with log size <=F(n_(i+1))−F(n_i)+delta log X+O(1). For k=2, the normalized column mass is <=rho−rho^(-1)+O(1/X). For k>=3,

    sum_i log q/F(n_i)
       <= [k/(k-1)](rho-1) + k [delta log X+O(1)]/F_min.

Uniformly this is <=1.5(R-1)+o(1): for bounded k the second term is o(1); for k→infinity the first coefficient tends to one and the second is <=delta(R-1)+o(1), with delta<=1/2. More explicitly split at any sufficiently large fixed k0 then let k0→infinity. Both capacity bounds have strict margin for R<phi. The weighted Hall argument of section 5 gives the simultaneous matching.

Rational variant: select distinct pairs (n,a/b) with reduced nonzero a, positive b, max(|a|,b)<=X^delta for delta<=1/4. Set S=b n!+a and retain simple primes q>2X^(2delta). No distinct rationals at same n can share retained q (their determinant a_i b_j-a_j b_i is nonzero and of magnitude <=2X^(2delta)). Across increasing n, the actual marker a_i b_j D−a_j b_i is a nonzero multiple of q, and its log size <=ΔF+2delta log X+O(1). Nonzero because D>=X+1>X^(2delta). Replace delta by 2delta<=1/2 in the preceding bounds. Same Hall conclusion.

Automatic saturated-mass application: in either menu, if the FULL repeated-prime-power part has log o(F(n)) uniformly on selected pairs, take T to be all simple primes beyond the small menu floor. For large X the floor is <n; every prime q<=n dividing b n!+a divides the nonzero a (same for c integer). Thus omitted small simple-prime product divides |a| and costs O(log X), while log S=F(n)+O(log X). This gives log T=(1-o(1))F(n) uniformly without requiring a density-one low-factor estimate. In particular bounded-height singleton owner profiles across these menus satisfy the hypothesis. Retaining a much higher floor n^alpha (alpha<3/2) requires the actual low-mass theorem for the fixed shift in question and is not inferred uniformly over growing menus.

These simultaneous-menu matchings are structural actual-factor results, not a same fixed-shift squarefree-infinitude theorem. They assign a distinct simple prime to each selected pair, but each can still have its own repeated owner.
