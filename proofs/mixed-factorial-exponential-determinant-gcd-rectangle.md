# Mixed factorial–exponential common-gcd rectangle with a power-saving actual owner restriction

## Strongest bound

For fixed integers \(a\ge2\) and nonzero signed \(c,d\), for any \(\alpha>0,\beta\ge0\) satisfying either \(20\beta+43\alpha<3\) or \(6\beta+15\alpha<1\), all but a density-zero set of integers \(n\) (also a relative density-zero set of prime \(n\)) have the following property: every prime shared by \(n!+c\) and nonzero \(a^v+d\) with \(1\le v\le n^{1+\beta}\log n\) satisfies \(\log p\ll n^{1-\alpha}\log n\). The special case \(d=-1\) is a restriction on actual auxiliary multiplicative orders. No unrestricted squarefree conclusion follows. The proof develops a symmetric rectangle, then unequal degrees, then an active-line refinement.

1 January 2027. This is a direct actual-prime constraint using an auxiliary fixed base's true multiplicative order, rather than any smooth coindex or cofactor profile. It does not close unrestricted factorial squarefree infinitude. Classical input only: Matveev's rational two logarithm bound, Izv. Math. 64 (2000), Corollary 2.3 p.1219, DOI 10.1070/IM2000v064n06ABEH000314 (exact statement independently audited this pass). The row determinant and lifted upper-envelope geometry are elementary and adapt the [bivariate determinant proof](actual-high-shifted-power-owner-independent-target-order.md).

## Theorem

Fix integer a≥2, nonzero signed integer shifts c,d, and β≥0. Set L=X^(1+β) logX. For n∈(X,2X] and integer 1≤v≤C_0 L with C_0 any fixed positive constant, and every small fixed σ>0 with σ<1/2, define τ=X^(-σ). There exist coordinate exception sets E_1⊂(X,2X], E_2⊂[1,C_0 L], total size
    #E_1+#E_2 ≪ X^(1/2+(15/2)σ+o(1))
such that for all remaining pairs (excluding any zero differences, a fixed finite set of v),
    log gcd(|n!+c|, |a^v+d|) < τ L = X^(1+β−σ) log X.
Implicit constants fixed in a,c,d,β,σ,C_0. The theorem is strongest when σ<1/15 (sublinear coordinate deletions).

In particular set d=−1, and suppose 0≤β<1/17. Choose fixed β<σ<(1/2+β)/(19/2), which exists because β<1/17. On a density-one set of integer n, and a relative density-one set of prime n, EVERY actual prime p|n!+c with true auxiliary order
    v=ord_p(a) ≤ n^(1+β) log n
obeys
    log p ≪ n^(1+β−σ) log n.
This is a sublinear-power gap from factorial logarithmic height, with no restrictions on p's cofactor, square depth, or structure of p−1. For β=0, one may take σ arbitrarily near 1/19 from below. Actual exterior p² owners are included. This does not exclude polynomial-height primes or those with bigger auxiliary orders.

## 1. Coefficient-free factorial–exponential fiber

For fixed a≥2 and fixed β,C_0, consider any nonzero real polynomial P(U,V) of individual degrees ≤m, with m≤X^σ O(1), 0<σ<1/2. Show all zeros P(n!,a^v)=0 on the rectangle above can be covered by
    O(m^(7/2) X^(1/2) (log X)^C)
coordinate axes, where absolute C can be fixed (C=4 more than sufficient). No coefficient-height dependence.

Write w=|support|≤(m+1)^2, coefficients b_i≠0 for i=(i1,i2), and affine weights
    log|b_i|+i1 x+i2 y,   x=log(n!), y=v log a.
Put W=K sqrt(m X) (log X)^3 with fixed K sufficiently large. At any zero call terms high if within W of maximum. At least two high terms exist (since w e^-W<1), either noncollinear or collinear in index space.

If high points are noncollinear, choose leading index i and high j,k giving independent gradient differences. As in the audited upper-envelope geometry in the companion proof, minimize the sum of these two nonnegative affine slacks on the leading cell; its sublevel ≤2W is compact by the independent gradients. A vertex of the minimizing face is a vertex of the leading cell, with both slacks ≤2W. Integer index determinant≥1 and entries O(m) show the zero lies within O(mW) in (x,y) of that vertex. There are O(w) such vertices across all cells because they correspond to exposed facets with unique upwards normal of the 3-dimensional convex hull of lifted points (i1,i2,log|b_i|); Euler's formula gives ≤2w−4 facets if dimension3, and lower-dimensional hull has at most one such normal or none. Project only to x=log(n!), whose integer n steps are ≥log X. Thus deletions ≤O(w(1+mW/log X)) = O(m^(7/2) X^(1/2) (log X)^2) (absorbing small constants).

