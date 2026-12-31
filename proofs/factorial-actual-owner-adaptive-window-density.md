# Positive density of adaptive prefix phases must escape near-rational windows at every exterior owner

Fix signed nonzero integer c, fixed e≥2 and fixed denominator bound B≥1. Let n→∞ and p>n be any actual prime with p^e|(n!+c), of arbitrary height (no polynomial cutoff). Normalize T=n!/|c|+s with s=sgn(c), Q=T/p^e. For every prefix j such that F_j=j!/|c| is integral and ≥2, write r_j as the least nonnegative residue of Q mod F_j, and x_j=r_j/F_j.

Let ω(n)>0 tend to zero, and call a prefix j good if there are integers a,b, 1≤b≤B, with |b x_j−a|≤ω(n)/p. The center and denominator can change arbitrarily with both j and p. Then every sufficiently large n and every actual owner p has at least n/(8e+4) prefix indices in [ceil(n^(1−1/(2e))), n] that are not good. Thus true exterior prime-power owners cannot keep their adaptive prefix phases close to any bounded-denominator rational center (even adapting the center independently at every index) on all but o(n) prefixes. The exceptional proportion is pointwise and uniform in p. This is a local-word profile restriction, not arbitrary owner exclusion.

## Exact transitions for nearby good indices

Write P=p^e. Since p>n, p is prime to c and every j! for j≤n. The actual prefix identity is
 P r_j=F_j k_j+s,
with integer k_j. Indeed P Q=T, F_j|n!/|c|, and r_j≡Q mod F_j. Moreover k_j≡n!/j! mod P, so p∤k_j. For j in the asserted interval, F_j→∞ uniformly, r_j≠0, and 0<x_j<1: r_j=0 would imply F_j|s, impossible. Then
 x_j=k_j/P+s/(P F_j).
For a good prefix choose one a_j,b_j with 1≤b_j≤B. The integer d_j=b_j k_j−a_j P is nonzero since p>b_j and k_j is a p-unit, and
 |d_j|≤ω p^(e−1)+B/F_j.
If a good endpoint exists, its nonzero integer implies ω p^(e−1)≥1/2 for large n, since B/F_j<1/2 uniformly. Thus on all good indices |d_j|≤2ω p^(e−1).

Set g=floor(log p/log n)≥1. For any two good indices j>j' with j−j'≤g, put M=j!/j'!≤n^g≤p. From k_{j'}≡M k_j mod P,
 b_j d_{j'}−b_{j'} M d_j ≡0 mod P.
Its absolute size is at most 2Bω p^(e−1)(1+M)≤4Bω P<P for all sufficiently large n. The congruence is therefore an exact equality. In particular d_{j'}/b_{j'}=M d_j/b_j. This also proves the fixed-window run obstruction: along good adjacent indices the residual ratios grow by the actual consecutive factors, irrespective of the signs of the deviations or the changing rational centers.

Partition all good indices into maximal clusters whose consecutive good indices differ by at most g. Within a cluster, exact transitions telescope: if j_max,j_min are its endpoints and S=j_max−j_min, then
 |d_{j_min}|=(b_{j_min}/b_{j_max})(j_max!/j_min!) |d_{j_max}|
 ≥ (j_max!/j_min!)/B.
Writing η=1−1/(2e), all intermediate factors are ≥n^η, hence n^(η S)≤2Bω p^(e−1). Since 2Bω<1 eventually,
 S≤(e−1)log p/(η log n) < e(g+1).
(The last strict inequality uses (e−1)/η<e and log p/log n<g+1.) So each cluster has at most e(g+1)+1≤(2e+1)g good indices. Between adjacent distinct clusters there are at least g bad indices.

## Uniform global bad-prefix count

Write I=[ceil(n^η),n]∩Z, N=|I|=(1−o(1))n. Let G and U=N−G be its numbers of good and bad indices, respectively, and K the number of nonempty clusters. If K=0 the result holds. Put C=2e+1.

Case 1: g≤n/(4C). Since G≤CgK and U≥g(K−1), we have G≤CU+Cg≤CU+n/4. Thus U≥(N−n/4)/(C+1)≥n/(4e+4) for large n.

Case 2: g>n/(4C) and K≥2. Then U≥g>n/(8e+4).

