# Semialgebraic area obstruction to actual factorial owner coverage

2 January 2027. AI-assisted research note, internally checked but not independently peer-reviewed. Extends the algebraic-tube obstruction to general low-complexity real semialgebraic regions of small area, with arbitrary changing coefficients, widths, signs, and branches. This is a structured cardinality result, not an unrestricted squareowner theorem.

## Theorem

Fix a finite menu of nonzero signed integer shifts C, a constant C_0>1 and a fixed 0<beta<1/4. Let X be large and B=X^beta. In the rectangle

    [X,2X] × [X,2 C_0 X]

let R=R_X be any set specified by a finite Boolean combination of sign conditions on real polynomials P_i(T,U) whose total sum of degrees is at most an integer d with 1<=d<=log X. Coefficients may vary arbitrarily with X; signs include zero, strict or weak inequalities. Constant and identically zero polynomials may be simplified as constant predicates. Let A be the planar (Lebesgue) area of R.

Let M denote the number of distinct original physical rows n∈[X,2X] admitting an actual exterior prime divisor p of some n!+c, c∈C, with n<p<=C_0 n and (n,p)∈R. This also bounds coverage by squareowners or owners at any prescribed positive depths. Then uniformly

    M <<_(C,C_0,beta) (d² B+dX)/log X + X/log X
                     + (1+(A+dXB)/log X)^(4/5).                         (1)

In particular if d=o(log X) and A=o(X^(5/4) log X), then M=o(X). Thus dense coverage by actual owners is impossible within a moving low-complexity semialgebraic region of subcritical area, even if the region has variable width, disconnected components, or switches branches arbitrarily. Unlike a bound on a prescribed p(n), this allows ALL actual contacts in the region.

## 1. Actual aggregate window estimate

Use the aggregate factorial window estimate from [the total variation obstruction](factorial-owner-total-variation-obstruction.md): given primes in [X,A_0 X] with fixed A_0, give each prime any finite collection of physical integer row windows within n<p. Let K be the total number of windows, S the sum of their spans (singleton span zero), and N the number of distinct actual contacts p|n!+c with c in the fixed menu in their union. Then, for every integer 1<=H<X,

    N <=2K + O_(C,A_0)(X/log X) + 2S/H
                      + O_(C,A_0)(H^4 log(2H)/log X).                    (2)

Only ordinary divisibility is needed to bound a subset of any larger depths. The proof assigns each covered contact to one window and charges short adjacent triples to actual resultants, so overlapping windows do not multiply N. We use the established estimate with A_0=2C_0.

## 2. Partition by vertical bins and count projection components

Let P be the squarefree product of the distinct real irreducible factors of all nonconstant nonzero polynomials P_i. Its total degree <=d. Every boundary or sign change of R away from the rectangle edges lies in P=0. Separate its vertical factors (depending only on T); their real zero coordinates have at most d distinct values. Let Q(T,U) be the product of all its remaining factors, or 1 if empty. The polynomial Q is squarefree and has no nonconstant factor involving T alone, so Q and Q_U have no common factor over R or C. Indeed each irreducible factor involving U has nonzero U derivative in characteristic zero; product rule excludes repeated factors. The squarefree real polynomial remains squarefree over C, and any complex vertical factor would yield a real vertical factor after conjugation. Consequently the distinct affine common zeros Q=Q_U=0 total at most d(d-1) by Bézout (zero if Q constant). We only use real points in the rectangle.

Partition the vertical interval [X,2C_0 X] into half-open bins I of length B, allowing a truncated final bin with its upper endpoint included. The number of bins is O_C0(1+X/B). For each I define its horizontal projection

    E_I={ x∈[X,2X] : exists y∈I with (x,y)∈R }.

We claim the sum over bins of their numbers of connected components (intervals or isolated points) is O_C0(d²+dX/B). To prove this, list potential event x-values for a bin I:
- the two horizontal rectangle endpoints and every real zero of the vertical factors (at most d);
- the x-coordinates of all points Q=Q_U=0 with y in the closure of I;
- for each of its two vertical values y=t defining an edge, the real x-roots of Q_t(T,t), where Q_t=Q/(U-t) if that factor is present, and Q_t=Q otherwise. This polynomial in T is nonzero since Q is squarefree and any identically vanishing evaluation at y=t would give the horizontal factor U-t. There are at most d such roots per edge. If Q is constant these lists are empty except endpoints and vertical factors.