If all high indices lie on a line, choose primitive direction g=(g1,g2), h=max(|g1|,|g2|) in [1,m]. Include ALL support points on this line. Factor out the extreme-point monomial, obtaining Q(t) with t=(n!)^g1 a^(g2 v)>0, degree D≤m/h, nonzero endpoint coefficients. All off-line terms have magnitude ≤e^-W times maximum. Factoring Q and bounding coefficients by elementary symmetric functions yields
    |Q(t)|≤w e^-W max_k|d_k|t^k,
    max_k|d_k|t^k≤2^D |d_D| Π_roots max(t,|z|).
Consequently some complex root z≠0 satisfies |log t−log|z||≤4(w e^-W)^(1/D) for large X, with constants harmless; this follows from the relative-root-distance bound 2(w e^-W)^(1/D) and conversion to logarithms at distance <1/2.

For this line/root partition n into blocks of length H_h=max(1,floor(W h/(K_2 m (log X)^2))), where K_2 sufficiently large depending a,β. This length tends to infinity uniformly and is <X for m≤X^σ, σ<1/2 (largest near sqrt(mX) logX). Two candidate distinct t values in the same block have
    Λ = g1 log(n1!/n2!)+g2(v1−v2)log a.
The first log is rational with height ≤H_h log(2X); second base is fixed. Coefficients O(m X^(1+β) logX) have log O(logX), so Matveev gives −log|Λ|≤C H_h (log X)^2 for nonzero Λ, uniformly in direction. The tiny root interval gives |Λ|≤8(w e^-W)^(1/D), with negative logarithm ≫W/D≥W h/m, a contradiction by K_2 large. Logs zero or single term cases are even simpler; constants real signs in P do not enter this step. Thus at most one exact t-value per block per line/root.

If g1 g2≠0, exact equality of t at two n's implies their factorial ratio only has prime factors among those dividing a. Choose a fixed prime ℓ∤a; any interval of ℓ consecutive integers contains a multiple of ℓ, so the n's differ by <ℓ. Thus there are O_a(1) possible n for that exact t, and deleting them removes all v possibilities. If g1=0, t fixes v globally; if g2=0, t fixes n globally. The latter two cases cost only one axis per root, covered by the same upper bound.

At primitive-direction level h there are O(h) directions, O(mh) possible integer intercepts g2 i1−g1 i2, and D≤m/h roots. Total root occurrences O(m² h). Summing over h, their coordinate costs are
    Σ_(1≤h≤m) O(m² h) O(1+X/H_h)
     ≪ m⁴ + m⁴ X (log X)^2/W
     ≪ m^(7/2) sqrt X (log X)^C
because m≤X. Together with the noncollinear bound this proves the fiber lemma.

## 2. One exceptional subspace per absolute exponent cell

Fix m=ceil(K_3/τ) with sufficiently large fixed K_3. Put R=(m+1)^2−1 (dimension, not row bound) and use coordinates
    v_j=(-n!/c)^j1 (-a^v/d)^j2,
    y_j=(v_j−1)/G  for j≠(0,0), y_0=0.
Here j_i∈{0,...,m}, G the positive actual gcd of n!+c and a^v+d. Multiplying y_j by c^j1 d^j2 (and optional sign) gives integer primitive vector, because the two single-index scaled values have gcd one by G. Let S consist of infinity, all q≤2X, and primes dividing a,c,d. y_j are S-integral; outside S sup norms exactly one by primitivity. Finite sup norms ≥1 and product ≤exp(O_{c,d}(m)), since only fixed denominators c,d matter. At any q dividing factorial n0! for integer n0≤n, or dividing a, v_q(G) bounded by fixed coefficient valuations (0 away from primes dividing c,d), for all large n,v. Indeed if q≤n then q divides n!, and at fixed q|c its factorial valuation eventually exceeds v_q(c); if q|a then v→∞ for exceptional G. At q outside these base supports use only normalized ratio≤1.

