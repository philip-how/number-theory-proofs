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

## Unconditional near-linear ordinary prime range

The tame-order assumption in the preceding example can be dropped. Suppose \(n<p\le n(\log n)^B\), \(M=p^2\), and \(p\) is ordinary. Keep \(K=\lfloor n/(\log n)^D\rfloor\) and \(N=Kn\). If \(T\le N/\log n\), the first \(N\) orbit points differ in total variation by at most \(T/N\) from a uniform period. Every residue of the orbit modulo \(p\) has all its \(p\) lifts modulo \(p^2\) in the full orbit: its kernel above \(1\) has order \(p\), since \(T=p\operatorname{ord}_p(2)\). Each set of lifts is a translate of the uniform \(p\)-grid, and its induced \(b\)-bit word distribution differs from uniform by at most \(2^b/p\) in total variation. If instead \(T>N/\log n\), then \(\log\min(N,T)\ge 2\log n-(D+1)\log\log n-O(1)\). This gives the same entropy deficit and Pinsker estimate as above, with no lower bound on the tame order. In both cases the discrepancy between true reciprocal blocks and nominal cofactor blocks is \(O_c((K+L+b)/n)\). Consequently the nominal portfolio has asymptotically uniform \(b\)-word distribution for \(b=o(\log n/\log\log n)\), for **every** ordinary square witness in the indicated range.

## Effective word floors in shorter portfolios for the shifts \(\pm3\)

Take \(c\in\{-3,3\}\), \(K=\lfloor\log M\rfloor\), and \(R=\lfloor\sqrt{\log M}\rfloor\). Let \(I\) be any interval of \(W\ge n^\alpha\) consecutive start positions in each block (\(0<\alpha\le1\)). Use only even-indexed or only odd-indexed blocks if desired. More precisely, for a fixed \(\epsilon\in\{0,1\}\) consider starts \((2k+\epsilon)n+i\), \(0\le k<K\), \(i\in I\), in the true reciprocal orbit. Define
\[
 \rho_I=\liminf_{n\to\infty}
 \frac{\log(KW)-\log(1+2Kn/T)}{\log M}.
\]
If \(\rho_I>0\), choose constants \(0<\rho<\rho_I\), \(0<\delta\le\rho/20\). Uniformly over words of length \(b\le(\delta/16)\log_2\log M\), the frequency in the corresponding nominal cofactor blocks at these starts is at least
\[
                      (\rho-3\delta-o(1))\,2^{-b}.
\]
One may omit words crossing the edge of a block. In particular, for early ordinary witnesses with \(n<p\le n^C\), \(T\ge p>n\), so \(\rho_I\ge\alpha/(2C)\) uniformly in the location of \(I\). The result also applies when the order is Wieferich, provided the displayed entropy ratio stays positive.

To prove the floor, let \(\mu\) be the empirical circle measure on the selected true orbit points. A dyadic interval of width \(2^{-L}<1/M\) meets at most one orbit residue. Since the selected exponents are distinct and lie in an interval of length at most \(2Kn\), no residue contributes more than \(1+2Kn/T\) starts. Thus the entropy at \(2^L\) satisfies the hypothesis with coefficient \(\rho\) for sufficiently large \(M\). Apply [Bourgain, Lindenstrauss, Michel and Venkatesh, Theorem 3.2](https://www.math.ias.edu/~akshay/research/blmv.pdf) with multipliers 2 and 9 and time bound \(R\). For each nonnegative \(C^1\) function \(f\), some \(s\le L,\ t\le R\) give
\[
 (2^s9^t)_*\mu(f)\ge(\rho-3\delta)\int f\,dx-O(R^{-\delta/2}\|f'\|_2).
\]
The theorem's entropy-scale restrictions on the fixed \(\delta\) and on \(R\) hold for all sufficiently large \(M\). Here \(9=2^{2n}\bmod M\), so this push changes the empirical average of \(0\le f\le1\) by at most \(O(L/W+R/K)\): shift the start within \(I\) by \(s\), and the block index by \(t\). Smooth the indicator from below in the target interval of width \(2^{-b}\), using transition regions of relative width \(\eta=(\log M)^{-\delta/16}\). Then \(\int f\ge(1-O(\eta))2^{-b}\) and \(\|f'\|_2\le\|f'\|_\infty=O(2^b/\eta)\); the theorem's error is \(O((\log M)^{-\delta/8})=o(2^{-b})\). The two push errors are also \(o(2^{-b})\). The suffix comparison above changes at most \(O((K+L+b)/W)=o(2^{-b})\) of the starts. For the complemented odd blocks the same uniform floor follows by complementing the target word. These are aggregate digit restrictions: they do not by themselves establish an exclusion or normality of an individual cofactor.

## Effective full distributions from the ordinary lift

An elementary exponential-sum argument gives longer words or smaller portfolios in the ordinary case. For any \(N\) and any interval \(J\subset\mathbb R/\mathbb Z\), the reciprocal orbit modulo \(p^2\) satisfies
\[
 \left|\frac{\#\{0\le j<N:\{2^j/p^2\}\in J\}}{N}-|J|\right|
       \ll \frac1p+\frac{p(\log p)^2}{N}.
\]
In fact put \(d=\operatorname{ord}_p(2)\) and \(2^d=1+pz\bmod p^2\), with \(p\nmid z\). For every \(1\le h<p\), split the exponential sum of frequency \(h\) into \(j=r+dt\), \(0\le r<d\). Each resulting sum is geometric in \(t\) with step \(\exp(2\pi i h z2^r/p)\), so it is bounded by \(O(p/\|h z 2^r\|_p)\), where the denominator is the distance to the nearest multiple of \(p\). The nonzero residues \(h z2^r\bmod p\) are distinct, and summing these bounds gives \(O(p\log p)\), independently of the interval lengths in \(t\). Now apply the [Erdős–Turán discrepancy inequality](https://www.renyi.hu/~p_erdos/1948-03.pdf) with frequency cutoff \(p-1\). Summing over all \(2^b\) dyadic intervals gives total variation at most
\[
 O_c\!\left(2^b\left[\frac1p+\frac{p(\log p)^2}{Kn}\right]
                   +\frac{K+L+b}{n}\right)
\]
for the nominal cofactor portfolio at a genuine ordinary square witness, by the same suffix comparison. For example, if \(n<p\le n(\log n)^B\) and \(A>2\), choosing \(K=\lceil(\log n)^{B+A}\rceil\) gives full uniformity in total variation for \(b\le(A-2-\varepsilon)\log_2\log n\), for any fixed \(0<\varepsilon<A-2\). Choosing \(K=\lfloor n/(\log n)^D\rfloor\) instead gives uniformity through \(b=\lfloor\log_2p-(2B+D+3)\log_2\log n\rfloor\). These estimates do not require large tame order.
