# Digit entropy required by genuine square witnesses of \(2^n\pm3\)

*AI-assisted proof note. These are necessary conditions on actual singleton witnesses, with no assumptions on the cofactor. They do not exclude every such witness.*

Let \(c\ne0\) be fixed, and let an odd \(M>1\) divide \(2^n+c\). Put \(Q=(2^n+c)/M\), \(T=\operatorname{ord}_M(2)\), and \(L=\lceil\log_2 M\rceil\). Consider a sequence with \(M\to\infty\) and \(M\le n^A\) for a fixed \(A\). Let \(w_\pm(Q)\) be the minimum signed binary weight, and let \(H_2\) be binary entropy in bits, with its inverse taken on \([0,1/2]\).

## Linear signed weight from finite entropy

If \(\lambda=\liminf \log\min(n,T)/\log M>0\), then
\[
                 w_\pm(Q)\ \ge\ \tfrac12 H_2^{-1}(\lambda)\,n-o(n).
 \tag{1}
\]
In particular, for every fixed \(C\ge1\), along actual **ordinary** primes with \(p^2\mid2^n+c\), \(p\to\infty\) and \(p\le n^C\), the right side is at least \(\frac12H_2^{-1}(1/(2C))n-o(n)\). This applies to either sign of \(3\), without any condition on the tame order: modulo \(M=p^2\), ordinariness gives \(T=p\operatorname{ord}_p(2)\ge p\). For bounded \(p\) a linear lower bound follows instead from the elementary [digit gap estimate](dyadic-factorial-square-cofactor-digit-bounds.md).

The first \(n\) bits of \(1/M\) give the integer \(\lfloor2^n/M\rfloor\), which for \(M>|c|\) differs from \(Q\) by at most one. Sample a uniform start among its \(n-L+1\) complete windows of length \(L\). The corresponding orbit points \(2^j/M\bmod1\) repeat with period \(T\); distinct points are spaced by at least \(1/M\), so a length-\(L\) dyadic cylinder contains at most one distinct point. The entropy of that window is at least \(\log_2\min(n-L+1,T)-1\), by the maximum frequency bound. A window is encoded by its first bit and \(L-1\) transition indicators. If \(f\) is the transition frequency among the first \(n\) bits, their mean probability in a window is \(f+O(L/n)\). Subadditivity and concavity bound window entropy by \(1+(L-1)H_2(f+O(L/n))\). This yields \(f\ge H_2^{-1}(\lambda)-o(1)\). Finally, adding or subtracting a power of 2 modulo \(2^n\) changes at most two transitions: the carry or borrow flips a constant run and its endpoint, leaving the interior transition count unchanged. Therefore an expansion of signed weight \(w\) has at most \(2w\) transitions. Adjustment by one from the reciprocal prefix changes at most two, proving (1).

## All words in a family of cofactor blocks

Suppose \(a=|c|>1\) is multiplicatively independent of 2, and choose \(K\to\infty\) with \(K=o(n)\). Form \(K\) consecutive \(n\)-bit blocks from the residues
\[
 \begin{cases}
 a^kQ\bmod2^n, &c<0,\\
 (a^kQ-1)\bmod2^n,&c>0,\ k\text{ even},\\
 \text{the }n\text{-bit complement of }(a^kQ-1)\bmod2^n,&c>0,\ k\text{ odd},
 \end{cases}
 \qquad 0\le k<K .
\]
For any fixed binary word \(w\), its lower limiting frequency in their concatenation is at least
\[
             \rho\,2^{-|w|},\qquad
             \rho=\liminf\frac{\log\min(Kn,T)}{\log M}.
 \tag{2}
\]
In ordinary early rows \(n<p\le n^{1+o(1)}\) with \(\operatorname{ord}_p(2)=p^{1-o(1)}\), one may take \(K=\lfloor n/\exp(\sqrt{\log n})\rfloor\); then \(\rho=1\) and the word frequencies converge to the uniform ones. More generally for ordinary \(p\le n^C\) and \(\operatorname{ord}_p(2)\ge p^\kappa\), this \(K\) gives \(\rho\ge\min(1/C,(1+\kappa)/2)\), capped at 1. Formula (2) itself also handles high-order Wieferich witnesses by their actual order \(T\).

