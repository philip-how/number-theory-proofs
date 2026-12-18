# A genus constraint on a cofinite fixed-color Wieferich cover

*AI-assisted proof note. Conditional on the stated cover. This gives an additional necessary condition using the actual repeated primes; no contradiction to the cover is established.*

Fix \(s\ge0\) with the Fermat seed \(1+2^{2^s}\) squarefree, and put \(A=2^{2^s}\), \(C=2^{s+1}\). Assume \(1+A^r\) is nonsquarefree for every sufficiently large odd prime \(r\). For each such \(r\) it has an actual repeated prime \(p_r\) of exact order \(Cr\) for the base \(2\). Indeed no seed prime can have increased valuation except at finitely many \(r\), and any new prime has order \(Cr\). Such a prime is base-2 Wieferich by LTE. Fix one choice \(p_r\), and put \(h_r=v_{p_r}(2^{p_r-1}-1)\ge2\).

For odd \(N\) let
\[
   M=2^{\max(s+1,2)}N,\qquad
   \Delta=-\operatorname{sf}(2^M-1),\qquad K=\mathbb Q(\sqrt\Delta).
\]
For every fixed \(m\), on a density-one set of odd \(N\) there are \(m\) distinct chosen probes \(p_r\) that divide this actual Mersenne row at depth \(h_r\), and choices of norm-\(p_r\) ideals in \(K\) whose classes are independent modulo squares. For even \(h_r\) the relevant prime splits in \(K\); for odd \(h_r\) it ramifies and gives order two. Independence is witnessed by \(m\) actual genus characters all trivial on the dyadic class. In particular \(h(K)\ge (M-2)2^m\) there. The order-two component of the dyadic class and all chosen odd-depth probe classes split off jointly as direct order-two factors.

## The probes and their splitting signs

The map \(r\mapsto p_r\) on sufficiently large prime ranks is injective (orders determine \(r\)) and strictly increasing along any directed edge. Its components are rays. Choose one of its two path-parity classes with divergent reciprocal sum; within it no chosen probe equals a different chosen rank. For any finite subpool the ranks and probes are therefore pairwise disjoint, and their local divisibility events for \(N\) are independent in natural density.

Require \(r\mid N\) and \(p_r\nmid N\). For an even-depth probe require one additional quadratic sign of \(N\bmod p_r\). Indeed LTE gives
\[
 \frac{2^M-1}{p_r^{h_r}}
   \equiv
 \frac{2^{Cr}-1}{p_r^{h_r}}\frac{M}{Cr}\pmod{p_r}.
\]
For even \(h_r\), the Kronecker symbol \((\Delta/p_r)\) is the Legendre symbol of minus this nonzero residue (the omitted factors are squares). Thus one sign of \(N\bmod p_r\) ensures splitting; for odd \(h_r\) no extra sign is needed. The success for a single rank has density at least \((p_r-1)/(2p_r r)\). By using a sufficiently large finite subpool of divergent reciprocal mass, the probability of fewer than \(m\) successes is arbitrarily small (variance is at most the mean). Fix one successful tuple of \(m\) ranks and probes for the rest of the construction.

## Actual mixed layers give the character matrix

Use two auxiliary prime classes \(d_1,d_2\), each \(d_a\equiv1\bmod 2\prod_i r_i\), with \(d_1\) a nonsquare and \(d_2\) a square modulo every old probe. These are distinct reduced classes for any \(m\ge1\). For \(a=1,2\) and each \(i\) the layer \(V_i(d_a)=\Phi_{Cr_i d_a}(2)\) reduces to \(d_a\) at \(p_i\) and \(1\) at \(p_j\) for \(j\ne i\). This is the actual Möbius ratio calculation in the [mixed-layer construction](fermat-ramified-class-direct-summands.md): the ratio \((1+A^{e d_a})/(1+A^e)\) reduces to \(d_a\) exactly when \(r_j\mid e\). For sufficiently large \(d_a\) every factor is primitive. For the only possible imprimitive divisor \(d_a\), this follows by taking \(d_a\) larger than every prime divisor of the finitely many fixed seed rows.

At the norm-\(p_j\) ideals use the genus characters of the actual odd-valuation factors in both \(V_i(d_1)\) and \(V_i(d_2)\). For an odd prime factor \(q\) the relevant prime discriminant is \(q^*=(-1)^{(q-1)/2}q\). Combining the two layers, the rows at the \(p_j\)'s are the desired diagonal sign matrix. Indeed for \(s\ge1\) all primitive factors are \(1\bmod4\); at \(s=0\) the total \(q^*\)-sign correction agrees in the two layers and cancels. Their dyadic signs also cancel, because \(V_i(d_a)\equiv1+A\bmod8\) for both \(a\). This last congruence follows immediately from \((1+A^{r_i d_a})(1+A)/((1+A^{r_i})(1+A^{d_a}))\).