Away from these finite events, membership in E_I is locally constant. Here is a direct justification. At a non-event x_0 all roots in the closed bin of Q(x_0,U) are simple (Q_U nonzero), and Q(x_0,U) is not identically zero since it has no vertical factor. By implicit function theorem they move continuously as distinct real root graphs in a sufficiently small neighborhood of x_0. There are no other roots newly appearing in the compact bin: outside small disjoint neighborhoods of the existing roots, continuity and the positive minimum of |Q(x_0,U)| prevent zeros. At either bin edge there is no root unless the persistent factor U-t occurs; in that case Q_t(x_0,t)≠0 and the unique root there remains exactly t. Thus no root enters or exits the bin, and half-open edge membership is unchanged. Ordered roots partition the vertical slice into root points and open intervals between roots or edges. At ordinary segment interiors no polynomial vanishes, and choosing a continuous representative point shows each sign pattern stays fixed locally. On a simple root graph exactly one irreducible factor of Q vanishes and all others are nonzero; which factor vanishes persists locally by continuity and implicit function theorem (it is the unique root of that factor near the point). Thus along each root graph the zero/nonzero signs of the original P_i also stay fixed, including their multiplicities. Vertical factors remain nonzero near x_0. The Boolean predicates therefore have the same truth values for corresponding vertical cells and root points in a small neighborhood. Nonemptiness of the slice inside the bin is unchanged. This establishes local constancy.

It follows that E_I is a finite union of intervals and points, with O(1+number of listed events) components. Arbitrary open/closed endpoints affect only this constant bound. Summing over bins, edge-root events contribute O(d(1+X/B)), as do vertical factors and rectangle endpoints. Each common zero Q=Q_U in the rectangle contributes to at most two adjacent closed bins. Their total event count is O(d²) by Bézout. Thus

    sum_I #components(E_I) << d² + dX/B.                                 (3)

No coefficient height, rationality, generic-position, or fixed curve assumption is needed.

## 3. Sum of projection lengths from area

For almost every x (excluding the finitely many vertical-factor zeros), the vertical section R_x is a union of O(d+1) intervals or points within [X,2C_0 X]. Indeed the distinct roots of P(x,U) partition the line into at most d singleton points and d+1 open intervals, and the defining signs are constant on each open interval. Any interval of length ell intersects at most 2+ell/B of these half-open bins, and a singleton intersects at most one. Consequently

    # { I : x ∈ E_I } <= length(R_x)/B + O(d).

Integration over x and Fubini yields

    sum_I length(E_I) <= A/B + O(dX).                                   (4)

Measurability is immediate for R (Boolean combinations of continuous polynomial signs) and for E_I, which are finite unions of intervals and points by Section 2. Exceptional vertical x-values form a null set and do not affect (4); their possible actual integer contacts are retained in the component count (3).

## 4. Turn the projections into actual prime windows

For each component interval or point of E_I, take the interval of integer source rows it contains, omitting if there are none. Its span is no larger than the component's continuous length; singletons have span zero. Assign this row window to every prime p in I, and intersect the window with [0,p-1] to preserve the actual physical exterior condition. Omit empty intersections. The uniform Brun-Titchmarsh prime interval bound gives at most O_beta(B/log X) primes per bin (a truncated bin can be enlarged to full width B). Thus by (3) and (4), the resulting prime window family has

    K << (d²B+dX)/log X,
    S << (A+dXB)/log X.                                                    (5)

Every genuine actual contact (n,p) in R is covered by a resulting window: take the bin containing p and the projection component containing n. Count N distinct contacts in the union; M distinct physical rows is at most N, even if some row has several owners.

In (2) take H=floor((1+S)^(1/5)) with minimum 1. Since A=O_C0(X²) and d<=log X, (5) gives H<X for large X; log(2H)=O(log X), and both the long-gap and resultant terms are O((1+S)^(4/5)). Insert (5) to obtain (1). If d=o(log X), the dX/log X term is o(X), and d²B/log X is o(X) since beta<1/4. Under A=o(X^(5/4)log X), S=o(X^(5/4)) (also dXB/log X<=X^(1+beta)=o(X^(5/4))), so the last term is o(X). This proves the asserted structured coverage obstruction.

## Scope

The result only excludes coverage within specified low-complexity regions of sufficiently small area; arbitrary owner points scattered throughout the rectangle remain possible. It is a cardinality/geometry result built from the checked actual window bound, not a proof that any fixed factorial shift is infinitely often squarefree.


---

# High-height semialgebraic vertical-projection obstruction for actual factorial owners

Different from the linear-height triple-resultant area bound: at sufficiently high prime height, the elementary actual gap-size lower bound itself sharply limits contacts in each assigned window. The occupied vertical projection length, not the potentially enormous total height range, controls the prime-window count. No unrestricted squareowner exclusion.

## Statement

Fix a finite menu C of nonzero signed integer shifts. Let X be large, P>=X and Q>=P finite; the upper height Q may be arbitrarily large. Let R be any Boolean semialgebraic subset of [X,2X]×[P,Q], defined by sign predicates of real polynomials with sum of degrees at most d>=1 (arbitrary moving real coefficients, constant predicates simplified). Write A for its planar area, and V for the total Lebesgue length of its vertical projection

    Pi_U(R)={y∈[P,Q]: exists x∈[X,2X] with (x,y)∈R}.

