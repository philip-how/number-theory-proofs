# Prime-rank windows for actual shifted factorial square owners

*AI-assisted proof note for Erdős #1102. The windows may be arbitrarily far away in prime rank, but they do not cover all eligible primes of a row.*

Fix a finite menu of nonzero shifts \(c\) and a depth \(e\ge1\). On integer rows \(X\le n\le 2X\), choose any collection of primes \(p>n\) for each row. For each \(p\) view its membership as a disjoint union of consecutive row intervals. Let \(J\) be the total number of nonempty intervals and \(T\) the sum of their integer lengths. Assume every chosen prime has \(\log p\ge U\ge\log X\). The number \(I\) of actual chosen pairs \((n,p)\) with \(p^e\mid n!+c\) for some shift in the menu satisfies
\[
 I\ll J+\frac{T}{H}+\frac{H^4\log(2H)}{eU}
 \tag{1}
\]
for \(2\le H\le X\), with constants depending only on the menu. This counts the first and isolated contacts as well as repeated ones. It is a conversion of the [averaged triple-resultant estimate](factorial-residue-fibre-average.md) to arbitrary row-membership data, rather than a new bound on the unrestricted factorial fibre.

In particular, if the lists have at most \(K\) entries per row, \(J=o(X)\), and \(U\ll X\log X\), then
\[
     K=o\left((e XU/\log X)^{1/4}\right)
 \tag{2}
\]
suffices to avoid every listed actual owner on all but \(o(X)\) rows for fixed \(e\). In the basic case this is \(K=o(X^{1/4})\). If all primes are at least \(\exp(X^\beta)\), it is \(K=o(X^{(1+\beta)/4}/(\log X)^{1/4})\). At still larger prime heights the simple transfer-size estimate \(I\ll J+T\log X/(eU)\) can be stronger.

## Proof of (1)

For each membership interval order its actual visits \(n\) and choose one witnessing shift at each visit. For a fixed finite menu, split each list by position modulo a sufficiently large fixed integer, so consecutive visits in a sublist are separated by at least that integer. The first two visits in each sublist cost \(O(J)\). The sum of spans of its consecutive triples is at most twice its length. Summing over the bounded number of sublists, triples of span above \(H\) therefore cost \(O(T/H)\).

Write a short triple as \(n,n+h,n+h+k\), with labels \(c_0,c_1,c_2\). Put \(P_h(z)=\prod_{i=1}^h(z+i)\). The two transfer polynomials
\[
 c_0P_h(z)-c_1,\qquad c_1P_k(z+h)-c_2
\]
have a common root at \(z=n\bmod p^e\). Their resultant is nonzero for the chosen minimum gaps, by disjoint complex root disks as in the [averaged fibre proof](factorial-residue-fibre-average.md). Its log absolute value is \(O(hk\log(2H))\). Each distinct physical starting row at one \(p\) charges at least \(e\) to its \(p\)-valuation: the starts are different modulo \(p\) and the evaluation quotient of the local multiplication map has an independent factor \(\mathbb Z/p^e\mathbb Z\) at each start. Thus for fixed gaps and labels, summing over the genuine disjoint starts and all primes costs \(O(hk\log(2H)/(eU))\) using the total resultant size. Summing \(h+k\le H\) gives the last term of (1). For the separate transfer-size bound just use each adjacent pair: \(|c_0P_h(n)-c_1|\) is nonzero on large rows and has log size at most \(h\log(2X)+O(1)\), forcing \(h\gg eU/\log X\).

## Prime slots and arbitrary changing lists

Write \(p_j\) for the \(j\)-th prime. On a block \([X,2X]\) choose any \(L\) blocks of consecutive offsets with total \(K\) slots, and select the valid \(p_{r(n)+v}>n\) with \(v\) in those blocks. Neither the offsets nor the rank center \(r(n)\) is required to be small. We have \(T\le K(X+1)\) and
\[
 J\le K+L\sum_{X<n\le2X}|r(n)-r(n-1)|.
\]
Translation by \(v\) introduces at most \(L|v|\) new indices. Deleting \(p\le n\) cannot introduce any new interval. In particular \(r(n)=\pi(\lambda n)\) for fixed \(\lambda>0\), with \(L=o(\log X)\), qualifies whenever \(K=o(X^{1/4})\). This can cover arbitrarily shifted blocks of actual prime ranks, unlike proximity results in ordinary prime size. For truly arbitrary possibly nonmonotone chosen lists \(S_n\), the relevant quantity is exactly \(J=|S_X|+\sum_{n>X}|S_n\setminus S_{n-1}|\); thus the result also covers lists frozen in blocks for reasons unrelated to prime rank.