For an exceptional pair log G≥τ L, partition x=log(n!)/L and y=v log a/L into cells side δ=τ/(32 m), with both variables bounded by a fixed constant (β,C_0 fixed). There are O((m/τ)^2) cells. In each occupied cell choose n0=max integer ≤floor2X with log(n0!) no more than the lower x endpoint times L (nonnegative), and v0 similarly floor of lower y endpoint times L/loga. Thus x0=log(n0!), y0=v0 loga are lower bounds for actual logs, with omissions ≤δ L+O(logX) and ≤δ L+O(1), respectively. Exceptionality implies both actual logs≥τ L−O(1) (except n! automatically), so n0,v0 sufficiently large where needed. Let M=m(x0+y0)≤C_4 m L, choose K_3 so Rτ≥16 C_4 m.

Use at infinity coordinate forms, at finite q differences y_j−y_M with top M-index (m,m) omitted and j=0 included. Determinants ±1. Absolute nonnegative row weights
    w_(j,∞)=(m−j1)x0+(m−j2)y0,
    w_(j,q)=j1 v_q(n0!)logq+j2 v0 v_q(a)logq.
Sum across real and finite places gives W_0=(R−1)M (same monomial-grid identity as companion). Row normalized ratios are ≤exp(−w+error), with arch error O(m+1) from fixed coefficients and top monomial domination. At q supporting n0! or a, valuations of v_j−v_top by the ultrametric inequality and monotone factorial valuations give errors controlled by fixed coefficient primes c,d; v_q(G)=0 off that fixed set. Thus the sum of all finite log errors in EACH row across huge S is O(m+1), not an error per factorial prime. At q supporting neither, weight0 and normalized difference ratio ≤1 exactly. Summing all row errors gives O(R(m+1)).

For each column,
    log H_projective(y)≤ M−τ L+2mδ L+O(m logX)
from actual arch largest monomial divided by G and finite sup norms product. If R independent columns in one cell, the rational determinant Δ is S-integral, nonzero, hence ∏_{v∈S}|Δ|_v≥1. Applying fixed local determinant-one forms, real triangle inequality and finite ultrametric inequality bound the log of this product by
    log(R!)+Σ_columns log H_proj(y)−W_0+O(R(m+1))
      ≤ M−RτL+2RmδL+O(Rm logX+RlogR)
      ≤ −(7/8)RτL+O(Rm logX+RlogR)<0.
The margin follows M≤RτL/16 and 2mδ=τ/16, and error negligible by m=O(X^σ), τ L≳X^(1−σ)logX, σ<1/2. Contradiction. Thus all exceptional columns in each cell lie in a proper rational subspace. Multiplying any nonzero linear equation through by G gives a nonzero polynomial relation P(n!,a^v)=0 of degrees ≤m, since nonzero-index monomials are distinct. The fiber lemma removes O(m^(7/2) sqrt X polylog X) coordinate values per cell. Across O((m/τ)^2)=O(m^4) cells, total exceptions O(X^(1/2+(15/2)σ+o(1))), proving the gcd rectangle.

## 3. True auxiliary order and exceptional axes

For actual primes p|n!+c with p∤a and true order v=ord_p(a)≤n^(1+β)logn, choose C_0 large fixed to cover n∈(X,2X]. Then p|a^v−1. If logp≥Z=τ L and both axes good, the rectangle contradiction excludes it. For each bad v∈E_2, the number of distinct such prime p dividing a^v−1 with logp≥Z is ≤v loga/Z=O(X^σ). For each such p, two distinct n_i∈(X,2X] with n_i!≡−c modp give intervening factorial ratio integer >1 congruent 1 modp. Therefore their gap ≥log p/log(2X) (otherwise product<p); for large X p∤c automatically. At most O(1+XlogX/log p)=O(1+X^(σ−β)) possible indices per p. Since choose σ>β, total omitted n from bad target axes ≤X^(1/2+(15/2)σ+σ+(σ−β)+o(1)) = X^(1/2+(19/2)σ−β+o(1)). This is o(X/log X) for σ<(1/2+β)/(19/2), simultaneously the bad source axis count is smaller. Geometric dyadic summation gives both density statements. Remaining owner primes satisfy logp<Z, giving asserted power gap for β<σ. All conditions refer to actual p and true order, no model assumption or independent cofactor selection.


## 4. Asymmetric axis allocation: stronger actual owner consequence

The construction gives a much smaller target-axis set than the symmetric total bound. In §1 the noncollinear branch always deletes n values only. In the collinear branch g1*g2≠0 deletes only n values, as does g2=0. Only g1=0 deletes v values. There is exactly one unsigned primitive direction (0,1); at most m+1 lines intersect the support, and each contributes at most m roots, each fixing one exact v by the Matveev separation argument (or directly because log t=v log a is discretely spaced independently of n). Hence in each cell the target-axis deletion count is O(m²), while the source count retains the §1 bound. Across O(m^4) cells we obtain separately

    #E1 ≪ X^(1/2+(15/2)σ+o(1)),
    #E2 ≪ X^(6σ+o(1)).

