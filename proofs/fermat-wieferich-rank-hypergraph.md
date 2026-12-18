# Fixed Fermat rank sets and the cost of new Wieferich obstructions

*AI-assisted proof note. The conditional rank-set constructions below do not supply the missing good prime ranks for base 2.*

Fix \(s\ge0\), put \(A=2^{2^s}\), and assume the seed \(A+1\) is squarefree. Let \(G\) be the odd primes \(r\) for which \(A^r+1\) is squarefree. For every odd \(p\) that divides some odd row, let \(d_p\) be its least odd relative rank and \(h_p=v_p(A^{d_p}+1)\). Then \(\operatorname{ord}_p(2)=2^{s+1}d_p\), and lifting the exponent gives
\[
           v_p(A^u+1)=h_p+v_p(u/d_p)
           \quad(d_p\mid u,\ u\text{ odd});
\]
other odd rows do not contain \(p\). The \(h_p\ge2\) primes are exactly the base-2 Wieferich primes among those that occur. This gives an exact forbidden-support description for squarefree exponent multipliers supported on \(G\).

## A two-color elimination of every ordinary edge

For an ordinary prime \(p\), the forbidden set of primes that can be contained in a squarefree multiplier is \(\{p\}\cup\operatorname{supp}(d_p)\), provided \(d_p\) is squarefree and the set is contained in \(G\). Since \(d_p\mid p-1\), each such edge has maximum \(p\), and each maximum has at most one edge. There are no singleton edges, since their vertex would already fail to belong to \(G\). Color primes in increasing order. If the edge at the current maximum has all earlier vertices one color, give the maximum the other color; otherwise choose either. This exact two-coloring removes all ordinary edges from each color class, with no distributional hypothesis.

The remaining genuine Wieferich edges are the supports of squarefree \(d_p\) supported on \(G\) with \(h_p\ge2\). They have at least two vertices by seed and prime-row goodness. Any infinite subset of \(G\) free of these edges has an infinite color class in which **every finite product of distinct ranks** gives a squarefree row. The same statement holds with infinite sets replaced by sets of divergent reciprocal-prime sum, since one of the two colors inherits divergence.

For a true multiplicative semigroup, use instead the primes \(r\) for which **all** rows \(A^{r^j}+1\) are squarefree. Include supports from all ranks, not only squarefree ranks. The same ordinary maximum coloring and the same wild edge criteria apply to supports, since any exponents in the support can be raised high enough to contain the required divisibility modulus. An edge-free fixed subset then gives squarefree rows for every multiplier supported on it, with arbitrary powers allowed. This formulation assumes a stronger input than just \(G\).

## New exact ranks \(rt\) and general products

For distinct good primes \(r<t\), a square in \(A^{rt}+1\) is possible only from a genuine Wieferich prime of exact rank \(rt\), or an ordinary factor \(t\mid A^r+1\). Indeed proper wild ranks already occur in the seed or a good prime row, and an ordinary prime whose lift contributes must divide the multiplier. Neither prime divides the seed; a rank \(t\) cannot occur at \(r<t\). The ordinary exceptional pairs have finite total reciprocal weight: at fixed \(r\) they have \(t\ge2^{s+1}r+1\) and there are \(O_s(r/\log r)\) of them by the bit size of \(A^r+1\). Their contribution summed over \(r\) is \(O_s(\sum_r1/(r\log r))\).

Let \(G(X)=\sum_{r\in G,r\le X}1/r\). Partition \(\log\log r\) into bins of width \(\log C\), for \(C>1\). Pairs in one bin have \(t\le r^C\); Cauchy–Schwarz on the bin masses gives reciprocal pair mass at least \(G(X)^2/[2(1+\log\log X/\log C)]-O(1)\). It follows that
\[
 \sum_{\substack{r<t\le\min(X,r^C),\,r,t\in G\\ A^{rt}+1\ \mathrm{squarefree}}}\frac1{rt}
 \ \ge\ \frac{G(X)^2}{2(1+\log\log X/\log C)}
        -\sum_{\substack{r<t\le\min(X,r^C),\,r,t\in G\\
               rt\ \mathrm{has\ a\ genuine\ exact\ rank\ witness}}}\frac1{rt}
        -O_s(1).
\]
For example, if \(G(X)\gg\log\log X\) and the genuine semiprime-rank reciprocal sum is finite, one gets infinitely many squarefree semiprime rows with \(t\le r^{1+o(1)}\), by taking bin width tending to zero with its product with \(\log\log X\) tending to infinity.

