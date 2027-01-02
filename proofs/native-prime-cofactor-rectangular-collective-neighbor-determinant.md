# Rectangular prime/cofactor determinant: much smaller retained prime-neighbor mass near the square root

2 January 2027. New graph production using the actual C=(2^n+1)/p² and polynomial coordinates of the pair (p²,C). Unlike the earlier p−1 determinant this can need only a small fixed fraction of log p as retained smooth predecessor mass when p is near the square-root height. Counting uses the new cofactor-parameter graph census.

## 1. Statement

Fix integer J≥1 and finite menus of fixed nonzero integer offsets d (prime neighbors) and a (cofactor neighbors). At actual homogeneous native n∈(R,2R], p²|X+1, X=2^n, ord_p2=2n, let

    P=p², C=(X+1)/P, x=n log 2, y=log p≥δ R^(1−ρ), z=log C

with fixed δ>0, 0≤ρ<1. Thus 2y+z=x+O(1), C odd. Select retained positive divisors W_d|p−d, V_a|C−a on pairwise disjoint prime supports, using only nonzero neighbors. (Overlaps within either menu can be assigned to the strongest offset at O_menu(1) loss; across menus count each prime at most once.) Let

    U=rad(∏W_d∏V_a)≤R^γ, M_P=∑ log W_d, M_C=∑ log V_a.

Suppose the sector has strict gap for a fixed η>0:

    (J+1) M_P + J(J+1) M_C ≥ 2y + J² z + η R.          (1)

Then the distinct native prime rank count is

    R^[γ+(3+ρ)/4+o(1)].                               (2)

In particular at exponential heights γ<1/4 suffices for density zero on prime ranks. The same condition/count applies to ordinary exterior owners p>R (using the matching cofactor census and physical uniqueness).

The main new consequence is the near-root sector with M_C=0: only

    M_P > [2y+J² z]/(J+1) + η' R

is needed. If z/y is small, choose a large fixed J near sqrt(2y/z) to get required M_P of order sqrt(y z), much smaller than .75 log p from the previous predecessor determinant. In particular for each arbitrarily small fixed θ>0, one can choose fixed J and sufficiently small fixed ε>0 so that owners with z≤ε y, retained prime-neighbor mass at least θ y, and retained radical ≤R^γ (γ<1/4) are density zero at exponential heights. All remaining prime/cofactor factors can have arbitrary support. Relation production is genuinely using the actual cofactor, not an assumed profile.

## 2. Determinant coordinates and local bases

Take the integer monomial vector

    v=(P^i C^j)_(i=0,1; 0≤j≤J),   D=2(J+1).

Its logarithmic archimedean coordinate sum is (J+1)(2y+Jz). At 2 use the basis consisting of C^j for j=0,…,J, X C^(j−1) for j=1,…,J, and P. This is an integral unimodular transformation since X=PC−1 and the P-monomial terms PC^j for j≥1 have leading coefficient 1. It gains J x in the total 2-adic logarithmic valuation lower bound. Here C and P are odd.

At an assigned prime q≠2 dividing p−d, translate the P-coordinate: basis C^j and (P−d²) C^j, j=0,…,J, unimodular. Since p²−d² is divisible by p−d, this gains (J+1) log-valuation units per retained q. At an assigned q≠2 dividing C−a, use basis P^i(C−a)^j, i=0,1, j=0,…,J, unimodular triangular translation; this gains J(J+1) log-valuation units per retained q.

At 2 if also assigned a cofactor neighbor, a is odd (C odd and C−a even). Use the combined basis

    (C−a)^j       (0≤j≤J),
    X (C−a)^(j−1) (1≤j≤J),
    P(C−a)^J.

The first group spans the entire C-polynomial block triangularly. Modulo that block the second group has P-times-polynomials C(C−a)^(j−1) of degrees j, leading coefficients 1 and constant coefficients zero. The last has nonzero constant coefficient (−a)^J, a 2-adic unit. Hence the determinant of the change is ±a^J, a 2-unit. If m=v_2(C−a), the three groups gain respectively J(J+1)m/2, J n+J(J−1)m/2, and Jm. Combined gain exactly J n+J(J+1)m, as required. This is a genuine simultaneous base/cofactor-neighbor local bound.