One must still put these characters in the field of the **actual** row at \(N\), not just in a formal layer. Before choosing the divisors of \(N\), for each available \(d_a\) and each layer select at most \(m+1\) odd-depth prime factors that reproduce the layer's aggregate character values at the \(m\) old probes and at \(2\). This is possible by picking a basis of the binary sign-vector span. For each selected \(q\), its order gives \(q>d_a\), and its exponent in \(2^M-1\) remains the true odd exponent in its mixed layer provided \(d_a\mid N\) but \(q\nmid N\). Almost every odd \(N\) has a divisor from either one of the two fixed prime classes above any fixed cutoff, by the divergent reciprocal sums and finite CRT. Taking both holds on a density-one intersection. For \(d_a>D_0\) the proportion lost by \(d_a q\mid N\) for any of the finitely many selected factors per class member is bounded uniformly by
\[
                  O_m\!\left(\sum_{d_a>D_0}d_a^{-2}\right).
\]
One must use the bounded-size selected subproducts here, not all factors in every large layer. There are only finitely many tuples from the chosen pool, so enlarge \(D_0\) to make the total loss arbitrarily small. The selected genus characters are now genuine characters in the field \(K\), and evaluate diagonally at the old norm-prime ideals.

Finally \(4\mid M\). The dyadic cyclic subgroup of order \(M-2\) lies in the common kernel, by the [dyadic order theorem](mersenne-kernel-dyadic-ideal-order-alternative.md), proving \(h(K)\ge(M-2)2^m\). Also its order-two component is nontrivial modulo squares even after adjoining the independent odd-depth probe directions: the constructed characters separate those directions and kill the dyadic one, which is detected by a separate genus character (see the unconditional dyadic genus calculation in the same note). This gives the asserted direct factors by dual linear functionals on the class group modulo squares.

An upper bound forcing these designated norm-prime classes to have bounded rank modulo squares on a positive-upper-density set of odd multipliers would contradict the cover. No such upper bound is known here; the lower bound on \(h(K)\) by itself is not a contradiction, nor does it make an even-depth probe into a class of order two.

## Quantitative density-one rank

One can let the number of detected true-owner classes grow at least as \(c\log_5 X\) for a density-one set of odd \(N\le X\), where \(\log_j\) denotes the \(j\)-fold iterated natural logarithm. Take
\[
                   R=c_0\sqrt{\log_3 X}
\]
with an appropriately small absolute constant (depending on the fixed color). Of the two path-parity pools, use whichever has the larger reciprocal sum through \(R\) at this \(X\). It is independent in the graph and captures at least half the harmonic mass, \(\gg\log\log R\); no growth rate for one fixed parity class is needed. The product \(Q\) of its ranks and designated probes satisfies \(\log Q=O_s(R^2)\) by the trivial cyclotomic height of each \(p_r\). Thus \(Q\le(\log_2 X)^{1/100}\) after decreasing \(c_0\). The local success events have mean \(\gg\log\log R\) and variance bounded by their mean on the finite residue space modulo \(2Q\); passage to integers \(N\le X\) costs \(O(Q/X)\). Hence almost all odd \(N\le X\) have at least \(m=\lfloor c_1\log_5 X\rfloor\) successful ranks.

For every possible \(m\)-subset of the pool, the needed auxiliary prime classes have moduli dividing \(2Q\). On
\[
        \exp((\log X)^{1/100}) < d \le X^{1/10},
\]
the [Siegel–Walfisz theorem](https://www.ams.org/notices/200701/tx070100001p.pdf) and partial summation give reciprocal mass \(\gg(\log_2 X)^{99/100}\) in each required class. For prime divisibility on odd \(N\le X\), the first and second moments agree with the independent model up to \(O(X^{-4/5})\), since the pair count is \(O(X^{1/5})\) and each rounding error costs \(O(1/X)\). Chebyshev therefore bounds the failure to meet one such class by \(O((\log_2 X)^{-99/100})\). There are at most \(2^{\pi(R)}=(\log_2 X)^{o(1)}\) subsets, so both auxiliary selections work for all of them simultaneously outside \(o(X)\) integers. The selected bounded-size character subproducts have total collision proportion at most
\[
   O\!\left(2^{\pi(R)}(m+1)^2\exp(-(\log X)^{1/100})\right)=o(1)
\]
by the same summable \(1/(d q)\) estimate, uniformly over this list of subsets. This proves the growing rank under the cover hypothesis. It gives no known contradiction to the allowable square-part sizes.
