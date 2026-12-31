# Quantitative subset independence of actual shifted-dyadic parity kernels

31 December 2026. This combines the audited squareclass independence and the audited density-one smooth-predecessor residue bank. Partial structural result, not squarefree infinitude.

## Theorem

Fix C>1 and 0<τ<32 sqrt(e)/15. In every sufficiently late interval [N,CN] there exists a set S_N of all but o(N) integer indices such that **every nonempty subset of at most r_0(N)=floor((loglog N)^{1/3}) indices in S_N has product parity kernel >N^τ**, where row A_n=2^n+3. In particular no such subset's product lies in any squareclass with a representative positive integer <=N^τ. Consequently if each row is decomposed A_n=z_n² C_n using arbitrary actual square divisors, then for every such subset the product of corresponding cofactors has parity kernel >N^τ as well.

This is stronger than absence of short squareclass relations, since it excludes every small squareclass, not only the identity. It is uniform over all subsets of size up to r_0 of a near-full set of rows.

## Proof

Use the same bank as in the density-one residue-bank theorem: choose fixed α<1,u<32 sqrt(e)/15 with w=αu>max(1,τ), let y=(log N)^α, X=y^u=(log N)^w. Lichtman Theorem 1.1 gives a bank Q of s=X^{1+o(1)} primes q∈(X,2X] with q-1 y-smooth. Let L=∏_{p<=y} p^{floor(log(2X)/log p)}, so q-1|L and log L=O((log N)^α).

For each residue h mod L, the missing bank primes Q\Q_h are those q with 2^h+3≡0 mod q. Since ord_q(2)|L and ord_q(2)>=log_2(q+1), averaging gives (1/L)∑_h (s-|Q_h|) <<s/log X. Call h good if it misses at most s/(2r_0) primes. Markov gives bad class proportion O(r_0/log X)=o(1). In [N,CN] there are o(N) bad-class rows, as L=N^{o(1)}. Remove them.

For any subset of r<=r_0 remaining good-class rows, retain the common bank Q_* of primes not dividing any of their A_n. By union bound |Q_*|>=s/2. On this common bank the product's parity kernel D satisfies prescribed signs:
 (D/q)=∏_{i=1}^r (A_{n_i}/q) for q∈Q_*,
which depend only on the ordered residue tuple (n_1 modL,...,n_r modL). The common bank also depends only on that tuple. Put Y=N^τ and choose t=floor(logY/log(2X)) as before. There are H_*=binom(|Q_*|,t)=N^{τ(1-1/w)+o(1)} distinct squarefree bank products <=Y, uniformly in the subset and residue tuple. The same Heath-Brown quadratic large sieve argument (prescribed signs as coefficients and reciprocity split by mod4) counts at most N^{τ/w+2τε+o(1)} squarefree D<=Y per tuple, for any fixed ε>0. As τ<w, choose fixed ε,δ>0 so exponent <1-2δ. Number of ordered residue tuples of lengths up to r_0 is <=r_0 L^{r_0}=N^{o(1)}, since r_0 (log N)^α=o(log N). Thus across all tuples there are at most N^{1-δ+o(1)} admissible (tuple,D) pairs for D<=Y.

The published long-range squareclass independence theorem on [N,CN] for plus3 forbids any nonempty relation of length <=a sqrt(log N/loglog N) for large N. In particular distinct subsets of rows of size <=r_0 have distinct parity kernels of their products: equality would give a nonempty symmetric-difference subset of size <=2r_0 with square product, impossible. Hence each admissible (tuple,D) pair corresponds to at most one actual subset, and there are at most N^{1-δ+o(1)} bad subsets with small kernel, even allowing all lengths <=r_0. Delete every row appearing in any such subset, at most r_0 N^{1-δ+o(1)}=o(N) further deletions. This yields S_N and proves the theorem.

## Further consequences

1. For any two distinct n,m in S_N, the squarefree product kernel D_n D_m/gcd(D_n,D_m)^2 >N^τ. In particular if arbitrary actual square-divisor cofactors C_n,C_m share a common factor g, their residual factors must have product >N^τ (because product parity kernel divides C_n C_m/g²). This rules out large shared cofactors with both small residuals on a density-one set, without a sparse profile assumption.