To compare these blocks with the first \(Kn\) reciprocal bits, set \(\ell_k=\lfloor a^{k+1}/M\rfloor\). The \(k\)-th actual reciprocal block is \(\lfloor 2^n\{2^{kn}/M\}\rfloor\). Since \(2^n\equiv-c\bmod M\), for \(c<0\) this is congruent to \(a^kQ+\ell_k\bmod2^n\). For \(c>0\) it is congruent to \(a^kQ-1-\ell_k\) at even \(k\), and its complement has that congruence at odd \(k\). The complement identity uses \((a,M)=1\), so \(a^{k+1}/M\) is not integral. The correction occupies \(O_c(k+1)\) low digits. Any propagation above them stops within \(L\) additional digits: a reciprocal orbit point has remainder strictly between 0 and \(M\), hence cannot begin with \(L\) zeros or \(L\) ones. Thus changes are confined to a suffix of length \(O_c(k+L+1)\). For word length \(b\), the resulting frequency discrepancy is \(O_c((K+L+b)/n)\), since starts affected by one suffix lie in that suffix extended by at most \(b-1\) positions. This also accounts for ends of the concatenation.

Now periodically extend the first \(Kn\) actual bits and take the exactly shift-invariant empirical measure on the binary shift over all \(Kn\) start positions. Its length-\(L\) entropy is at least \(\log\min(Kn,T)-\log 2-o(1)\) in natural units: the orbit entropy bound applies before cyclic wrap, and at most \(L-1\) starts change their \(L\)-windows, costing \(O(L^2/(Kn)+H_2(L/(Kn)))=o(1)\). Stationarity makes normalized block entropies nonincreasing, so each fixed-length entropy per bit in a subsequential symbolic limit is at least \(\rho\log 2\). Binary evaluation to the circle has fibers of size at most two and does not lose entropy. Its image limit is invariant under multiplication by 2 and by \(-c\): the actual measure on orbit points has the first invariance up to \(1/(Kn)\), and multiplication by \(-c\) advances the orbit by \(n\), costing at most \(1/K\). The cyclic symbolic measures have the same circle limits by fixed-prefix comparison. In particular the image is invariant under multiplication by \(a^2\).

By the [Rudolph–Johnson entropy rigidity theorem](https://math.huji.ac.il/~elon/Publications/Effective_Furst.pdf), in the joint ergodic decomposition every component of positive doubling entropy is Lebesgue. Entropy is affine and at most \(\log2\) on each component, so the limit has Lebesgue mass at least \(\rho\). Use the interior of the dyadic word interval and Portmanteau to get (2), without assuming the limit gives zero mass to all dyadic endpoints. The conclusion is a necessary digital constraint on every such actual witness, not a proof that none exists.

## Growing words at near-full order

For example if \(p\le n(\log n)^B\) and \(\operatorname{ord}_p(2)\ge p/(\log p)^A\) at ordinary square witnesses, choose \(K=\lfloor n/(\log n)^D\rfloor\) for fixed positive \(D\). Then \(\log\min(Kn,T)/\log M=1-O(\log\log n/\log n)\). The stationary length-\(L\) entropy bound and Pinsker's inequality show that the entire distribution of words of length \(b=o(\log n/\log\log n)\) tends in total variation to the uniform distribution on \(2^b\) words: the entropy deficit is \(O(b\log\log n/\log n)+o(1)\), and the nominal block transfer costs \(O((K+L+b)/n)=o(1)\). This last quantitative statement uses finite entropy only, not measure rigidity.