More generally, draw \(k\) ranks independently with probabilities \(1/(rG(X))\). Collisions have probability \(O((k/G(X))^2)\). For a forbidden set \(E\) of \(j\) primes the chance that all appear is at most \((k/G(X))^j/\prod_{r\in E}r\), by assigning its vertices to distinct draw positions. Ordinary edges have finite reciprocal weight since \(d_p\gg_s\log p\) and \(\sum_p1/(p\log p)<\infty\). Therefore, for \(k/G(X)\le1\), the probability of a collision or a nonsquarefree product is at most
\[
 O_s((k/G(X))^2)+\sum_{E\ \mathrm{wild}}
                    \frac{(k/G(X))^{|E|}}{\prod_{r\in E}r}.
\]
Summability of the latter weights at any fixed positive value of \(k/G(X)\), interpreted as a real parameter, yields success probability tending to one for \(k=o(G(X))\) when \(G(X)\to\infty\).

## When a fixed infinite rank set follows

If \(G\) has divergent harmonic mass and the reciprocal product weights of the distinct wild edges sum to a finite value, one can greedily build an infinite fixed wild-edge-free set, starting as far out as desired. For a finite partial choice, a forbidden extension is indexed by one of finitely many nonempty subsets \(S\) of the partial choice. The sum of reciprocals over the extension primes in each link is finite, by the wild-edge mass times \(\prod_{r\in S}r\). Deleting the finite union of those links leaves divergent mass from which to choose the next rank. The ordinary coloring then completes the construction.

This does not guarantee **divergent** mass in the single fixed set. In an abstract model group consecutive primes into finite bins \(B_i\) of reciprocal mass between \(1/i\) and \(2/i\) for all sufficiently large \(i\), and forbid every pair inside each bin. Such bins are obtained by stopping at the first crossing of \(1/i\); completed earlier bins and Mertens's prime reciprocal estimate give \(\min B_i\ge\exp(c i)\) for a fixed \(c>0\), making the overshoot eventually smaller than \(1/i\). Pair weights sum as \(O(\sum i^{-2})\), whereas every edge-free set picks at most one prime per bin, giving a finite reciprocal sum. This is a sharp limitation of that abstract hypothesis, not a realization for the true base.

A sufficient divergent criterion is a finite-reciprocal-weight vertex cover of all the wild edges (in particular, finiteness of the reciprocal weight of the distinct maxima). More generally, color the ranks globally independently and uniformly with \(b\ge2\) colors and delete the largest vertex of each monochromatic wild edge. The expected harmonic loss through \(X\) is at most
\[
 D_b(X)=\sum_{\substack{t\in G\\t\le X}}\frac1t\min\left(1,
                  \sum_{E\ \mathrm{wild},\,\max E=t} b^{1-|E|}\right).
\]
If \(\liminf_X D_b(X)/G(X)<1\), the normalized surviving mass has expectation bounded below on a subsequence. Reverse Fatou for bounded random variables gives a coloring with positive upper normalized surviving mass. A color class inherits positive upper mass by finite pigeonhole, and a second ordinary coloring preserves positive upper mass in one of its two classes. Thus a single fixed set of divergent harmonic mass exists under the stated criterion.

None of these product methods excludes a cofinite prime-rank cover: prime-rank repeats would already poison every multiplier containing a bad prime, even with **no** new wild edge at squarefree composite ranks. If \(G\) is finite, divisor closure of squarefree rows shows that infinitely many squarefree rows require one \(r\in G\) with an entirely squarefree pure-power ray \(A^{r^j}+1\). That ray remains unresolved for the true integer base.