For a single shift \(c\), one can give a critical-scale constant. Suppose \(\log U/\log X\to\beta\in[0,1]\), set \(B_X=(XU/\log X)^{1/4}\), and assume \(T\le(\kappa+o(1))XB_X\), \(J=o(X)\). For a single shift all transfers are \(P_h-1\). It is irreducible: if monic integer polynomials \(A,B\) of positive degree multiplied to \(P_h-1\), then \(A+B\) would vanish at \(-1,\ldots,-h\) while having degree less than \(h\) and being nonzero. Consecutive transfers have disjoint roots and resultant log bounded by \(hk\log(h+k+1)\), as in the [corridor resultant lemma](shifted-factorial-prime-hit-corridors.md). Thus all genuine triples of span \(s\) have capacity at most \(s(s^2-1)\log(s+1)/(6eU)\). Count each triple with
\[
                 1\le s/H+(1-s/H)_+ .
\]
The linear part costs \(2T/H\) and the remaining weighted capacity has integral factor \(\int_0^1(1-x)x^3\,dx=1/20\). Taking \(H\sim h_0B_X\) gives
\[
 \limsup I/X\le 2\kappa/h_0+(1+\beta)h_0^4/(480e).
\]
Optimizing gives a positive proportion of rows avoiding all chosen primes if \(\kappa<[(2/5)^5\,240e/(1+\beta)]^{1/4}\). For genuine squares this is \((15360/(3125(1+\beta)))^{1/4}\), about \(1.489\) at \(\beta=0\). Arbitrary exponent depths in this formula are fixed.

## Mixed heights

For \(0<\theta<1/4\) put
\[
 T_\theta=\sum_{\text{membership intervals at }p}
      (\text{length})(\log X/\log p)^\theta .
\]
Classify triples at \(p\) as short through \(H_p=H(\log p/\log X)^\theta\). Long triples cost \(O(T_\theta/H)\). A short triple of span \(s\) can be charged against a minimum log-prime of \(\log X\max(1,(s/H)^{1/\theta})\). Since
\[
 \sum_{s\le X}s^3\min(1,(H/s)^{1/\theta})\ll_\theta H^4 ,
\]
the same resultant count gives \(I\ll_\theta J+T_\theta/H+H^4/e\). Thus \(T_\theta=o(X^{5/4})\), \(J=o(X)\) clear the chosen owners without a dyadic partition over prime height. At \(\theta=1/4\) this argument incurs a logarithmic loss.

The [stationary harmonic congruence](factorial-stationary-congruences.md) allows the analogous argument with adjacent pairs instead of triples, when genuine contacts also share a specified harmonic digit at each prime. One uses \(H^3\) in the fixed- or mixed-height error and \(\theta<1/3\). That extra restriction is not known for generic singleton owners. The bounds here do not give the squarefreeness of any fixed factorial translate infinitely often.


## Extensions: polynomial shifts and square-depth reflection