The §3 exceptional-source cost induced by target deletions is now only X^(8σ−β+o(1)) when σ>β; the direct source cost is X^(1/2+(15/2)σ+o(1)). Thus choose any 0≤β<1/15 and β<σ<1/15. Both costs are o(X/log X), proving the actual owner statement with this larger range. In particular, for β=0 one may take any σ<1/15, so for every ε>0, for a relative-density-one set of prime n and density-one set of integer n, all actual prime divisors p of n!+c with ord_p(a)≤n log n satisfy log p ≪ n^(14/15+ε). This absorbs the factor log n by choosing σ sufficiently close to 1/15. The result also holds simultaneously for any prescribed fixed finite list of auxiliary bases by intersecting the density-one sets. No assertion on unrestricted auxiliary orders, or generic squarefree infinitude, follows.


---

## Unequal-degree optimization for mixed factorial–exponential rectangle

The following unequal-degree refinement uses the preceding determinant and fiber argument.

Fix a>=2 and signed nonzero integer c,d. Let beta>=0, alpha>0 with 7 beta+15 alpha<1. In the rectangle X<n<=2X, 1<=v<=C X^(1+beta)logX, put Z=X^(1-alpha)logX (natural logarithm). Exclude any fixed v for which a^v+d=0. There are source and target coordinate sets respectively of sizes

    #E1 <= X^(1/2+(7/2)beta+(15/2)alpha+o(1)),
    #E2 <= X^(3beta+6alpha+o(1))

such that log gcd(n!+c,|a^v+d|)<Z when neither coordinate is excluded. For a density-one set of integer n and relative density-one set of prime n, every actual common prime p | n!+c and p | a^v+d with 1<=v<=n^(1+beta)logn satisfies logp << n^(1-alpha)logn. In particular for d=-1, this applies to every actual prime divisor with true auxiliary order ord_p(a) at most n^(1+beta)logn. All depths, no cofactor or p-1 structure condition. Thus auxiliary order power beta may approach 1/7 from below, rather than previous 1/15; no generic arbitrary-order claim.

## 1. Unequal-degree determinant

Write x=log(n!), y=v log a. Choose factorial monomial degree M1=ceil(K X^(beta+alpha)), exponential monomial degree M2=ceil(K X^alpha), with K a large fixed constant (depending C,a etc), and dimension R=(M1+1)(M2+1)-1. Thus M1>=M2 and R~M1 M2. Use exactly the coordinates of the preceding proof, indexed rectangle 0<=j1<=M1, 0<=j2<=M2, excluding origin.

Absolute lower-log cell widths Z/(32 M1) in x and Z/(32 M2) in y suffice. The numbers of cells in either direction are O(M1 M2), since x<<X logX and y<<X^(1+beta)logX; total cells O(R²). In each select n0!, v0 as before with rounding errors O(logX), O(1), having lower x0,y0. Write T=M1 x0+M2 y0. Then T << K X^(1+beta+alpha)logX while R Z ~K² X^(1+beta+alpha)logX, so T<=R Z/16 by choice of K. Using arch row weights (M1-j1)x0+(M2-j2)y0 and finite q weights j1 v_q(n0!)logq+j2 v0 v_q(a)logq, their total is (R-1)T by the same complementary monomial identity. The normalized local form estimates are unchanged, including the crucial error O(M1+M2) per row summed over ALL finite places: coefficient/possible G valuation errors occur only at fixed c,d primes; weight-zero places have exact ultrametric normalized bound 1. Projective height of exceptional column is at most T-Z+Z/16+O((M1+M2)logX). Product formula for any full-rank matrix of R such columns would give determinant-product logarithm <= T-RZ+RZ/16+O(R(M1+M2)logX+RlogR)<0 by beta+2alpha<1. Hence one proper rational subspace per cell, giving nonzero polynomial P(n!,a^v)=0 of individual degrees M1,M2.

## 2. Optimized unequal-degree fiber

Put W=K' sqrt(M1 X)(logX)^3. Support size w<=O(R). As in the preceding proof, all high-term noncollinear zeros are within O(M2 W) of the x-coordinate of a lifted upper-envelope vertex: use inverse of two independent gradient rows, whose y-coordinates have size O(M2) and integer determinant at least one. There are O(w)=O(R) vertices. Source deletions O(R (1+M2 W/logX)).

