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

## Square depth: removing the rank loss even at resonant gaps

The interlacing can be dispensed with at square depth on physical rows \(X\le n\le2X,\ p>n\), when \(C\le X^\kappa\) for a fixed \(\kappa<1\). Put \(W=|\{e'/e:e,e'\in E\}|\) and \(K_0\asymp1+\log(2C)/\log\log(3C)\) with a sufficiently large absolute constant. With \(d_{p,I}\ge d_0\ge2\), an alternative to (2) is
\[
 O_{\kappa,\varepsilon}\left(
  M+\frac{\sum N_{p,I}}{H}
   + \frac{J_*(H^4\log(2H)+H^3\log(2C))}{d_0\log P_0}
   + C^\varepsilon\min\{J_*K_0^2\sqrt C,\ W K_0^3\sqrt C,\ K_0^2 C^3\}
 \right).                                                         \tag{3}
\]
The last term can be omitted if \(d_0\ge3\). For a fixed finite menu the additive exception is \(O_E(1)\) on the whole dyad. This is a square-depth improvement; applying (3) at depth one is not justified.

**Common-root structure.** For two disjoint, ordered consecutive factor blocks, prescribe any nonzero rational product in each. If \(z,z'\) are simultaneous complex roots, then
\[
 |z+i|^2-|z'+i|^2
   =2i(\operatorname{Re}z-\operatorname{Re}z')+|z|^2-|z'|^2 .
\]
Unless this linear function is identically zero, equality of product magnitudes on a block requires a zero in its index interval: a constant strict sign throughout the interval is impossible, and a singleton block requires a zero at its index. Two ordered disjoint intervals cannot both contain that zero. Thus all common roots have the same real part and absolute value. The rational gcd is either constant, linear, or an irreducible imaginary quadratic. It is squarefree: the derivative of each product has only real roots, confined to the interior of its own block of real roots, and those interiors are disjoint. Nontrivial common factors are possible: for gaps \(2,3\) and ratios \(-18,-120\) the gcd is \(T^2+3T+20\).

Use primitive integral polynomials for the cleared ratios and a primitive common factor \(L\) of positive leading coefficient \(d\), with \(L=1\) in the coprime case. By Gauss's lemma \(d\) divides both reduced denominators. A common real root is rational and no closer than \(1/C\) to an integer unless it equals that integer; it cannot equal a factor center because neither product is zero. A common nonreal root has imaginary part at least \(1/(2C)\). For the sorted distances from \(z\) to \(a\) consecutive integer centers, distance \(j\) is at least \((j-1)/2\) for \(j\ge2\). Thus a common root forces \((a-1)!\le 2^a C^2\), and likewise for \(b\), so both gaps are at most \(K_0\). For each fixed first ratio and pair of gaps, any of its at most \(a\) roots specifies the second ratio, and conversely. Hence the total exceptional pairs of gap lengths and ratios is \(O(\min(J_*K_0^2,W K_0^3))\).

**Charging the quotient.** Divide by \(L\) and use the nonzero resultant of the two complementary polynomials. Its log height is \(O(ab\log(2H)+(a+b)\log(2C))\): factor the resultant into leading-coefficient powers and pairwise distances of the two root sets, whose elements have magnitude \(O(H+C^{1/a})\) and \(O(H+C^{1/b})\), respectively. If \(p^{d_{p,I}}\mid F(n),G(n)\) but not \(p^{d_{p,I}}\mid L(n)\), the quotient polynomials both vanish to depth at least \(d_{p,I}-v_p(L(n))\). At a linear common factor \(v_p(L(n))\le1\) for large \(X\); at a quadratic factor \(v_p(L(n))\le2\), since the value is \(O(\sqrt C X^2)=o(X^3)\), as seen below. These starts therefore charge at least \(d_{p,I}/3\) to the complementary resultant. The same Vandermonde argument for ordinary consecutive triples within each block, without interlacing, accounts for the first three terms of (3).

**Actual full-depth common-factor exceptions.** For multipliers \(e_1,e_2,e_3\) giving the two ratios, let \(g\) be the gcd of the reduced denominators. If \(b_0\mid g\), then \(b_0^2\mid e_1\) and \(b_0\mid e_2\), by comparing valuations prime by prime along the three multipliers. In particular \(d\le g\le\sqrt C\). A linear factor has root of magnitude \(O(C+K_0)\) and hence nonzero value \(O(\sqrt C X)=o(X^2)\) on the dyad. A quadratic common factor has nonreal roots, so both gaps are at least two. Its roots have magnitude \(O(K_0+\sqrt C)\); thus \(L(n)\asymp dX^2>0\) and its negative discriminant satisfies \(|\Delta|\ll C^2\). In particular \(p^3\nmid L(n)\).

If \(p^2\mid L(n)\), write \(L(T)=dT^2+bT+c\) and \(L(n)=k p^2\) with \(1\le k\ll d\). Then \(x=2dn+b\) and \(p\) satisfy \(x^2-4dk\,p^2=\Delta\). For fixed \(k\), if \(4dk\) is square, factoring the difference of squares gives \(O(\tau(|\Delta|))\) solutions. Otherwise the algebraic integer \(x+p\sqrt{4dk}\) generates an ideal of absolute norm \(|\Delta|\) in the real quadratic field. There are at most \(\tau(|\Delta|)\) such ideals by prime ideal factorization. For each ideal its generators differ by units; here the positive real value is between fixed absolute multiples of \(dX\), because \(x\asymp dX\) and \(x^2-\Delta=4dk\,p^2\). A positive unit of real value \(>1\) is at least the golden ratio (use its integral trace and norm \(\pm1\)), so only \(O(1)\) generators per ideal occur. Thus there are \(O_\varepsilon(d C^\varepsilon)\) actual square starts per exceptional gap and ratio pair, without using primality.

The trivial bounds for the sum of \(d\) use \(d\le\sqrt C\) and the exceptional-pair counts above. Alternatively, summing \(g=\sum_{b_0\mid g}\varphi(b_0)\) over all triples of multipliers with absolute value at most \(C\) costs at most
\[
             \sum_{b_0\ge1}\varphi(b_0)\,O(C^3/b_0^3)\ll C^3,
\]
using \(b_0^2\mid e_1,\ b_0\mid e_2\). Each ratio pair may use any one representative triple. This proves the last term of (3). If one ratio is integral, \(d=1\) and even the quadratic square exception disappears for large \(X\): the only possible \(k\) is 1, and \((2n+b-2p)(2n+b+2p)=\Delta\) has a factor \(\gg X\), whereas \(|\Delta|\ll C\) for monic \(L\).

For example, take \(E\) to be all nonzero integers of magnitude at most \(X^\kappa\), with \(0<\kappa<1/3\), and \(H=\lfloor X^h\rfloor\) with \(0<h<(1-3\kappa)/4\). On each row packet of length \(H\), choose \(o(\log X)\) prime intervals of length \(H\) above \(X\) (and retain physical rows \(n<p\)). Their prime count per packet is \(o(H)\) by the interval upper-bound sieve. For small enough \(\varepsilon\), all the terms of (3) are \(o(X)\), using \(J_*\le O(C^3)\) and the \(K_0^2C^3\) bound for the additive term. Thus all shifts at the selected targets avoid actual squares in those short intervals on a density-one set of rows. The larger menu of intervals relies on removing the rank loss, and this says nothing about squares outside the selected intervals.

## Counting all triples widens the critical aperture

For the square-depth argument, suppose each candidate prime–interval pair already has span at most \(H\). Write \(T_H\) for the sum of the last two terms of (3), with the same short-gap and depth bounds. The proof in that section bounds **all** triples in the selected windows by \(O(T_H)\): for fixed gaps and ratios, the three rows are determined by the starting row, with no duplication on a prime, and the same Vandermonde and common-factor accounting applies. If a window has \(m\) hits, its count of triples is \(\binom m3\). For \(m\ge3\), \(m\ll\binom m3^{1/3}\); Hölder's inequality therefore improves (3) in this situation to
\[
                           O(M+M^{2/3}T_H^{1/3}).                     \tag{4}
\]
In the first-power interlacing proof the same observation works with \(M\) replaced by \(KM\) and with only the original \(H^4\) resultant term, counting all triples of each rank class separately.

In the square-depth adaptive example let each row packet of span \(H\asymp X^{h+o(1)}\) have at most \(k=k(X)=o(\log X)\) prime intervals of length \(H\). The sieve gives \(M\ll_h Xk/\log X\) across all packets. For a fixed menu, (4) gives \(o(X)\) hit rows if
\[
                   H=o\!\left(X^{1/4}\sqrt{\log X/k}\right).
\]
More generally for the full menu \(0<|e|\le X^\kappa\), \(0<\kappa<1/3\), one can take \(H=o(X^{(1-3\kappa)/4}\sqrt{\log X/k})\) as long as its logarithm is comparable to \(\log X\). Indeed the exceptional term in (3) is \(o(X)\); and the resultant term is \(o(X(\log X/k)^2)\), precisely what (4) needs. This modest logarithmic gain uses the actual triple count rather than treating each triple as costing at most one extra hit.
