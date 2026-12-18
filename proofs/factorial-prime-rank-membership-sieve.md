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