In the collinear case let primitive line direction g=(g1,g2). For both g_i nonzero set D_g=min(M1/|g1|,M2/|g2|)>=1. All line polynomial degrees are at most D_g; integer intercept g2 j1-g1 j2 range O(M1|g2|+M2|g1|). Their product is O(R), since each summand times D_g is at most M1 M2. Thus total root occurrences per direction O(R). Moreover

    sum_{g primitive, g1g2 !=0} D_g <= O(R).

Indeed the number with D_g>=k is <=4 floor(M1/k) floor(M2/k) <=4 M1 M2/k² for k>=1; sum over integer levels, allowing a constant factor for fractional parts. This argument even upper bounds all nonprimitive directions.

For each line/root use n blocks of length floor(W/(K'' D_g (logX)^2)), with fixed K'' large. These lengths tend to infinity uniformly (D_g<=M2<=M1 and M1=o(X)), and are less than X for large X. Two t=(n!)^g1 a^(g2 v)>0 values in same block that lie in the root's exponentially narrow interval must coincide by exactly the rational two-log Matveev inequality used above: log height of factorial ratio <= block length*log(2X), fixed second base a, log coefficients O(logX), while root-interval negative logarithm >=W/D_g up to a fixed factor. Each exact t can have at most O_a(1) n because any intervening interval of length >= fixed prime ell not dividing a would introduce ell into factorial ratio, impossible. Source deletion cost per root O(1+X D_g(logX)^2/W). Summing over both-nonzero directions gives O(R² (1+X(logX)^2/W)). If g2=0, each root allows at most one n by log factorial spacing once the interval is sufficiently narrow; if g1=0, each root allows at most one v globally by log a spacing. These two axial directions contribute O(R) source and O(R) target respectively. Thus per cell

    #source <= O(R M2 W/logX + R² + R² X(logX)^2/W)
             <= M1^(3/2) M2² sqrt(X) polylog(X),
    #target <= O(R).

This chooses W to balance the first and third terms; R² is smaller since M1=o(X). Across O(R²) cells source count is M1^(7/2) M2^4 sqrt(X) polylog(X), target O(R³), exactly as stated.

## 3. Actual prime-sharing

For each bad v, the number of actual p|a^v+d with log p>=Z is O(X^(1+beta)logX/Z)=O(M1); irrespective of depth. For each such p, distinct indices n with p|n!+c are spaced by at least log p/log(2X) by the exact factorial quotient (p>2X and p not dividing c for these heights). Hence O(M2) indices per prime. The full target-axis-induced source omission count is O(R^4)=X^(4 beta+8 alpha+o(1)). The direct source count exponent is 1/2+7 beta/2+15 alpha/2. Under 7 beta+15 alpha<1 both exponents are <1 (indeed 4 beta+8 alpha<4/7). Total is o(X/logX), giving both density-one statements by dyadic summation. The result is only a high-log-height cross-family or small-auxiliary-order restriction, not a squarefree infinitude claim.


---

## Active-line refinement of mixed factorial/exponential gcd rectangle

The active-edge refinement below improves the unequal-degree bound without new analytic input. It does not establish unrestricted owner absence.

Use notation of that theorem: threshold Z=X^(1-alpha)logX, v<=CX^(1+beta)logX, beta>=0, alpha>0, M1~X^(beta+alpha), M2~X^alpha, R~M1 M2. The same conclusion holds under EITHER

    20 beta+43 alpha<3,
    6 beta+15 alpha<1.

In particular beta can approach 1/6 and alpha at beta=0 can approach 3/43. For fixed a,c,d, density-one integer and prime source n satisfy logp << n^(1-alpha)logn for every actual p shared by n!+c and a^v+d with v<=n^(1+beta)logn (exclude identically zero v). Taking d=-1 gives all actual p with true ord_p(a) in that range, all depths.

## Active support lines

Fix a nonzero polynomial rectangular degrees M1,M2 on one determinant cell; leading cells are polyhedra in log-coordinate plane, defined by dominant-term inequalities. There are O(R) vertices and O(R) edges in all full-dimensional leading cells, counting incidence: these correspond to upper faces and edges of the lifted support convex hull. Euler's formula bounds both for a three-dimensional polytope; for lower dimensions the subdivision is a fan, strips, or a single cell, with the same linear complexity. Every point admits a leading index i with a full-dimensional cell: take a nearby point avoiding finitely many equality lines and pass to a constant index subsequence. At any polynomial zero at least two terms are high within W. Noncollinear high terms handled as in prior proof, deleting only x coordinates within O(M2 W) of a vertex.

