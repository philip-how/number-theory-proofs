# Actual high shifted-power owners with a second independent small order: anisotropic determinant theorem

1 January 2027, 10:00 pass. This is independent of smoothness of p−1, the size or alignment of cofactors, the native rank, and the actual contact depth. It strengthens the two-exponent common-gcd argument by anisotropic degrees and an unnormalized elementary determinant, and uses a coefficient-free geometric polynomial fiber lemma. The classical Matveev logarithmic bound is the sole non-elementary input.

## Theorem

Fix multiplicatively independent integer bases A,C≥2 and fixed signed nonzero integers U_1,V_1,U_2,V_2. Fix real β≥1 and 0<α<1 with β+2α<2. For R sufficiently large let T=R^(1−α) and integers 1≤u≤2R, 1≤v≤R^β. There exist exceptional coordinate sets E_1,E_2 such that every pair with

    log gcd(|U_1 A^u−V_1|, |U_2 C^v−V_2|) ≥ T

and both differences nonzero has u∈E_1 or v∈E_2, with uniform bounds

    |E_1| ≪ R^(4β−4+8α) (log R),
    |E_2| ≪ R^(3β−3+6α).

The finitely many zero-difference coordinates may be deleted. Constants depend only on the fixed signed data, bases and α,β. More generally the same proof with real upper exponent ranges X_1,X_2 and gcd logarithm threshold T applies whenever X_i/T grows and max(X_i)/T=o(T), with degree choices below.

**Actual high-owner consequence.** For fixed b,C≥2 multiplicatively independent, nonzero fixed integer c, and all n∈(R,2R], count those with actual prime p dividing b^n+c (in particular repeated owners of any depth), log p≥R^(1−α), and ord_p(C)≤R^β. This count is at most

    R^(4β−4+8α+o(1)).

To interpret it as density zero require β+2α<5/4. Thus for any fixed β<5/4, high primes p≥exp(R^(1−α)) with sufficiently small fixed α>0 cannot have a second independent base of order ≤R^β on a density-one set of all source exponents, including prime ranks. For example, this applies to actual p²|2^n+1 with ord_p(3)≤R^(5/4−ε), provided 0<α<ε/2. A fixed finite menu of independent second bases is permitted by summing. No conclusion is made when the second-base orders are unrestricted.

## 1. Rectangular polynomial fiber

Fix independent A,C, integers m≥k≥1, and a nonzero polynomial P(X,Z) with real coefficients, individual degrees ≤m,k. Let u,v range over the exponent rectangle above. Put a=log A,c_0=log C and let I⊂{0,...,m}×{0,...,k} be its nonzero support, L=|I|≤(m+1)(k+1). The logarithmic weight of term i=(i_1,i_2) is the affine form

    w_i(u,v)=log|b_i|+i_1 a u+i_2 c_0 v.

Take a large fixed K_0(A,C) and W=K_0 m log(2R^β m). At a zero of P(A^u,C^v) at least two terms have weight within W of the maximum w_*; otherwise the leading term outweighs all others by L e^(−W)<1. Call those terms high.

Classical rational Matveev (2000), Corollary 2.3, p.1219 eq.(2.6), DOI 10.1070/IM2000v064n06ABEH000314, exact checked primary PDF https://m.mathnet.ru/links/99d5f9a0c7b2d21034ac5e3ed959c9f4/im314_eng.pdf#page=3, gives for every nonzero integer pair e_1,e_2 with coefficients bounded in absolute value by O(m R^β),

    |e_1 a+e_2 c_0| ≥ (2 m R^β)^(-K_1)

for some fixed K_1 after enlarging it to absorb fixed coefficient constants. If either coefficient is zero the bound is elementary. Independence ensures nonzero for any nonzero coefficient pair.

### Noncollinear high terms: upper envelope vertices, not all triples

For a leading term i choose two other high terms j,l with independent index differences (possible when the high support has affine dimension two). Define the closed convex leading cell in the entire real plane

    C_i={x=(u,v): w_i(x)≥ w_h(x) for every support h}.