Fix an integer depth r>=1. Let M count distinct physical original rows n∈[X,2X] admitting an actual exterior prime owner p with (n,p)∈R, n<p, and p^r|n!+c for some c∈C. For any real bin width B>=3,

    M <<_C (d³ B+dV)/log B
                  + ((A+dXB)/log B) * log(2X)/(r log P).             (1)

The implicit constant may be made independent of Q and all polynomial coefficient heights. It is uniform in r>=1 for sufficiently large X (depending only on the fixed menu). In particular, suppose P>=exp(X^delta) for fixed delta>0, choose B=X^beta with 0<beta<min(1,delta), and suppose d=o(log X), V=O(X), and A=o(X r log P). Then M=o(X). It permits disconnected occupied height bands at arbitrarily separated high heights. For bounded degree and V=O(X), the explicit first term is O(X/log X), and the area term scales as A/(r log P) under fixed polynomial bin width. More generally the displayed quantitative conditions (rather than this sufficient specialization) can be used.

## Proof

1. Semialgebraic projection decomposition. Use the elementary component-count argument in the semialgebraic area coverage theorem (Sections 2–3 above). It expresses any horizontal projection of the intersection of R with a closed or half-open y-bin as a finite union of intervals and isolated points. Their possible endpoints lie among rectangle endpoints, vertical-factor roots, real critical points of Q_0=partial_U Q_0=0 within the bin (Q_0 is the squarefree product of boundary factors with vertical ones removed), and nonpersistent horizontal edge intersections. There are at most O(d²) critical points globally by Bézout, each counted at most twice across adjacent bins; vertical and edge events O(d) per bin. The argument handles strict/open/closed signs and coincident horizontal boundary factors by local root and sign stability. It is uniform in the rectangle dimensions. With the axes swapped and one bin comprising the entire horizontal interval [X,2X], the vertical projection Pi_U(R) has O(d²) connected components, each an interval or point. Therefore if we partition the y-axis into width-B half-open bins (truncate at boundaries and include final upper endpoint), the number J of bins actually meeting Pi_U(R) is

    J << V/B+d².

This counts singleton components even if their total length is zero and avoids any dependence on the enclosing span Q-P.

2. Build actual prime windows. For every occupied y-bin I let E_I={x: exists y∈I,(x,y)∈R}. The endpoint counting above gives a total of O(d²+dJ)=O(d³+dV/B) connected components across occupied bins. Each component yields its containing physical integer row interval (omit if empty, singleton span zero); assign it to every prime p in I, and intersect with the exterior constraint [0,p-1]. The uniform Brun-Titchmarsh bound for prime counts in intervals of length B is O(B/log B), including a truncated bin by enlargement. Hence the prime-window total K is

    K << (d³B+dV)/log B.

For almost every fixed x, the y-slice R_x is a union of O(d+1) intervals/points, because roots of the product of boundary polynomials partition its y-line into <=d roots and <=d+1 open intervals. Thus the number of bins hit by R_x is at most length(R_x)/B+O(d). Integrating in x gives total projection lengths <=A/B+O(dX), regardless of Q. Components' discrete integer spans do not exceed their lengths, and exterior clipping only shrinks them. The sum S of the prime-window spans is therefore

    S << (A+dXB)/log B.

This counts all genuine actual contacts in R using the constructed windows; overlaps may be assigned once.

3. High-height actual contact gaps. Fix one prime p>=P and any two consecutive distinct contacts n,n+h in a given physical row window, with menu shifts c,d (not necessarily equal) and common lower depth r. Since p>n and p does not divide n!, the two contacts imply

    p^r | c product_(i=1)^h(n+i)-d.

For n∈[X,2X] and sufficiently large X (depending only on the finite menu), this integer is nonzero for every positive h with n+h<=2X, because the product magnitude exceeds every fixed ratio |d/c|. Its absolute value is at most C_1 (2X)^h for a fixed C_1. Therefore

    h >= (r log p-log C_1)/log(2X) >= (r log P)/(2 log(2X))

for large X, uniformly r>=1. The total of successive gaps within a row window is at most its span. Thus a window of span S_i contains at most 1+2 S_i log(2X)/(r log P) such contacts, even when menu labels vary. Multiple labels on the same physical row and prime are counted only once. Summing over all constructed prime windows bounds the number of distinct actual contacts in R (and hence the number M of distinct covered rows) by

    K+2S log(2X)/(r log P).

Insert K and S to get (1). The sufficient conditions follow immediately when log B=beta log X and log P>=X^delta; d³B/log X=o(X), dV/log X=o(X), A/(r log P)=o(X), and dXB/(r log P)=o(X) since beta<delta and d=o(log X).

## Scope

The condition on occupied vertical projection permits many separated bands but not an arbitrary graph with huge vertical variation. It excludes dense actual coverage inside the stated small-area/small-projection geometries at high height. Arbitrary owner primes spread across a huge projection remain uncontrolled. This does not prove that any fixed factorial shift is squarefree infinitely often.