Suppose high terms all lie on a line and choose high competitor j!=i, defining nonnegative affine slack f=log|term_i|-log|term_j| on the leading cell C_i, with f<=W at our zero. Its gradient is a nonzero integer multiple of primitive direction g. If any edge of C_i is parallel to f=const, charge the support line through i in direction g to an actual edge incidence. There are O(R) such potentially active lines, including duplicates. If no such edge exists, the f<=W slab is compact and minimum of f is attained at a unique vertex: the minimum face cannot have an edge, and a zero-slope recession direction in a full-dimensional planar polyhedron would give a boundary edge parallel to f=const (a lineality case similarly gives parallel edges). If f were constant across C_i its nonzero gradient would contradict full dimension. Boundedness of f below on the closed polyhedron assures attainment. Every compact nonempty slab is bounded by the two boundary chains from the minimizing vertex to f=W and the cut segment f=W. Along each chain f increases monotonically (convex polygon); each edge is nonparallel to f=const by hypothesis. Its primitive integral tangent has x-component <=M2 because edge normal is a primitive difference of support indices, and the change of f per unit tangent is a nonzero integer. Therefore |delta x|<=M2 delta f on each edge. Summing gives x within M2 W of the minimizing vertex along either chain and on the cut segment and whole slab by convexity. This zero is already covered by vertex-neighborhood source deletions, not charged to a line. The only potentially exceptional collinear zeros thus lie on O(R) active support lines, with one common root analysis per line. Axial lines may simply be treated as in the preceding note.

## Weighted active-line count and fiber bound

For nonaxis primitive direction g, put D_g=min(M1/|g1|,M2/|g2|)>=1, the upper bound on any support-line polynomial degree. If D_g>=k, number of possible directions <=4R/k², and each such direction permits O(M1|g2|+M2|g1|+1)=O(R/k) intercepts. Thus number of active lines with D_g>=k is O(min(R,R²/k³)); also D_g<=M2. Summing levels (with a constant for fractional degree bounds) gives

    S2=sum_active D_g² <= O(min(R^(5/3), R M2²)),
    S1=sum_active D_g <= O(min(R^(4/3), R M2)).

The first estimates follow splitting at k=R^(1/3) in sum (2k+1)*min(R,R²/k³), and in the unweighted sum; alternate estimates just count O(R) lines and D_g<=M2. Prior root/logarithm argument costs O(1+X D_g(logX)^2/W) source coordinates per root and <=D_g roots per active line, giving O(S1+S2 X(logX)^2/W). In directions (1,0) and (0,1) there are at most O(R) roots, each fixes n or v respectively; target only (0,1). Noncollinear and inactive-collinear vertex-neighborhood cost O(R (1+M2 W/logX)) source. Choose effective numerical bound S*=min(R^(5/3),R M2²), not the actual S2, and

    W=sqrt(S* X/(R M2)) (logX)^3.

Then all block lengths floor(W/(C D_g(logX)^2)) tend uniformly to infinity and are <X. For the lower bound on block length, W/M2 >= min(R^(1/3)/M2^(3/2), 1/sqrt(M2))*sqrt(X)log³X, which tends polynomially to infinity under either parameter condition (in particular alpha<1/14, beta<1/6). Upper bound uses W=o(X) as all exponents small. Matveev separation and equal-t clone cost unchanged. Fiber source bound

    O(sqrt(R M2 S* X) polylog X)

dominates R+S1 (since M2,M1=o(X), and S1<=sqrt(O(R) S*) by Cauchy). Target O(R). Across O(R²) determinant cells source bound

    O(min(M1^(10/3) M2^(23/6), M1^3 M2^(9/2)) sqrt(X) polylog X).

Indeed sqrt(R M2 R^(5/3))*R² = R^(10/3) M2^(1/2); sqrt(R M2 R M2²)*R² = R³ M2^(3/2). The two exponents in X are 1/2+(10/3)beta+(43/6)alpha and 1/2+3 beta+(15/2)alpha, respectively. Target-axis induced source cost still O(R^4)=X^(4 beta+8 alpha+o(1)), whose exponent <1 under either condition in theorem (indeed <=2/3 under second, <=3/5 under first). Both exceptional counts are o(X/logX); dyadic summation proves assertion. Actual p² owner depth not needed or excluded uniformly; the theorem is solely a high-log-height screen for true-order or cross-family bounded-exponent primes.
