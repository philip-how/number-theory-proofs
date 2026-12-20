# Adaptive factorial prime bands with arbitrary shift menus

*AI-assisted proof note. The conclusion counts real factorial divisors in selected bands. It does not control an unrestricted isolated square divisor of a fixed translate.*

Let \(E\) be a finite set of nonzero integers, put \(C=\max_{e\in E}|e|\), and define
\[
 K=\min\left\{k\ge1:\prod_{i=1}^{k}(i-\tfrac12)>C\right\},
 \qquad
 J_*=\bigl|\{(e_2/e_1,e_3/e_2):e_i\in E\}\bigr|.
\]
Here \(K\ll1+\log(2C)/\log\log(3C)\), and \(J_*\le |E|^3\). For each prime \(p\ge P_0>2C\) choose any finite collection of **disjoint** integer row intervals \(I\subset[0,p-1]\). Different primes can use overlapping row intervals. Each pair \((p,I)\) has its own depth \(d_{p,I}\ge1\) and its own unit target \(t_{p,I}\bmod p^{d_{p,I}}\), constant within that interval. Count hits
\[
                         n!\in t_{p,I}E\pmod {p^{d_{p,I}}},\qquad n\in I .
\]
For any integer \(H\ge K\), write \(N_{p,I}=|I|\). The weighted number of hits, with weight \(d_{p,I}\log p\) per hit, is
\[
 \ll K\sum_{(p,I)}d_{p,I}\log p\,(1+N_{p,I}/H)
             +J_* H^4\log(2H).                                      \tag{1}
\]
Consequently if there are \(M\) prime–interval pairs and each depth is at least \(d_0\), the unweighted bound is
\[
 \ll K M +\frac K H\sum_{(p,I)}N_{p,I}
      +\frac{J_*H^4\log(2H)}{d_0\log P_0}.                             \tag{2}
\]
The absolute constants are independent of the menu and target choices. For a geometric progression menu the number of ratio pairs can be only \(O(|E|^2)\). For \(E=\{-1,1\}\) this recovers a version of the earlier [adaptive prime-band estimate](factorial-adaptive-prime-band-packets.md); the point here is that large menus and arbitrary, separately chosen unit targets are allowed.

## Coprimality for two adjacent long gaps

Three hits at \(n,n+a,n+a+b\) in one interval, with menu multipliers \(e_1,e_2,e_3\), give
\[
 P_a(n)=e_2/e_1,\qquad P_b(n+a)=e_3/e_2
                   \pmod {p^{d_{p,I}}},\qquad P_j(T)=\prod_{i=1}^j(T+i).
\]
The same equations, viewed over \(\mathbb C\), have no common root if both gaps \(a,b\ge K\). In fact set \(w=T+a+1/2\). If \(\Re w\ge0\), the right-hand product has modulus at least \(\prod_{i=1}^b(i-1/2)>C\). If \(\Re w\le0\), the left-hand product has modulus at least \(\prod_{i=1}^a(i-1/2)>C\). Each proposed ratio has modulus at most \(C\).

For each pair of ratios use the two primitive integral polynomials obtained by clearing the two reduced denominators. Their coefficients before multiplying out the factorial products use numerators and denominators of absolute size at most \(C\). Put \(a+b\le H\). A root of \(P_a(T)=e_2/e_1\) lies within \(C^{1/a}\) of one of \(-1,\ldots,-a\), and \(C^{1/a}\le K\le a\) since \(C<K^K\). Thus all its roots have modulus at most \(2a\), and the nonzero resultant \(R\) satisfies
\[
                  \log|R|\ll ab\log(2H)+(a+b)\log(2C).
\]
This follows by evaluating the second polynomial at the roots of the first, including the first leading coefficient to the power \(b\). More precisely the coefficient loss is at most \(b\,h(e_2/e_1)+a(h(e_3/e_2)+\log2)\), where \(h\) is the log of the larger reduced numerator magnitude and denominator. These weights may be summed over the actual ratio pairs rather than over a full cube of shifts. Summing over the two gaps with total span at most \(H\) gives \(O(H^4\log(2H))\) for each ratio pair, since \(\log(2C)\ll H\log(2H)\).

## Charging actual rows and skipping short gaps

For fixed gaps, fixed ratios and a prime \(p\), each distinct actual starting row consumes \(d_{p,I}\) units of \(p\)-valuation of the resultant. To see this with varying depths in disjoint intervals, use the Sylvester coefficient map over \(\mathbb Z_p\) and replace its first \(r\) coordinate rows by evaluations at the \(r\) distinct starting indices. The corresponding Vandermonde determinant is a unit (the indices are physical rows \(<p\)); there are at most as many indices as the polynomial degree, by reduction modulo \(p\) and the unit leading coefficient. Each replaced row consists of multiples of \(p^{d_{p,I}}\) for its own interval. This charges the sum of all depths, not just the number of pairs of gap parameters. Summing each prime valuation weighted by \(\log p\) is at most \(\log|R|\).

For each \((p,I)\) interlace the increasing list of hits into \(K\) lists by rank modulo \(K\). Thus consecutive hits of any list differ by at least \(K\). Partition \(I\) into blocks of at most \(H\) rows. In each list and block, set aside the first two hits and charge every remaining hit to its two predecessor gaps in the same list and block. These are genuine short triples with the required long-enough gaps, and their starts do not duplicate across the charges at the same prime. The set-aside cost gives the first term of (1) and the resultant budget gives the second. If \(H<2K\), each list in a block has at most two hits and only the set-aside cost is needed. In the case of different bounds on the two gaps, say \(a\le A,\ b\le B\), one can instead discard triples with a larger gap at a set-aside cost \(O(KN_{p,I}(1/A+1/B))\) per window, and use the sharper total
\[
             O\bigl(J_*(A^2B^2\log(2(A+B))+AB(A+B)\log(2C))\bigr).
\]

## Adaptively chosen bands and moving shifts

Divide \(X<n\le2X\) into packets of \(H\) rows. Each packet may have its own list of \(B\) candidate primes and a separate target \(t_p\) for each candidate prime. In particular, it may have an arbitrary shared, row-independent integer base \(c\) in that packet and test \(n!+ce\), \(e\in E\), by taking \(t_p=-c\); primes dividing \(c\) cannot be owners at physical rows. One can choose the packets' lists and targets after seeing the factorial values. Subject only to the stated restrictions, (2) bounds the number of rows with a hit by
\[
          O\!\left(\frac{KXB}{H}+\frac{J_*H^4\log(2H)}{d_0\log X}\right)
\]
when \(p>X\). In particular let \(E\) consist of all nonzero integers of magnitude at most \(X^\kappa\), with \(0<\kappa<1/3\). Choose \(H=\lfloor X^h\rfloor\) for \(0<h<(1-3\kappa)/4\), and in each packet choose any fixed bounded number of intervals of prime values of length \(H\). The uniform [interval prime upper bound](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) gives \(B\ll_h H/\log X\), and \(K=O_\kappa(\log X/\log\log X)\). Both terms are \(o(X)\). This clears all shifts in the menu within those adaptively chosen intervals on a density-one set of rows, even at depth one. It does not clear a full medium-prime band.