For every fixed nonzero \(f\in\mathbb Z[T]\), (1), (2), and the unreflected weighted critical scale hold for actual \(p^e\mid n!+f(n)\). The relevant transfer is \(A_h(z)=f(z)P_h(z)-f(z+h)\). The polynomially normalized averaged argument appears in the [factorial fibre note](factorial-residue-fibre-average.md); here it gives the uniform prime-index and critical-scale conclusions. To check the nonvanishing needed for the weighted refinement, choose fixed small disjoint disks covering the distinct roots of \(f\) and the integers \(-1,\ldots,-h\), merging coincident centers. On each boundary \(P_h(z)\) has factorial-size lower bound (after the nearest integer, the ordered distances grow at least linearly in the distance index), while \(|f(z+h)/f(z)|\ll_f(1+h)^{\deg f}\). Rouché confines the roots of \(A_h\) to these disks. Comparing with the translated \(A_k(z+h)\), the only overlapping centers for large \(h,k\) are \(z=-h+j_0\) with a nonnegative integer root \(j_0\) of \(f\). There put \(w=z+h\) and divide \(A_h\) by \(w-j_0\). The first term \(f(w-h)\prod_{0\le j<h,\ j\ne j_0}(w-j)\) dominates \(f(w)/(w-j_0)\) on the whole small disk for large \(h\). Thus the only root there is \(w=j_0\), whereas \(A_k(j_0)=-f(j_0+k)\ne0\). The resultant's log bound is
\[
 (h+\deg f)(k+\deg f)\log(h+k+O_f(1))+O_f(h+k),
\]
with the same leading short-span capacity as before. Each fixed small adjacent gap below the separation threshold costs \(O_f(1)\) starts per eligible prime by the degree of its transfer, and can affect only two consecutive triples. This is \(O_f(J)\); it leaves the leading long-span coefficient \(2T/H\) unchanged.

For a **constant** shift and \(e\ge2\) there is an additional gain. If \(h,k\) are even, reflecting \(z\mapsto-z-h-k-1\) swaps the transfer pair for \((h,k)\) with the pair for \((k,h)\), up to signs, so both orientations can be charged to one resultant. The reflected physical starts lie in \([-p,-1]\) and ordinary starts in \([1,p-1]\). Within each orientation the starts have distinct residues modulo \(p\). If two starts share a residue, their distance is exactly \(p\); the following local charge prevents loss of the gain for genuine square hits.

Over the algebraically closed \(p\)-adic field, let two monic integral transfer polynomials vanish to depth \(e\) at \(n\) and \(n-p\), with nonzero resultant. For valuation levels \(0<u<1\) the two root balls agree. Let \(a(u),b(u)\) be their respective polynomial root counts, including multiplicities, and \(A_0,B_0\) their integrals over \((0,1)\). Both are at least two: if, for instance, \(A_0<e\) then each of the two disjoint branches above level one has a root from the first polynomial. Otherwise \(A_0\ge e\ge2\). The common cross-root contribution is at least \(\int ab\ge A_0B_0\) by monotonicity and Chebyshev's integral inequality. Each branch adds at least \((e-\max(A_0,B_0))_+\): for two nonincreasing integer-valued root count functions the integral of their product is at least the minimum of their integrals, since their nonzero supports are initial intervals. Ultrametricity makes these integrals lower bounds for the sums of cross-root valuations. The total in the common residue class is therefore at least \(A_0B_0+2(e-\max(A_0,B_0))_+\ge2e\). Distinct residue classes use disjoint root contributions. This charges each reflected or unreflected real start its full depth.

Even-even gaps give one quarter of the weighted short-span sum, and pairing their off-diagonal terms halves that quarter; the diagonal is lower order. Thus for a constant shift and \(e\ge2\), the last leading coefficient \((1+\beta)/(480e)\) improves by factor \(7/8\). For squares this raises the critical threshold to \((15360\cdot 8/[3125\cdot7(1+\beta)])^{1/4}\) (about \(1.540\) at \(\beta=0\)). No such reflection identity is asserted for general polynomial shifts.

On prime physical rows all gaps are even. For example take center \(r(n)=\pi(\lambda n)+R_X\) with fixed \(0<\lambda<1/2\) and arbitrary rank offset \(R_X\), and select the next \(K\sim\kappa X^{1/4}/(\log X)^{5/4}\) slots with \(p>n\). Then \(J\le(\lambda+o(1))X/\log X\) and \(T\le K(X+1)\). With \(H\sim h_0(X/\log X)^{1/4}\) the short-span capacity is one eighth of the unreflected unrestricted-gap expression (one quarter for even-even gaps and one half by reflection). Consequently
\[
 \limsup \frac{I}{X/\log X}\le
   2\lambda+2\kappa/h_0+h_0^4/(3840e).
\]
For sufficiently small fixed \(\kappa>0\), a positive proportion of prime rows avoid all of their selected owners. The restriction on the rank center lowers the first-contact cost; this does not apply to an unrestricted list of all possible primes.