At the given point x the two affine slacks w_i−w_j and w_i−w_l lie in [0,W]. Minimize their sum over C_i. Its sublevel ≤2W inside C_i is nonempty and compact: both slacks are nonnegative on C_i and have independent linear parts, so their simultaneous upper bounds give a bounded parallelogram. Thus the minimum is attained and an extreme point of the compact minimizing face is a vertex z of C_i. (A point extreme in an exposed minimizing face is extreme in the original convex set.) Both slacks at z are in [0,2W]. Subtract the two pairs of affine inequalities at x and z. The two coefficient rows have determinant at least a c_0 in absolute value because their index determinant is a nonzero integer. Their second entries have magnitude ≤k c_0. Inverting the two-by-two matrix therefore bounds

    |u(x)−u(z)| ≪_(A,C) k W.

Crucially the total number of distinct leading-cell vertices z across all terms is O(L), not O(L³). To verify it, lift the L support points to

    (i_1 a, i_2 c_0, log|b_i|) in R³.

Their convex hull has at most L vertices. A genuine vertex z=(u,v) of any C_i must have at least two linearly independent active gradient differences: otherwise move slightly in a nonzero direction perpendicular to all active gradients, both ways, preserving the inactive strict inequalities, contradicting extremality. Thus the face of the lifted hull exposed by normal (u,v,1) contains three points with noncollinear first two coordinates and has dimension at least two. If the hull is full-dimensional this face is a facet, and it determines at most one such normal with last coordinate 1. The number of facets of a three-dimensional convex polytope with ≤L vertices is O(L) by Euler's planar graph formula (triangulating faces if necessary). If the hull has dimension two, the entire hull is the only possible exposed face of dimension two, giving at most one normalized normal; if smaller it has no such face. This proves the claim, including degeneracies. Delete all integer u values within O(kW) of the first coordinate of any such vertex; this uses O(L(1+kW))=O((mk)^2 log(2mR^β)) source coordinates.

### Collinear high terms: line-root count

All high terms lie on one line with primitive direction g=(g_1,g_2)≠0, |g_1|≤m, |g_2|≤k. Factor the contribution of ALL support terms on that line as a common monomial times a nonzero polynomial Q(t) in t=A^(g_1 u) C^(g_2 v)>0. The degree D_\ell is at most the smaller of m/|g_1| and k/|g_2|, ignoring a quotient when its denominator is zero; endpoints nonzero, degree≥1. Since the leading term lies on the line and off-line terms are low, cancellation implies

    |Q(t)|≤L e^(−W) max_j |q_j| t^j.

Factor Q into roots z_s, all nonzero. By elementary symmetric functions,

    max_j |q_j|t^j ≤ 2^(D_\ell) |q_D| ∏_s max(t,|z_s|).

Hence some root satisfies relative distance |t−z_s|/max(t,|z_s|)≤2(Le^(−W))^(1/D_\ell). As D_\ell≤m, take K_0 sufficiently large that this is smaller than (2m R^β)^(-K_1−3). It follows that log t is within twice this bound of log|z_s|. By the two-log separation, there is at most one distinct t in this interval among all exponent-grid values. If both g_1,g_2 are nonzero, independence implies that t fixes the pair uniquely; delete its source u. If g_2=0, it fixes u alone, delete u. If g_1=0 (vertical line in the index support), it fixes v alone; delete v.

Count roots over all possible support lines using their primitive directions. For both components nonzero, each direction has at most O(m|g_2|+k|g_1|+1) possible integer intercepts g_2 i_1−g_1 i_2. Multiplying by max degree min(m/|g_1|,k/|g_2|) gives O(mk) roots per direction, because each product m|g_2|D_\ell and k|g_1|D_\ell is ≤mk and D_\ell≤mk. There are O(mk) primitive directions. Thus the total non-axis line roots are O((mk)^2). Horizontal direction has k+1 possible lines of degree ≤m, contributing O(mk) source deletions; vertical direction has m+1 lines of degree ≤k, contributing O(mk) target deletions. Repeated roots are included with multiplicities in these upper counts.