2. More generally, if rows in S_N are represented by edges in a factorization graph (as in the published high-girth corollary), any simple path of length <=r_0 has product parity kernel equal to that of its two endpoint labels, because all interior labels occur twice. Hence every such path has endpoint-label product >N^τ (with the stronger parity-kernel version). In particular two small endpoint labels with product <=N^τ cannot be joined by any short path. This is a quantitative path exclusion in addition to cycle/girth exclusion.

3. For fixed r, for density one of distinct r-tuples in [N,CN], their product parity kernel exceeds N^{rτ}. Indeed good residue tuples have ample common bank, and apply the same count with Y=N^{rτ}: at most N^{rτ/w+2rτε+o(1)} small kernels across L^r tuples, each corresponding to at most one subset by long-range independence (at most r! ordered tuples), which is o(N^r) for small ε. Tuples using any missing-bank bad row are o(N^r). This version gives multiplicative-size lower bounds but not a simultaneous every-subset guarantee at threshold N^{rτ} after deleting only o(N) rows.

## Limitations

The theorem concerns squareclasses and actual cofactors up to polynomial scales, and shared-factor/path compatibility. An individual row can have an arbitrarily large parity kernel and still contain a prime-square divisor. Nothing here excludes the arbitrary singleton owner, or solves either fixed-shift squarefree-infinitude case. All analytic inputs are exactly those in the audited residue-bank theorem. AI-assisted partial research with an independent mathematical cross-check.


## 2. Verified dependency and actual cofactor packing

The exact published long-range relation-free theorem is Section 2 of `proofs/dyadic-long-range-power-class-independence.md` in philip-how/number-theory-proofs, blob 82a15726b46f6d83ef2cecd51392bdb47e204c23, verified readback 31 December 2026. Its condition is log N>=B_{c,k} r^2 log(r(C+1)); for c=3,k=2 the total-index restriction is dropped by mod3. For r<=2r_0 its right side is O((loglog N)^{2/3}logloglog N)=o(log N). Thus every subset of ≤r_0 actual rows on the same [N,CN] indeed maps injectively to its product parity kernel; no assumption of a full linear-block independence is used.

Here is a general actual multi-row divisor constraint. On the near-full set S_N in the theorem, choose arbitrarily any actual square-divisor root z_n in each row (multiple prime-square owners may be included in z_n, or only one; no coprimality is imposed). Write C_n=A_n/z_n^2. For any distinct n,m in S_N, g=gcd(C_n,C_m) gives
 C_n C_m / g^2 >= parity_kernel(C_n C_m) > N^τ.
Thus g < sqrt(C_n C_m/N^τ). This is an explicit upper bound on how much two actual removed-square cofactors can share relative to their sizes. It remains valid if any squares contained in the cofactors themselves are removed first. E.g. if all the cofactors in a selected collection are <=N^B, their pairwise common factors must be <N^{B-τ/2}; if the cofactors are huge but share everything except two residual factors with product <=N^τ, that pair of rows is forbidden.

In particular if C_n=u_n v_n with u_n<=N^{τ/2} for each selected row, then the huge factors v_n have pairwise distinct squareclasses, regardless of their magnitudes. If v_n/v_m is a rational square, the product C_n C_m has squarefree kernel dividing u_n u_m<=N^τ, contradiction. This is a collision exclusion for actual cofactors after removing arbitrarily many square owners, including a large class of shared-factor profiles not touched by an individual cofactor lower bound.

More generally fix any h<=r_0. Suppose h distinct rows admit decompositions
 C_{n_i}=R_i U_i V_i
with positive integers R_i,U_i,V_i. Form edges labeled by these distinct row indices, joining the squareclass labels of U_i,V_i in a common graph (keep duplicate edges distinct); no bound on U_i,V_i or their actual prime factors. If these edges form a walk with exactly even incidence at every vertex except possibly its two endpoints, then the squareclass of the product of the C_{n_i} equals that of (∏R_i) times the two endpoint labels. (Each vertex contributing an even number of factors vanishes modulo squares.) Thus the walk is forbidden whenever the parity kernel of this residual-endpoint product is <=N^τ. In particular:
- any cycle of h<=r_0 with residual product ∏R_i<=N^τ is impossible, even though the large factors may have arbitrary sizes;
- any path of h<=r_0 whose residual product times positive endpoint representatives is <=N^τ is impossible;
- if all residuals R_i<=N^{τ/r_0}, then every simple cycle of length <=r_0 is forbidden (including loops and parallel edge cycles), extending the published high-girth cofactor bound to arbitrary such residual noise.

