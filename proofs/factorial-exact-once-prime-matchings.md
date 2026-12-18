# Exact-once prime matchings and large reflection cuts for factorial blocks

*AI-assisted proof note. Uses the independently checked effective ABC theorem. This bounds prime support cancellation across short blocks and matches every label to a distinct simple prime factor. It does not show that a fixed translated factorial is squarefree, or nonsquarefree, infinitely often.*

Let \(N\to\infty\), fix \(A\ge0\) and an integer \(s\ge1\), and take a finite batch of distinct labels \((n_i,c_i)\). Here \(n_i\in[N,N+H]\) lie in one class modulo \(s\), \(0<|c_i|\le N^A\), and there are at most \(r=o(N)\) labels per row. Require that \(c_i/n_i!\) be pairwise distinct. This is automatic for any fixed finite shift menu, or any positive moving menu in \((R,2R]\) with \(R=N^{O(1)}\): ratios of distinct factorials in the block are already at least \(N\). Write \(A_i=n_i!+c_i>0\), and suppose, for fixed \(\epsilon>0\), that
\[
                   r(H+s)^2\le3s(1-\epsilon)N.
\]

**Theorem.** For any nonempty subcollection \(J\), there is a prime above \((1-\eta)N\log N\), for any fixed \(0<\eta<1\), dividing exactly one \(A_i\) with \(i\in J\), and dividing that value to **exactly the first power**. In fact the product of all such simple primes unique to one active label, before imposing the size cutoff, has logarithm at least \((1-o(1))N\log N\), uniformly over \(J\). As a result:

- Every label can be assigned its own distinct prime \(p_i>(1-\eta)N\log N\) of valuation exactly one in \(A_i\).
- After deleting all prime coordinates up to this cutoff, the valuation vectors of the \(A_i\) are independent modulo **every** integer \(\ell\ge2\), including nonprime or growing \(\ell\). One may instead delete any set of prime coordinates of total log weight at most \((1-\eta)N\log N\).
- When the stronger width bound \(r(H+s)^2\le2s(1-\epsilon)N\) holds, every individual row has simple primes private against the **entire** batch, not just a chosen subcollection. Their product has log weight at least \((1-r(H+s)^2/(2sN)-o(1))N\log N\).

For a single fixed shift in unrestricted rows one may take \(H<C\sqrt N\) for every fixed \(C<\sqrt3\); for odd rows, \(C<\sqrt6\). This differs from the [short-block normalized-squareclass argument](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-short-block-squareclass-independence.md): there is no normalization by \(n!\), no loss of unmatched rows, and the selected prime is simple rather than merely of odd valuation.

## 1. Individual simple mass and pair cancellation