Combining the two cases, any nonzero such polynomial admits deletion sets of size

    |E_1(P)| ≪ (mk)^2 log(2mR^β),     |E_2(P)| ≪ mk,

independent of coefficient heights. This improves the isotropic count via the upper convex hull and rectangular slope inventory; all noncollinear points and nonvertical lines may be charged exclusively to source axes.

## 2. Unnormalized local determinant: one subspace per cell

Put X_1=2R, X_2=R^β, T=R^(1−α). Use m=ceil(K X_2/T), k=ceil(K X_1/T) with K sufficiently large depending only A,C. If necessary increase m to k (only a harmless constant when β=1); assume m≥k. Then m≈R^(β−1+α), k≈R^α. Dimension D=(m+1)(k+1)−1≈mk. Let G be the actual gcd with log G≥T, and n_1=u,n_2=v, a_1=A,a_2=C. Such exponents satisfy n_i log a_i≥T−O(1), so both tend to infinity. For j=(j_1,j_2) in the monomial rectangle, put

    v_j=∏_i (U_i a_i^(n_i)/V_i)^(j_i),
    y_j=(v_j−1)/G (j≠0),  y_0=0.

The vector coordinates are integral outside the finite prime set supporting the fixed coefficients and bases: multiplying by ∏ V_i^(j_i) makes each integral since G divides both differences. Let S be these primes and infinity. At infinity use coordinate forms; at each finite place use y_j−y_M for all j≠M=(m,k), including j=0. The latter is an invertible system with determinant ±1, since j=0 gives −y_M and then all coordinates recover. We do not normalize by coordinate norms or require any projective height estimate.

Partition exponent ranges into cells with sides Δ_1=T/(32 m log A), Δ_2=T/(32 k log C), which tend to infinity under m+k=o(T), equivalent to β+2α<2. For each cell lower endpoints θ_1,θ_2 use

    M_0=m θ_1 log A+k θ_2 log C.

At real place each unnormalized coordinate satisfies

    log|y_j| ≤ j_1 θ_1 log A+j_2 θ_2 log C + T/16−T+O(m+k).

Indeed use log G≥T, the two upper deviations j_i Δ_i loga_i≤T/32 each, fixed coefficient logarithms O(m+k), and |v_j−1|≤2 max(1,|v_j|), with |v_j|≥1 for nonzero index at every sufficiently large eligible exponent. Zero evaluations are interpreted as log=−∞ and satisfy the same bounds.

At finite q∈S dividing a base, its valuation v_q(G) is bounded by a fixed constant: the corresponding original difference has eventually constant v_q(V_i), by n_i→∞. The individual monomial v_j and top monomial v_M both have valuation at least j_1 θ_1 v_q(A)+j_2 θ_2 v_q(C)−O(m+k), even if fixed coefficients have negative valuations. Thus

    log |y_j−y_M|_q ≤−j_1 θ_1 v_q(A)log q−j_2 θ_2 v_q(C)log q+O(m+k).

For j=0, y_0=0 and v_0=1, the same inequality holds. At finite q dividing coefficients only and neither base, every coordinate and difference is bounded in q-adic absolute value by exp(O(m+k)) directly from the denominator-cleared integrality; the displayed weighted terms are then zero. All error constants uniform in cells and tuples, since S fixed.

Suppose D linearly independent candidate rational vectors from the same cell, determinant Δ. At each place apply its fixed form system to the columns; determinant ±1 preserves |Δ|_q. A determinant term uses each form index once, so the real determinant is bounded by D! times the product of the displayed row upper bounds, and finite determinants by just their products (ultrametric inequality). Summing over S cancels the logarithmic base weights: the real index sum omits j=0 while the finite sums omit j=M, so their difference is exactly M_0. Consequently

    log ∏_(q∈S)|Δ|_q ≤ log D! + M_0 − D T + D T/16 + O(D(m+k)).