A stronger local packing statement follows for edges with R_i=1. Any two vertices with positive squarefree label representatives <=N^{τ/2} cannot be joined by a simple path of length <=r_0, since the path endpoints' product is <=N^τ. Thus in the graph's subgraph of minimum degree d_min>=2, balls of radius floor(r_0/2) around distinct such small-label vertices are disjoint; each contains at least (d_min-1)^{floor(r_0/2)} vertices by the cycle exclusion. In particular the number of such vertices in that subgraph is bounded by total vertex count divided by this factor. This differs from a girth-only result by excluding many short paths between different small labels, not just closed paths.

These are quantitative actual shared-cofactor and multi-row residual constraints (the residual factors can represent omitted prime-square owners or arbitrary other factors). They do not force a particular row to admit a balanced factorization or a short witness among other rows, so arbitrary singleton owners remain outside the proof.


## 3. Larger growing subset length by discarding low multiplicative orders

The r_0=(loglog N)^{1/3} in the theorem is unnecessarily small. For fixed τ<U_0 and C>1, the same conclusions, all corollaries and the same proof hold with
 r_0=floor((log N)^γ), for every fixed 0<γ<min(1/2, 1-τ/U_0).
Moreover if τ<U_0/2, one may take r_0=a sqrt(log N/loglog N) for a sufficiently small fixed a>0, the full order of the uniform long-range relation exclusion length. The proof remains unconditional with the same two analytic inputs.

Choose α,u as before with w=αu>max(τ,1), but additionally α+γ<1 in the first case. Possible since γ<1-τ/U_0 and γ<1/2, choose u sufficiently close to U_0; when τ<=1, max(τ,1)/U_0<1/2 also leaves room. In the second case choose α<1/2, u<U_0 so αu>max(τ,1), which is possible for τ<U_0/2.

Before using bank Q from Lichtman, discard primes with ord_q(2)<=T, where T=X^{1/2}/(log X)^A and A is large fixed. Elementary bound: every such q>X divides some 2^j-1 with j<=T, so
 # {q>X: q prime, ord_q(2)<=T} <= (sum_{j<=T} log(2^j-1))/log X << T^2/log X.
Take A so 2A+1 exceeds the power C of log X in the bank lower bound s>>X/(log X)^C. Then this discards o(s) primes, leaving a bank of size s=X^{1+o(1)}, all orders >T=X^{1/2-o(1)}. Its period divisibility by L is unchanged.

For residues h modulo L average missing fraction is now <=1/T, instead of O(1/log X). Markov with threshold s/(2r_0) gives bad-class proportion <=2r_0/T=o(1), since r_0 grows at most sqrt(logN) and T=(log N)^{w/2-o(1)} with w>1. Removing bad rows costs o(N). All subsets of <=r_0 remaining rows still retain >=s/2 bank primes.

Number of ordered residue tuples is <=r_0 L^{r_0}=N^{o(1)}, since log L=O((log N)^α) and either α+γ<1 or α<1/2 with r_0<=sqrt(log N/loglog N). Uniform QLS small-kernel count per tuple is unchanged. Distinct-subset injectivity by the published long-range theorem holds for 2r_0, since r_0^2 log(r_0(C+1))=o(logN) in the first case and can be made <=logN/B_{c,2} by small a in the second case. Thus the identical deletion argument leaves all but o(N) rows and guarantees the desired >N^τ product parity kernel for every subset of this longer length.

The noise/path/girth constraints in Section 2 hold verbatim with this improved r_0. As a further optional improvement to the earlier density-one single-row theorem, retain the same high-order bank and mark residue classes good when they keep >=s/2; the exceptional bad-class proportion is then O(1/T)=(logN)^(-αu/2+o(1)). No change to the QLS count or main exponent range is needed. This improves the error bound in that theorem without changing its scope.