By [the independently checked effective ABC theorem](https://math.mit.edu/~drew/abc/), uniformly over the stated shifts,
\[
 \log\operatorname{rad}(A_i)\ge (1-o(1))\log(n_i!).
\]
Indeed divide \(n_i!+c_i=A_i\) by the common gcd, at most \(N^A\); if \(c_i<0\), move \(-c_i\) to the opposite side before applying ABC. The log radical budgets of \(n_i!\) and \(|c_i|\) are \(O(n_i)\) and \(O_A(\log N)\) respectively, and removing the gcd costs \(O_A(\log N)\) in the maximum log height. Use each fixed positive ABC exponent increment first, then let it tend to zero. Prime powers of valuation \(j\ge2\) have \(j\le2(j-1)\), so the log weight of primes of valuation exactly one in \(A_i\) is at least
\[
 \log A_i-2\log(A_i/\operatorname{rad}(A_i))\ge(1-o(1))N\log N.
\]

For \(n_i\le n_j\), put \(P_{ij}=n_j!/n_i!\), including \(P_{ij}=1\) when the rows coincide. The distinctness condition gives
\[
 \gcd(A_i,A_j)\mid c_j-P_{ij}c_i\ne0,\qquad
 \log\gcd(A_i,A_j)\le (n_j-n_i)\log(N+H)+O_A(\log N).
\]
In a selected subcollection \(J\) of \(K\) labels, discard every prime dividing two or more active values. If a prime divides \(v\ge2\) values, at most \(v\) occurrences of its simple weight are lost, and \(v\le2\binom v2\). Charge the cost to pairwise gcds. The remaining set of primes, each simple in its one active value, therefore has total log weight at least
\[
 (1-o(1)) K N\log N
   -2\log(N+H)\sum_{\substack{i<j\\i,j\in J}}\lvert n_i-n_j\rvert
   -O_A(K^2\log N). \tag{1}
\]
This distance criterion also applies without any contiguous-block condition whenever the same individual height and pair bounds hold.

## 2. Distance budget and private weight

Let \(S=\sum_{i<j}|n_i-n_j|\) in a subset of \(K\) labels. Adding a further point \(x\) increases \(S/K\): triangle inequality gives \(S\le(K-1)\sum_i|x-n_i|\), from which \((S+\sum_i|x-n_i|)/(K+1)\ge S/K\). Fill to \(r\) labels at each of the \(m+1\) grid rows, spaced by \(s\), where \(m\le H/s\). The filled grid has
\[
   S=r^2s\sum_{j=1}^m j(m+1-j)
       =r^2s\,m(m+1)(m+2)/6.
\]
Thus \(2S/K\le rs\,m(m+2)/3\le r(H+s)^2/(3s)\) for every subset. The total number of labels is \(O(r(H+s))=o(N)\), since \(r=o(N)\) and \(r(H+s)^2=O(N)\). As \(H=O(\sqrt N)\), (1) is at least \((\epsilon-o(1))K N\log N\). Its minimum over nonempty subsets is at least \((1-o(1))N\log N\): for \(K\ge 3/\epsilon\) use the preceding uniform bound, and for bounded \(K<3/\epsilon\) the exact pair loss is \(O_\epsilon(H\log N+\log N)=o(N\log N)\).

For the per-row claim, keep only one \(A_i\) as the source of the simple mass and subtract \(\sum_{j\ne i}\log\gcd(A_i,A_j)\) for shared primes. On the full grid \(\sum_{j\ne i}|n_j-n_i|\) is maximal at an endpoint by convexity, and is bounded by \(rs m(m+1)/2\le r(H+s)^2/(2s)\). The pair errors total \(O_A(r(H+s)\log N)=o(N\log N)\), giving the stated per-row private mass.

## Wider intervals with sparse subcollections

The same distance bound gives a sparsity version even when the ambient interval has width \(H=o(N)\) much larger than \(\sqrt N\). Every active subcollection of size \(K=o(N)\) with \(KH\le2(1-\epsilon)N\) has the same private-prime conclusion. Indeed the pair-distance sum, a convex function of each coordinate separately, is maximized by placing the \(K\) points at the interval's endpoints, giving at most \(H\lfloor K^2/4\rfloor\). Inserting this estimate in (1) gives positive surplus proportional to \(K N\log N\); the uniform \((1-o(1))N\log N\) minimum follows by separating bounded and growing \(K\) as above. This permits independence tests on sparse combinations (and full matching of any such subset) even when not every label from the wider interval can be used together.

For an individual label at \(n_i=N+x\) within a filled grid of width \(H=O(\sqrt{N/r})\), its shared-simple-prime loss is at most
\[
     \left(\frac{r}{2s}\{x^2+(H-x)^2\}+O(r(H+s))\right)\log N.
\]
This follows by summing its left and right distances separately; the additive pair errors are absorbed by the last term. Thus central rows have private primes against the entire batch for a larger width than would suffice for its endpoints. At the center the loss coefficient is \(rH^2/(4sN)+o(1)\), so a strict margin below \(H=2\sqrt{sN/r}\) already suffices there.

## 3. Exact matchings and the odd reflection graph

Deleting prime coordinates of total log weight at most \((1-\eta)N\log N\) cannot remove every private simple prime in any nonempty subcollection, for \(N\) sufficiently large. In particular all the primes up to \((1-\eta)N\log N\) have total weight \((1-\eta+o(1))N\log N\) by PNT, which suffices directly against the uniform \((1-o(1))N\log N\) mass. To match labels, select one remaining private simple prime, assign it to its only active label, remove that label, and repeat. Previously selected primes do not divide any label still active, so the assignment is injective. For independence modulo \(\ell\), take the active subcollection to consist of the labels with nonzero coefficient in \(\mathbb Z/\ell\mathbb Z\). A private simple prime coordinate remains and detects the nonzero coefficient on its one active label. This works without a prime-field hypothesis.

For odd \(n\) with \(c=1\), each prime \(p\mid n!+1\) has reflected partner \(m=p-1-n\) with \(p\mid m!+1\), by Wilson. For a set \(J\) of odd vertices, internal non-loop edges contribute their label twice to the product of the support radicals. The parity kernel of cut labels, counting loops at selected vertices once, is therefore the parity kernel of \(\prod_{i\in J}\operatorname{rad}(A_i)\). Every prime simple and unique within \(J\) is a factor of this cut kernel. It is also a factor of the parity kernel of \(\prod_{i\in J}A_i\). By (1), both kernels have log weight \(\gg K N\log N\) in these short blocks. In particular no such cluster has a small nontrivial parity cut of log size \(O(\sqrt N)\), as would be needed to force a square via the least quadratic nonresidue. Distant clusters with much greater cancellation remain unconstrained.

This argument does not exclude any additional nonsimple prime factors on an individual row.
