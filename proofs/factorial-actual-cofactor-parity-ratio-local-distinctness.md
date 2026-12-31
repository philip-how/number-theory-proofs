# Density-one local distinctness of actual factorial cofactor squareclasses

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

This is a direct corollary of the existing stronger moving-shift Burgess packing and the elementary exact transfer congruence. It applies to actual cofactors after removing any even powers at any prime height, with no restriction on singleton or additional repeated factors. It does not prove that an individual square owner is absent.

Fix K≥0 and 0<η<2; put L=log X, l=log log X, and H=floor((2−η)L/l). There is δ=δ(η)>0 such that, for all but O_{K,η}(X^{1−δ}) starting rows t∈[X,2X], the following holds simultaneously for every pair of labels (n,c),(m,d) in t≤n≤m≤t+H, 0<|c|,|d|≤(3X)^K:

If the normalized shifts c/n! and d/m! are unequal, then the parity kernels sf(n!+c) and sf(m!+d) are different. In particular, for any fixed nonzero shift c (or bounded fixed menu), and distinct physical rows in such a good window, if p²|n!+c and q²|m!+c are actual exterior square owners, then

    ((m!+c)/q²) / ((n!+c)/p²)

is not a square in Q. Both p,q may have arbitrary heights; there may be arbitrary further repeated prime factors in either cofactor. More generally remove any square divisor on each side, or none, with the same conclusion. This includes repeated prime ownership, but does not assert there is any pair of square owners in the window.

An earlier-row version requires only n to be good and 0≤m−n≤H. The full-window form simply ensures all its possible earlier rows are good.

## Existing counting input, with explicit exponent

The repository proof factorial-squares-polylogarithmic-count.md, section "An explicit exponent from Burgess packing", proves: writing L_X=(log X)^2/log log X, for fixed a,b≥0 and each ε>0 the number of triples

    X≤n≤2X,  0<|c|≤exp(a L_X),  1≤D≤exp(b L_X),
    D squarefree,  n!+c=D Y²

is O_{a,b,ε}(X^((a+b)/2+ε)). This uses Burgess's squarefree-conductor bound and Dickman packing, then a common-class sign Gram count; no unproved hypothesis. Apply with b=2−η/2, a=η/8, ε=η/16. Since fixed polynomial-width (3X)^K is eventually below exp(a L_X), the number of exceptional rows with ANY such c having kernel D≤exp(b L_X) is O(X^{1−η/8}). Cover [X,3X] by two dyads; changing log X by O(1) changes L_X by O(log X/loglog X), so one may use the same lower cutoff exp(b L_X) on the second dyad, which is below its own cutoff for large X. The polynomial shift bound still fits. (Alternatively choose a slightly smaller b to absorb endpoints; no exponent change needed.)

Therefore outside O(X^{1−η/8}) bad physical rows in [X,3X], every permitted shift has positive squarefree core >exp(b L_X). For a full window lose at most (H+1) starting indices per bad row. Since H=O(log X/loglog X), absorbing this factor gives O(X^{1−η/16}) exceptions for sufficiently large X. Take δ=η/16.

## Exact transfer

Let n≤m and A=m!/n!∈Z_{>0}. If D=sf(n!+c)=sf(m!+d), then D divides both integers (they are positive for large X), hence

    D | d−A c.

For unequal normalized labels this marker is nonzero, since d−Ac=0 is exactly d/m!=c/n!. Its size is at most

    (3X)^K(1+A) ≤ 2 (3X)^(K+m−n).

If the earlier n is good and m−n≤H, then

    log D > b L_X,
    log|d−Ac| ≤ (K+H)log(3X)+log2
              = (2−η+o(1)) L_X < b L_X

for large X. Contradiction. This also handles equal rows and different shifts: A=1 and the marker d−c nonzero, of even smaller height. When normalized shifts are exactly equal, factorial scaling indeed makes D sharing possible (e.g. the factorial ratio could be a square), so the exception is stated explicitly. No equality exception exists for distinct physical rows with the same nonzero fixed shift.

For any positive square removal from n!+c, its residual parity core is identical to sf(n!+c), because a square changes every exponent by an even number. Two positive integer cofactors have square rational quotient if and only if their parity cores coincide (unique prime exponent parity vector). The asserted actual owner corollary is therefore immediate, with no height or profile restriction on either owner.

