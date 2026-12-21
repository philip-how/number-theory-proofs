# Sharp lower bounds for affine factorial perfect powers, including the cubic case

Let \(N_{\rm aff}(m)\) denote the minimum number of distinct affine factorials with positive integer slopes and nonnegative integer intercepts whose product is a perfect \(m\)-th power for all sufficiently large integer parameter values, as in [Yudin, Appendix A](https://arxiv.org/abs/2610.01899v1). This complements the [subexponential upper bounds](factorial-affine-power-small-banks.md).

**Theorem.** \(N_{\rm aff}(2)=4\), \(N_{\rm aff}(3)=15\), and \(N_{\rm aff}(m)\ge2m(m-1)\) for every \(m\ge3\). More strongly, as \(m\to\infty\),
\[
 N_{\rm aff}(m)\ge(\log 2-o(1))\frac{m^3}{\log m\,\log\log m}.
\] In particular the fifteen-factor cubic identity is optimal within the affine class. The theorem does not assert optimality among arbitrary non-affine parametrizations, and is separate from fixed-shift Erdős #1102. Independent AI mathematical audits passed; no human peer review or priority claim.

## 1. General reduction and lower bound

The [pointwise bounded-bank support bound](factorial-short-blocks-yudin-question-8-2.md) implies that each distinct slope group has count divisible by \(m\). Indeed, between consecutive distinct slopes the labels lying strictly between their factorial arguments have combined exponent equal to the total number of larger-slope factorials, constant on an interval of length comparable to the parameter \(t\). If any such count were not divisible by \(m\) the support would have size \(\gg t\) with fixed bank size and endpoint height \(O(t)\), a contradiction. The same argument below the smallest slope shows that the total count is divisible by \(m\), hence every group count is. Each nonempty group has at least \(m\) factors.

In each group remove its base factorial (the smallest intercept) raised to the group's count, which is itself an \(m\)-th power. The residual is a product of linear factors \(\alpha t+k\). Every distinct rational root must appear with total exponent divisible by \(m\): choose a prime excluding the finitely many slope factors and numerators of pairwise root differences, and choose \(t\bmod q^2\) to give valuation exactly one at that single root and zero at all others. There are arbitrarily large such \(t\). In the scaled root coordinate \(k/\alpha\) (the negative of the actual polynomial root), the residues at successive grid coordinates within a slope group decrease by one at each selected intercept. The first nonzero coordinate of a group has residue \(-1\) modulo \(m\). At the globally first coordinate \(x\) at least \(m\) distinct slope groups must therefore begin.

For \(m\ge3\), choose the unique largest slope \(\alpha\) among these starting groups. Its next grid point \(y=x+1/\alpha\) has weight \(-1\) or \(-2\) modulo \(m\), hence nonzero: at most one further factorial is removed there, and the group has at least \(m\) factors. None of the other groups starting at \(x\) can contribute before or at \(y\). If some new group starts strictly between \(x\) and \(y\), at the first such coordinate at least \(m\) more groups must begin. Otherwise cancellation at \(y\) requires at least \(m-2\) new groups beginning there. In both cases the total count of groups is at least \(2m-2\). This proves \(N\ge2m(m-1)\).

For \(m=2\), the first-coordinate argument alone gives at least two groups of at least two factors. The four-factor construction
\[
 (4t)!(4t-1)!\,t!\,(t-1)!
\]
has square part from repeated base factorials and remaining factors \(4t\cdot t=4t^2\). Replace \(t\) by \(t+1\) for nonnegative offsets. Thus \(N_{\rm aff}(2)=4\).

## Early-root counting: a first almost-cubic lower bound

We improve the quadratic lower estimate in §1 using the fact that each slope is unique among its groups. List the *active* root coordinates (coordinates with at least one nonzero group contribution) in increasing order as \(x_1<x_2<\cdots\). Every group starts with at least \(m-1\) consecutive active grid points: the residue is minus the number of selected offsets already passed, and that number starts at 1 and increases by at most 1 per grid step. In particular there are at least \(m-1\) active coordinates.

Fix \(j\le m-1\). Consider an older group (one whose first active coordinate \(x_i\) has \(i<j\)) contributing at \(x_j\). Let \(s>0\) be its grid step and \(k\ge1\) the number of steps from its start to \(x_j\). Then \(k\le j-i\), because otherwise its first \(m-1\) consecutive active points would already have preceded \(x_j\), or at least \(j-i+1\) such earlier grid points would have occurred between \(x_i\) and \(x_j\). Thus it has not passed any zero-weight grid point: its residue is \(-d\) with \(1\le d\le k+1\). The distance set \(D=\{x_j-x_i:i<j\}\) of size \(n_0=j-1\) contains \(s,2s,\ldots,ks\). For each \(s\in D\), let \(L_s\) be the greatest integer such that \(s,2s,\ldots,L_s s\in D\). Each old slope has a distinct step globally, so the total old deficit at this event satisfies
\[
 B_j\le\sum_{s\in D}(L_s+1).
 \tag{6}
\]

Every \(s\) has a prime-multiplication edge to \(qs\in D\) for each prime \(q\le L_s\). Such edges are distinct as \((s,q)\) varies: they are oriented from smaller to larger. Since root coordinates and their differences are rational, factor the positive rationals in \(D\) into prime valuations and view them as a finite subset of an integer lattice. Prime-multiplication edges are unit coordinate edges in this lattice. A set of \(n_0\) lattice points has at most \(n_0\log_2(n_0)/2\) unit coordinate edges, independently of the dimension. To see this, induct on the number of points, splitting a varying coordinate at an integer threshold into sets of sizes \(a,b>0\). Cross-boundary unit edges are a matching, hence number at most \(\min(a,b)\). Then the desired bound follows from
\[
 \tfrac12(a\log_2 a+b\log_2 b)+\min(a,b)
 \le \tfrac12(a+b)\log_2(a+b),
\]
which is binary entropy concavity (the entropy at proportion \(u\le1/2\) is at least \(2u\)). This also covers points in separate lattice components.

Consequently \(\sum_{s\in D}\pi(L_s)\le(n_0/2)\log_2 n_0\). Because \(1\le L_s\le n_0\), the prime number theorem gives
\[
 \sum_{s\in D}(L_s+1)
 \le \left(\frac{1}{2\log 2}+o(1)\right)n_0(\log n_0)^2.
 \tag{7}
\]
For precision, given any fixed tolerance \(\eta>0\), above a fixed threshold \(L_s\le(1+\eta)\pi(L_s)\log n_0\) by the PNT, while the smaller \(L_s\) contribute \(O_\eta(n_0)\). Let \(\eta\downarrow0\).

Each new group starting at \(x_j\) has deficit 1. If \(0<B_j<m\), cancellation modulo \(m\) therefore requires at least \(m-B_j\) new groups. If \(B_j=0\), the event contains a new group and requires at least \(m\). Choose fixed \(0<\zeta<2\log 2\) and use the first
\[
 J=\left\lfloor(2\log 2-\zeta)\frac{m}{(\log m)^2}\right\rfloor
\]
events. By (7), \(B_j<m\) for all these events once \(m\) is large (the bounded small \(j\) cases are immediate). Since groups starting at different roots are distinct, their total count \(g\) satisfies
\[
 g\ge mJ-\sum_{j=1}^{J}B_j
 \ge
 \left(2\log2-\zeta-\frac{(2\log2-\zeta)^2}{4\log2}-o(1)\right)
 \frac{m^2}{(\log m)^2}.
\]
Here \(\sum_{j\le J}j(\log j)^2\sim J^2(\log J)^2/2\). Let \(\zeta\downarrow0\); each group contains at least \(m\) distinct factorials, giving \(N_{\rm aff}(m)\ge(\log2-o(1))m^3/(\log m)^2\). This argument uses only the root reduction, positivity of steps, elementary lattice-edge counting and the PNT.

### Sharpening the distance-set estimate by multiplicative compression

The last logarithm can be improved. For any finite set \(D\) of \(n_0\) positive rationals, with \(L_s=\max\{k:s,2s,\ldots,ks\in D\}\), we claim
\[
 \sum_{s\in D}(L_s+1)\le
 \left(\frac1{\log4}+o(1)\right)n_0\log n_0\log\log n_0.
 \tag{8}
\]
We prove this by compression on the lattice of prime exponents, followed by a weighted edge count. The dimensions include every prime at most the maximum of \(n_0\) and the primes occurring in the rational set; this is finite. Every \(L_s\le n_0\), and it suffices to increase all the intersection counts
\[
 A_b(D)=\{s:s,2s,\ldots,bs\in D\},\quad 1\le b\le n_0
\]
simultaneously without increasing \(|D|\), since \(\sum_s L_s=\sum_b |A_b(D)|\).

**Coordinate compression.** For a fixed prime coordinate \(p\), replace each nonempty fiber (other exponents fixed) of size \(f\) by \(\{0,\ldots,f-1\}\). In counting \(A_b\) at fixed outside coordinates, group the multipliers \(m\le b\) by their \(p\)-free part. For each outside part, possible added \(p\)-exponents form the interval \([0,R]\) for some \(R\ge0\). A starting coordinate must translate this interval into the corresponding target fiber. Its number of choices is at most \(\max(f-R,0)\): for each maximal consecutive run of length \(a\), the number is \(\max(a-R,0)\), and the sum over runs is at most \(\max(f-R,0)\). The compressed target attains the bound with an initial interval of permissible starts. The intersection of such initial intervals realizes the minimum of the separate upper bounds, so no intersection count decreases. Compressions in successive coordinates preserve previous downward closures by inclusion of fibers; the resulting set is a divisor-closed set of nonnegative exponent vectors.

**Borel compression.** For two prime coordinates \(i<j\) ordered by increasing actual primes \(p_i<p_j\), hold all other coordinates and the total degree \(S\) in the two coordinates fixed. The fiber \(F\subset\{0,\ldots,S\}\) records the exponent of \(p_i\). Replace it by the upper interval \([S-|F|+1,S]\). For fixed other exponents of a multiplier and fixed total added degree \(\ell\) in the two coordinates, the permissible added \(p_i\)-exponents form a suffix \([b_{\min},\ell]\), because \(p_i^b p_j^{\ell-b}\) decreases as \(b\) increases. The same run argument bounds the number of possible starts \(x\in[0,S]\) by \(\min(S+1,\max(|F'|-(\ell-b_{\min}),0))\) for target fiber \(F'\). With the upper compression at degree \(S+\ell\), these starts form an upper interval ending at \(S\) of exactly that length. Hence their intersection attains the minimum of separate bounds. This compression too never decreases any \(|A_b|\).

It preserves downward closure. In the original downset the lower shadow of a degree-\(S\) fiber \(F\) has size at least \(\min(|F|,S)\): if \(F\ne[0,S]\), choose a missing index \(x\), and inject the occupied indices below \(x\) unchanged and those above \(x\) decreased by one into the lower-degree fiber, by removing respectively an available \(p_j\) or \(p_i\); if \(F=[0,S]\) the lower fiber contains \([0,S-1]\). This size bound implies the corresponding compressed lower-degree fiber contains the entire lower shadow of the compressed upper-degree fiber. Downward closure in other coordinates follows from the original fiber inclusion and compressed length monotonicity.

Any nontrivial pair compression strictly decreases the nonnegative integer potential \(\sum_{v\in D}\sum_i i\,v_i\): the total pair degree stays fixed and the sum of exponents in the smaller index strictly increases. Thus repeating all nonstable pair compressions terminates. The final divisor-closed set is strongly stable: replacing one copy of a variable \(p_j\) by any \(p_i\) for \(i<j\) preserves membership.

**Weighted edge count.** In this compressed set the upward unit-neighbor coordinates at a point \(v\) form an initial interval of indices \(1,\ldots,d_v\). In particular \(\pi(L_v)\le d_v\). By the PNT and Stirling's formula, for any fixed \(\eta>0\) and sufficiently large \(L_v\),
\[
 L_v+1\le(1+\eta)\sum_{i\le d_v}\log(i+1).
\]
Bounded \(L_v\)'s contribute only \(O_\eta(n_0)\). Charge each directed edge \(v\to v+e_i\) of weight \(\log(i+1)\) to its endpoint \(w\). If \(w\) has \(r_0\) distinct occupied coordinates \(i_1<\cdots<i_{r_0}\), its incoming weight is \(\sum_{j\le r_0}\log(i_j+1)\). Downward closure lets us keep one copy of each occupied variable. Strong stability allows each copy to be replaced independently by any index up to its original index. At least \(\prod_j i_j/r_0!\) distinct resulting monomials occur, since a target multiset has at most \(r_0!\) labeled listings. Therefore
\[
 \sum_{j\le r_0}\log(i_j+1)
 \le \log n_0+\log(r_0!)+r_0\log2 .
\]
Moreover \(i_j\ge j\), so the set contains all monomials indexed by nondecreasing sequences \(1\le k_1\le\cdots\le k_{r_0}\) with \(k_j\le j\). The standard ballot count of these sequences is the Catalan number \(\frac{1}{r_0+1}\binom{2r_0}{r_0}\), whose logarithm is \(r_0\log4-O(\log(r_0+2))\). Consequently
\[
 r_0\le\frac{\log n_0}{\log4}+O(\log\log(n_0+3)),
\]
and the incoming weight is at most \((1/\log4+o(1))\log n_0\log\log n_0\), uniformly over endpoints. Summing and letting \(\eta\to0\) proves (8) for the compressed set and therefore for the original set by the intersection-count inequalities.

Apply (8) to the distance sets in (6) with \(n_0=j-1\). Taking the first \(J=\lfloor(\log4-\zeta)m/(\log m\log\log m)\rfloor\) events, for fixed \(0<\zeta<\log4\), ensures \(B_j<m\) at each. As before the number of groups is at least \(mJ-\sum B_j\), now with
\(\sum_{j\le J}j\log j\log\log j\sim J^2\log J\log\log J/2\).
Letting \(\zeta\downarrow0\) gives \(g\ge(\log2-o(1))m^2/(\log m\log\log m)\); multiply by \(m\) to obtain the strengthened bound claimed in the theorem. This compression argument is purely on finite sets of positive rationals and does not assume the root gaps follow any distribution.

## 2. Excluding twelve factors for cubes

By §1, the number N of factorials is divisible by 3 and each distinct residual linear root has total multiplicity divisible by 3. The leading constant of the residual product must also be a cube: after grouping roots all other factors are cubes in Q(t), so evaluation at one sufficiently large integer t shows that constant is a rational cube. Equivalently take common L multiple of slopes, scale root coordinates to j=kL/a; slope step d=L/a, every root coordinate in its group divisible by d. The leading constant is cube iff product d_i^{E_i} cube, E_i sum of exponents of that group's roots. The L-power disappears since sum E_i divisible by3.

For any group starting at its first root, exponent residue is −1≡2, because exactly one smallest factorial has been removed from the count of contributing factorials. At global smallest root, all contributions 2, so at least 3 distinct slopes start there. Hence at least 9 factors. If only 3 slope groups, then at second earliest root of the uniquely largest slope among starts (smallest step), its contribution is 1 or2, and no other group can yet contribute (all start same point, next root later). Contradiction. Thus at least 4 slope groups, and N≥12. To exclude N=12, there are exactly 4 groups, each of 3 factorials.

Each triple's active residue profile is a grid of at least 2 consecutive points with weight 2 on an initial nonempty segment and 1 on a final nonempty segment. At smallest root exactly 3 starts (4 impossible). Translate this root to 0 and name their distinct positive integer steps a<b<c. Name the fourth step d. Earliest positive root among the 3 grids is a. The fourth grid cannot start before a (its first root would be alone), or after a (at a only the a-grid contributes), so it starts precisely at a. Then a-grid switches to weight1 at its second root a. Denote grids respectively A,B,C,D. Similarly at largest root z exactly 3 grids end. Let e=min step among the 3 ending grids. The unique exceptional nonending grid must end at z−e, and the ending e-grid must have its final weight1 segment of length exactly1. This follows by reflection of the argument at the smallest root (reflect and negate residues, then each group is again initial2, final1). Any point with exactly one grid is impossible; two grids require opposite weights; three grids all same weight.

### Classify all four-grid patterns 
First assume d does not divide a.
A cannot end at a: then z=a+min(b,c,d). If min=b, z=a+b not divisible by b. If min=d<b, z=a+d<2b and both B,C with steps b<c would have to divide z, impossible because only z itself can be a multiple of either in (b,2b). Thus A includes 2a. At 2a, D cannot overlap (d∤a), hence b or c must be 2a.

If c=2a and a<b<2a, the root b must overlap D, not A or C. D's next root after a must be exactly b (otherwise earlier point unshared), so d=b−a<a. D cannot end at b: this would be exceptional end, giving z=b+a not divisible b (B ends z). If b were common end, A,C would have to end there too, impossible; or B ends there at its second root while at most 2 end there. Thus D includes a+2d. If d<a/2, it lies between b and2a, unshared. Since d∤a, d≠a/2. If d>a/2, it lies between2a and3a, before B next2b>3a and C next4a, and not A, hence unshared. Contradiction.

So b=2a. If d<a, D next a+d in (a,2a) unshared; d≠a, so d>a. If A ends2a, necessarily the exceptional end because C and D miss 2a, so at most two grids have that end. Thus z=2a+min(b,d). If min=d<b, z not divisible by b. Hence z=4a, C step c>2a dividing4a gives c=4a. D ends4a, so d divides3a, d>2a, forcing d=3a. This is pattern (1,2,4,3) scaled by a.

Otherwise A includes3a, which D cannot cover because d>a and d≠2a, nor B. Therefore c=3a. D's next root a+d cannot lie strictly in (2a,3a),(3a,4a),(4a,5a) because none of A,B,C have roots there. Since d distinct from a,2a,3a and d>a, obtain d≥4a. A cannot end at3a: largest end z=3a+min(b,c,d)=5a not divisible b; A is indeed exceptional if ending 3a, since B and D miss 3a and thus at most two grids can end there. Thus A includes4a. If it includes5a, the lone other possible grid D must hit there, d=4a. At5a A weight1 requires D weight2, hence D continues to at least9a. A's end then ≥7a even if exceptional, since ending-min among B,C,D is 2a, and z≥9a. But root7a is unshared (not divisible 2a,3a, nor 1 mod4a). Contradiction. Thus A ends4a, necessarily exceptional, z=6a. D step d≥4a divides5a, hence d=5a. This is pattern (1,2,3,5).

Now d|a, so d<a. If D belongs to ending triple, reflect and negate residues: new minimum start step is d, and exceptional-start step>d, cannot divide d. Reduced to previous case. If D is exceptional end, its end z−a is a multiple of a (A,B,C end z divisible a), and D starts a. As all D points before2a must coincide B/C first positive roots (only two available), and D must continue to at least2a, if d<a/3 the three points a+d,a+2d,a+3d in (a,2a) impossible. Thus d=a/2 or a/3.
If d=a/3, the two points force B=4a/3,C=5a/3. At2a A1 forces D2, so D continues; next7a/3 unshared. (A necessarily active to 2a since A ends z≥3a.) Contradiction.
If d=a/2, first point 3a/2 forces one of B,C to have that step. If D ends2a, z=3a; B,C distinct >a divide3a, forcing B=3a/2,C=3a, then at2a A1+D1 nonzero. Otherwise D extends to≥3a. At5a/2 it needs the other B/C, forcing B=3a/2,C=5a/2. At3a all of A,B,D active (A,B end z≥4a), weights must all1; next7a/2 unshared, so D ends3a, z=4a not divisible B. Contradiction.

### Constant obstruction for the only two root patterns and their reflections
Pattern (1,2,4,3) has start roots (0,0,0,1), global z=4, A ends2. Unique weight block lengths (initial2 count,final1 count) are A=(1,2),B=(2,1),C=(1,1),D=(1,1), forced by pair overlaps. Total exponents E=(4,5,3,3). Product step^E has 2-adic exponent 5+2·3=11 not divisible by3.
Pattern (1,2,3,5) has z=6, A ends4. Block lengths A=(1,4),B=(3,1),C=(2,1),D=(1,1). E=(6,7,5,3), step product has 2-adic exponent7 not divisible3. All common step scaling factors multiply denominator by a^{sum E}, a cube. Reflecting and negating residues gives E'≡−E mod3, preserves constant impossibility. Hence no valid N=12 affine factorial cube. Combined with N divisible3 and lower bound 12, N≥15, sharp via the explicit construction below.


## 3. Optimal construction with fifteen factors

Take common scale \(L=72\) and the five pairs \((d,x)\) given by \((12,0),(8,0),(4,8),(9,0),(3,9)\). For each set \(a=(Lt+x)/d\) and include \((a-1)!,a!,(a+1)!\). Their slopes \(6,9,18,8,24\) are distinct, and within each group the offsets differ. Shift \(t\mapsto t+1\) to ensure all offsets nonnegative. Each triple contributes \(((a-1)!)^3 (Lt+x)^2(Lt+x+d)/d^3\). The five directed intervals form the three paths \(0\to12,\ 0\to8\to12,\ 0\to9\to12\). Their linear-factor exponents are six at 0 and three at each of 8, 9 and 12; the denominators are cubes. Thus the product is an integer cube for every sufficiently large integer \(t\). Since \(N\) is divisible by 3 and 12 is impossible, \(N_{\rm aff}(3)=15\).