Case 3: g>n/(4C) and K=1. Actual p^e≤T, so log p≤(1/e)log T=(1/e+o(1))n log n. The cluster span then satisfies
 S≤((e−1)/(eη)+o(1))n=(1−1/(2e−1)+o(1))n.
As G≤S+1 and N=(1−o(1))n, we get U≥(1/(2e−1)−o(1))n>n/(8e+4).

All branches yield the stated uniform bound. The only numerical asymptotic is Stirling for the actual upper height p^e≤T. For a fixed polynomial owner height p≤n^A one may instead use a fixed block of at least ceil(A(e−1))+1 adjacent good indices at any top-adaptive prefix j=n−O(1): telescoping gives ∼n^ceil(A(e−1))≤2Bω p^(e−1), impossible as ω→0. These statements complement the earlier row-adaptive rational-window exclusion (which was density one, one-sided and for a single prefix near a prescribed polynomial-height band). They are pointwise, symmetric, simultaneous, cover every exterior prime-power owner height, and permit arbitrary changing rational centers with bounded denominators. The argument proves no contradiction for arbitrary unconstrained phase words.

## Sharper asymptotic bad fraction 1/(2e−1)

In fact the preceding lower bound improves to U≥(1/(2e−1)−o(1))n for the same interval [ceil(n^η),n], uniformly in actual p and all center choices. At square depth e=2, asymptotically at least one third of all prefixes must escape every window. Fix any constant δ∈(0,1) and initially count only j∈[ceil(δn),n], which is a subinterval of the previous interval for large n. Write N=(1−δ+o(1))n, and retain g, cluster transitions, good count G and bad count U on this smaller interval. Within a cluster its span satisfies
 S(log n+log δ) ≤ (e−1)log p+log(2Bω).
Between clusters at least g bad indices occur. Analyze any sequence of actual owners, passing to subsequences to handle the following exhaustive cases.

If g bounded, pass to fixed g. The cluster spans are bounded by the preceding inequality. Because log p<(g+1)log n and log(2Bω)→−∞, an integral span S≥(e−1)(g+1) is impossible: its left side exceeds (e−1)(g+1)logn minus a bounded constant. Thus S≤(e−1)(g+1)−1. Each cluster has at most C=(e−1)(g+1) good indices. If K is the number of clusters, G≤CK and U≥g(K−1), so U≥gN/(C+g)−O_e,g(1). Since g≥1, g/(C+g)≥1/(2e−1). Hence U/n≥(1−δ)/(2e−1)−o(1).

If g→∞ but g=o(n), the same span bound gives S≤(e−1+o(1))g, uniformly for all clusters. Thus G≤(e−1+o(1))g K and U≥g(K−1), giving U≥(1/e−o(1))N after absorbing the o(n) endpoint loss. This is stronger than the preceding bound.

Finally pass to g/n→λ>0. The actual p^e≤T implies λ≤1/e by Stirling. The number K of clusters is bounded (every intercluster gap is at least g), so pass to fixed K. K=0 is trivial. For K≥1 each cluster has S≤(e−1+o(1))g, giving
 G/n ≤ min(K(e−1)λ, 1−δ−(K−1)λ)+o(1).
For K≥2 this implies
 U/n ≥ max(1−δ−K(e−1)λ, (K−1)λ)−o(1)
       ≥ (1−δ)(K−1)/(Ke−1)−o(1)
       ≥ (1−δ)/(2e−1)−o(1),
by minimizing the maximum of the two affine functions in λ at their intersection (restricting λ cannot decrease the minimum). If K=1, the bound λ≤1/e gives U/n≥1/e−δ−o(1). In every case the liminf bad fraction is at least 1/(2e−1)−δ. Since δ was arbitrary fixed and the original interval includes these prefixes, the strengthened asymptotic bound follows. The subsequence argument is uniform: any violation by a fixed positive margin would have a subsequence in one of the preceding cases, and choosing δ sufficiently small gives a contradiction. No distribution assumption on the actual prime or the cofactor phases is needed.


## Growing denominator menus

The same proof works for an integer denominator bound B=B(n)≤n, with B(n)ω(n)→0. Indeed b≤B<p keeps each d_j nonzero, B/F_j→0 uniformly on the stated interval, and the exact-transition and cluster-span arguments require only Bω→0. In particular the sharp asymptotic escaped fraction is unchanged under these growing menus at this narrower window scale.