At 2 if also assigned a prime neighbor, d is odd. Put h=C−1/d², a 2-adically integral rational polynomial in C. From d²h=X−(P−d²)C we get v_2(h)≥min(n,v_2(P−d²)). This is at least v_2(p−d) for all sufficiently large n, since p≤sqrt(2^n+1), hence log_2|p−d|≤n/2+O(1)<n, and the zero neighbor is excluded. Use the combined basis

    h^j            (0≤j≤J),
    X h^(j−1)      (1≤j≤J),
    P−d².

Again triangular over Z_2 with determinant ±1: after first group, P-block polys C h^(j−1) spanning positive degrees with zero constant (in C), plus constant P term from the last. For m=v_2(p−d) the gain is at least J n+(J²+1)m ≥ J n+(J+1)m. Thus the required simultaneous base/prime-neighbor bound holds; in fact the dyadic retained prime-neighbor weight can be strengthened to J²+1 if desired in (1).

At every omitted prime the original coordinates are integral, and every local system above consists of integral-at-q forms with q-unit determinant. Offsets fixed throughout.

The total logarithmic arch upper sum minus the available local valuation lower sum is therefore at most

    (J+1)(2y+Jz) − Jx −(J+1)M_P −J(J+1)M_C
         =2y+J² z−(J+1)M_P−J(J+1)M_C+O_J(1),

which is ≤−ηR+O(1) by (1). This is the desired determinant gap.

## 3. Uniform grid and resulting actual relation

For completeness a direct fixed-size determinant and grid suffice. Group n within O(εR) intervals and log p within O(εR) intervals, constant number for fixed ε>0 (all between 0 and O(R)). Then x,y,z differ by O(εR) in each block; in the local base forms keep the common minimum n, in each arch coordinate keep the common maximum log value. Fix U and assign each q to its one retained offset/type. Round the actual retained q log valuations downward on an absolute mesh εR/(1+ω(U)). Since each neighbor value has logarithmic height O(R) and the fixed menus have bounded size, the sum of log valuations is O(R). Thus the number of grid vectors is O_ε,menu(1)^ω(U) by stars-and-bars, and the downward loss in the weighted local sum is O_J(ε R). The total mesh/arch/base losses are <ηR/2 if ε small. In a fixed block and grid, if D physical vectors were independent their nonzero integral determinant's arch bound and local divisibility bounds, using all the above fixed unimodular systems, would contradict the product formula: determinant expansion at infinity costs at most log D!, and at nonarchimedean places the ultrametric determinant bound costs none. Thus all candidate vectors span a proper rational subspace. Assignments and grid factors R^o(1) per radical follow from ω(U)=O(log R/loglog R). Over radicals U≤R^γ this yields R^(γ+o(1)) subspaces.

Each gives a nontrivial relation

    A_0(C)+P B_0(C)=0,

degree ≤J in C, with A_0,B_0 integral polynomials. If B_0 vanishes at an actual C then both must vanish there, giving at most J fixed cofactors (including identically zero A_0 or B_0 cases interpreted directly). Each fixed positive integer C yields the polynomial X=C p²−1, uniformly O(1) actual p via the two-root integer-polynomial S-unit lemma from actual-squareowner-rational-graph-uniform-unit-resonance-0900.md (or use the cofactor graph as constant exception). Since native p fixes n, this branch is bounded. In all remaining cases substitute PC=X+1 to obtain

    X = −C A_0(C)/B_0(C) −1,

an actual rational graph in the cofactor of degree ≤J+1. Its coefficient height/support is unrestricted. Apply actual-squareowner-cofactor-rational-graph-census-0930.md, obtaining O(R^((3+ρ)/4)) native rows per relation. This proves (2).

As before, zero neighbor values C=a (fixed positive a) supply only uniformly many rows, p=d is irrelevant at large p. Retained divisors must be actually selected and support small; no such smooth mass is known for a generic high-index native p. The improvement is a genuine larger actual sector but not arbitrary squarefree infinitude.


## 4. Growing J gives sublinear retained smooth mass for subexponential cofactors

