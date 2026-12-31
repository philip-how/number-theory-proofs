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