## Pointwise constant minimum gap for nontrivial fixed normalized classes

Fix nonzero integer c and write n!/|c|+s=D_n y_n² in positive integers for large n, s=sign(c), D_n positive squarefree. Here D_n is n-rough, D_n≡s mod8, and the signed class sD_n is a quadratic residue at every odd prime≤n, since n!/|c| is divisible by all those primes. If sD_n≠1, the primitive quadratic character with conductor D_n is nonprincipal (signed squarefree sD_n≡1 mod8), and is 1 on every integer through n. The Burgess least quadratic nonresidue estimate, cited and checked in repository factorial-small-cofactor-quadratic-character.md, gives for every fixed ε>0

    D_n > n^(4√e−ε)

for all sufficiently large n in this branch. If n<m share this normalized core D_n=D_m, then D_n divides A−1 as before (subtract s times the normalized factorials). For m−n≤6, A−1 < (n+6)^6, contradicting the displayed bound with ε<4√e−6. Thus any repeat of a nontrivial normalized core must have lag at least 7. The exceptional square branch s=+1,D_n=1 is intentionally not ruled out; the density-one window theorem above already excludes it on good rows.

The spacing inequality D|d−Ac and the large-kernel counting input are existing results (see shifted-factorial-full-height-kernel-fibres.md and factorial-squares-polylogarithmic-count.md). The new assembled consequence is uniform local pairwise distinctness of all actual moving shifted-label parity classes, with the logarithmic aperture approaching constant 2 and polynomial exceptional saving; importantly the corresponding actual cofactor ratio restriction is completely independent of owner sizes. No fixed-shift squarefree infinitude claim follows.

## More generally: support-size tradeoff for sparse squareclass relations in wider windows

The repository factorial-actual-valuation-bases.md §3 already uses the median argument to obtain full squareclass independence for a fixed menu of r shifts on density-one windows of length below sqrt(8/r) sqrt(L/l). The same elementary median argument gives a useful different bounded-support tradeoff on the longer windows here, with arbitrary polynomial moving shifts and actual square removals.

Use good rows with every parity kernel >exp(b L²/l), for any fixed b<2 from the stated packing, and a window of width H≤O(L/l) all of whose rows are good. Let R≥2 be an integer (fixed or growing) satisfying
    floor(R/2) H log(3X) + (R−1) log(2(3X)^K) < b L²/l.       (1)
Select any ≤R distinct normalized labels from this window, even allowing arbitrarily chosen permitted shifts at each row. Their actual parity kernels are linearly independent over F_2. Equivalently, no nonempty subset of the chosen labels has product a rational square.

Indeed, suppose such a nonempty subset exists, of size m≤R. Pick its median physical row (with row repetitions allowed and median chosen among subset labels). Every prime dividing that label's parity kernel must divide at least one other selected parity kernel, since the total exponent is even. A prime shared with another label at row-distance d divides the nonzero transfer marker of log height at most d log(3X)+log(2(3X)^K), independently of which label is earlier. The sum of distances to a median of m ordered positions in a width-H interval is at most floor(m/2)H: pair smallest and largest positions and each pair difference is at most H. Thus the median's whole parity kernel has log height at most the left side of (1), a contradiction. The normalization condition is needed only to ensure each pair marker is nonzero.

The window exceptional count is the same density-one bound as above (choose the small a and ε in the Burgess packing relative to 2−b, then union over O(L/l) offsets). In particular the logarithmic width H=floor((2−η)L/l) also excludes EVERY relation involving three distinct normalized labels (floor(3/2)=1, extra shift log cost O_K(L) is negligible). For fixed R>3 take H=floor((2−η)L/[floor(R/2) l]) and the same choice b=2−η/2; the additional R shift cost is still lower order. This covers fixed-shift actual cofactors on arbitrary owner heights with any number of repeated primes: dividing by any square factor leaves the squareclass unchanged, so no product of at most R such cofactors from distinct physical rows in those windows is a rational square. It includes pair ratios as a special case and also excludes equality of quadratic fields generated by any two of those products whenever their symmetric-difference support size is at most R.

The argument is a bounded-support version of the established median method, not a claim of arbitrary-support independence on the longer logarithmic windows. Its new consequence is the quantitative relation-support versus aperture tradeoff, including triple independence at the pairwise aperture, uniformly over polynomial moving shifts and with no actual square-owner height restriction.