Fix 0<β<1, κ>0, γ≥0 with γ+2κ+β<1. At a native actual plus-one square owner on n∈(R,2R], assume log C≤R^β (thus y=x/2+o(R), high exponential owner), and retain disjoint prime-neighbor divisors W_d only in a fixed offset menu, with rad product≤R^γ. Take J=ceil(R^κ), and require

    M_P=∑ log W_d ≥ K R/J,

with fixed K>2 log 2 by a strict margin. The number of actual native rows is at most

    R^(γ+2κ+β+o(1)),                               (3)

hence density zero among prime ranks. This permits retained log mass of order R^(1−κ), a vanishing power fraction of log p, with the rest of prime predecessor/successor entirely unrestricted. It differs from the previous fixed fraction smooth sector.

Indeed J² log C=o(R) by the exponent condition. Trim retained mass to between K R/J and K R/J+log U (overshoot O(logR)) by removing individual prime factors. The same local bases in §2 work for growing J verbatim; they are exact q-unit transformations, including the prime-neighbor dyadic overlap. Their finite valuation gain is Jx+(J+1)M_P. Divide n into O(J) short blocks of length ≤ε R/J. No additional z band is needed since z≤R^β and J² z=o(R). In each block the summed arch upper bound (J+1)(2y_max+J z_max) differs from J x_min by at most 2R log2+O(εR)+o(R), using y≤x/2+O(1) and x_max−x_min≤ε R log2/J. This is strictly below the retained gain (J+1)M_P by a constant positive margin in R when ε small. For each U and assignment (cost menu_size^ω(U)), round retained q log valuations downward with mesh εR/[J(1+ω(U))]. The total rounded mass loss is O(εR/J), and the stars-and-bars grid count is constant^ω(U) because trimmed mass is O(R/J). Arch determinant factorial loss log(2J+2)!=O(J log J)=o(R). Thus the exact determinant contradiction still holds and produces at most R^(γ+κ+o(1)) proper rational subspaces as in §3. Their cofactor graphs X=f(C) have degree ≤J+1, growing but arbitrary coefficient heights.

For this application no growing-degree analytic theorem is necessary. For integer C in [1,exp(R^β)], discard at most O(J) integers within complex distance <1/2 of any zero or pole of f (each root/pole excludes at most one). Each discarded C gives at most one n. For all remaining C,C' the triangle inequality bounds each root-distance ratio between (1+2 exp(R^β))^−1 and 1+2 exp(R^β), so the logarithmic spread of |f(C)| is O(J R^β). Thus there are only O(J R^β) distinct integer power exponents (or better prime counts) per graph, regardless heights. Common-root coefficient-zero branches give at most J fixed integer cofactors, each with O(1) possible owners by the uniform integer-polynomial result. Combining R^(γ+κ+o) graphs with O(J R^β) rows yields (3). This is an actual owner condition and requires no coefficient/support bound for the produced relation.

## 5. General subpower or small-power J: analytic graph count option

Use instead the growing-degree cofactor graph census §5 of actual-squareowner-cofactor-rational-graph-census-0930.md. In the same setting log C≤R^β, J²R^β=o(R), trimmed prime-neighbor mass ≥K R/J, the determinant gives R^(γ+o(1)) subspaces for J=R^o(1), or R^(γ+κ+o) for J≤R^κ fixed κ<(1−β)/2. The analytic graph count for d=J+1 gives R^(3/4+o) in the subpower case, or O(R^(3/4+15κ/4)) when κ<1/3. Thus row exponents are γ+3/4+o, or γ+3/4+19κ/4+o. Take the minimum with (3). In particular for every β<1 and any fixed γ<1/4, choosing J=(log R)^K0 for any fixed K0>0 permits arbitrary rough residual beyond retained prime-neighbor mass only K R/(log R)^K0, and still gives relative-density-zero rows. This includes log C very close to R^1 (any fixed power deficit). More generally any chosen subpower J→∞ with J² log C=o(R) and the same trimmed retained mass works; the graph count remains R^(3/4+o). No generic owner is known to have even this much smooth prime-neighbor mass, but this is substantially larger than the earlier fixed-fraction retained predecessor sectors.