By degree choices M_0≤m X_1 log A+k X_2 log C ≤D T/8 for sufficiently large fixed K, and log D!=O(D logD)=o(DT), m+k=o(T); hence this upper bound is strictly negative for large R. On the other hand Δ is a nonzero rational with q-adic valuation ≥0 outside S, since all coordinates are integral there. The product formula then gives ∏_(q∈S)|Δ|_q≥1, contradiction. Thus all candidate vectors from one cell span a single proper rational linear subspace.

Any rational relation defining such a proper subspace gives a nonzero polynomial in A^u,C^v, individual degrees ≤m,k, by clearing G in the relation. Nonconstant monomials are distinct and have nonzero fixed coefficient factors, so it is nonzero. Apply §1. The number of cells is O((1+m X_1/T)(1+k X_2/T))=O(D²), since m≈X_2/T,k≈X_1/T and both grow. Summing one relation per cell proves total \(|E_1|≪D^4\log R,\ |E_2|≪D^3\), yielding the stated exponents. This uses no quantitative Subspace Theorem or uniform height bands.

## 3. Actual prime owners, arbitrary signed shift and target order

Take U_1=U_2=1,V_1=−c,V_2=1, A=b and C fixed independent. For an actual high p|b^n+c, log p≥T, its target order f=ord_p C (if f≤R^β) satisfies p|C^f−1, so the gcd log threshold holds. Since p huge, p∤bcC. Delete the exceptional source axes E_1, count O(D^4 logR). For every exceptional f∈E_2, any possible such p divides C^f−1, whose logarithmic absolute size ≤f log C, so there are O(R^β/T)=O(m) distinct high p for that f. Each fixed p admits at most O(R/log p+1)=O(k) source exponents n∈(R,2R]: if two source exponents hit p their difference is a multiple of ord_p b, and p≤b^(ord_p b)−1 gives ord_p b>log_b p≥T/log b. Consequently all exceptional target axes cost at most O(D³ m k)=O(D^4) n even without native-order uniqueness. The same argument is stronger for prime native rows (each p fixes its rank uniquely). Summing proves the claimed actual exponent count.

This is a high-owner restriction with a second independent small order and no predecessor smoothness. It does not give a small second-base order for every native p; that is the main limitation. Neither generic polynomial-height rarity nor a fixed-shift squarefree-infinitude conclusion follows.


AI-assisted research note. Independently checked internally; external mathematical review and priority checks remain welcome.


## 4. Reverse anisotropy when target order is smaller than the source

For fixed 4/5<β<1 and 1−β<α<(4−3β)/8, keep the same theorem setup with target range R^β and log gcd threshold T=R^(1−α). Both exponent ranges divided by T still tend to infinity, but the degree choices now give m≈R^(β−1+α)≤k≈R^α, D≈mk. The unnormalized determinant, cell sizes and counts are unchanged: m+k=o(T) since α<1/2, at most O(D²) cells, one proper rational subspace per cell.

In the rectangular fiber, take W=K_0 max(m,k) log(2m k R)=O(k logR) large enough for all lines. Two-log coefficients are bounded by a fixed power of R, so root clustering remains valid. The projected source-u width in the lifted upper hull argument is still O(kW)=O(k²logR), since inverse matrix first row uses second gradient components. Thus this part now costs O(D k² logR) source coordinates. All collinear inventory estimates remain O(D²) source and O(D) target coordinates; since m≤k, D²≤D k². Consequently there are O(D³ k² logR) total exceptional source axes and O(D³) exceptional target axes. Each exceptional target f for actual high p contributes O(m) primes and each p O(k) exponents as before, so total exceptional n is at most O(D³ k² logR+D⁴)=R^(3β−3+8α+o(1)). The exponent is <1 by the stipulated α.

Equivalently for any fixed 4/5<β<1 and ε>0, on density-one integer (and relative-density-one prime) source rows n, every actual p dividing b^n+c with ord_p(C)≤n^β satisfies log p≪n^((4+3β)/8+ε). Choose α just below (4−3β)/8, still above 1−β; large epsilon values are trivial by the target's own height. This improves the trivial bound log p≤ord_p(C)log C when β>4/5, and joins continuously to the β=1 main theorem. For β≤4/5 these parameter counts give no improvement over trivial target height. No new independent-order existence claim follows.
