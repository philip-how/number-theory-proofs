# Conditional squarefree density laws from Wieferich rank counts

*Research note, 17 December 2026. AI-assisted derivation. The Wieferich-count assumptions below are not established. The effective size bound for individual repeated factors uses the independently checked rational abc theorem.*

Fix \(a\ge1\), put \(B=2^{2^{a-1}}\), and assume the Fermat seed \(B+1\) is squarefree. For odd \(m\), study \(B^m+1\). Let \(E_a(Y)\) count base-2 Wieferich primes \(p\le Y\) with \(\operatorname{ord}_p(2)=2^a d\) for an odd \(d\). Call such \(d\)'s *bad ranks* (count each rank only once). Let \(\delta_-,\delta_+\) be the lower and upper relative natural densities of odd primes \(r\) that are **not** bad ranks. Let \(h_-,h_+\) be the lower and upper limits of their reciprocal sum through \(X\), divided by \(\log\log X\).

Suppose
\[
 E_a(Y)=O_a\!\left(\frac{\log Y\,\log_4Y}{\log_2Y}\right),
\]
with iterated natural logarithms. For every fixed \(k\ge1\), the lower and upper relative natural densities of squarefree \(B^m+1\) on the odd rows with \(\Omega(m)=k\) are bounded below and above respectively by
\[
 \delta_- h_-^{k-1}\quad\text{and}\quad \delta_+h_+^{k-1}.
\]
In particular, if the good prime ranks have relative density \(\delta\), those rows have squarefree density exactly \(\delta^k\). If the displayed count is little-oh instead of big-oh, that density is one.

## Reduction to bad ranks and ordinary cross-factors

A prime divisor \(p\) of \(B^m+1\) has order \(2^a d\) with \(d\mid m\), and LTE gives
\[
 v_p(B^m+1)=v_p(B^d+1)+v_p(m/d).
\]
The first term is at least two exactly when this prime is Wieferich. Thus bad ranks forbid their multiples. The other possible square factors have \(pd\mid m\), with \(p\) an ordinary exact-rank provider for \(d\) (including \(d=1\) at the seed). We show below that this second possibility has relative density zero on each fixed almost-prime layer.

The [checked effective rational abc inequality](https://math.mit.edu/~drew/abc/) on \(1+B^d=B^d+1\) implies, for any such Wieferich provider,
\[
 \log p\le (H_a+o(1))\frac d{\log_3d},\qquad
 H_a=3{,}200{,}000(\log 2)^2\,2^{a-1}.
\]
Indeed \(p^2\mid B^d+1\) incurs a log radical deficit of at least \(\log p\). In the checked statement, three iterated logarithms of the threshold on the log height equal \((3{,}200{,}000\log 2)/\eta+O(1)\) at saving \(\eta\). Taking \(\eta\) slightly above \((3{,}200{,}000\log 2)/\log_3 d\) gives the bound, and the constant \(\log 2\) in the radical cost does not affect the limit. Distinct ranks have distinct providers. Hence the count of bad ranks \(d\le X\) is \(O(X/\log X)\), or \(o(X/\log X)\) under the little-oh hypothesis. More precisely, if the limsup coefficient in the displayed hypothesis is \(C_a\), the limsup of the count divided by \(X/\log X\) is at most \(C_aH_a\). Thus \(C_aH_a<1\) ensures positive squarefree density on every fixed layer in the lower-density sense above.

## Counting on fixed almost-prime layers

The reference count is Landau's \((1+o(1))X(\log\log X)^{k-1}/((k-1)!\log X)\). Removing even rows or rows with \(m\le \sqrt X\) has a lower-order cost. For any fixed \(\epsilon>0\), apart from a lower-order set the product \(u\) of all the prime factors except the largest prime \(r\) is at most \(X^\epsilon\). Indeed a violation has at least one of the smaller factors \(q>X^{\epsilon/(k-1)}\), whose reciprocal sum up to \(X\) is \(O_\epsilon(1)\). Count \(r\ge X^{1/(2k)}\) by a prime upper bound \(O_k(X/(u\log X))\); the remaining reciprocal-factor sums cost at most \((\log\log X)^{k-2}\). For \(k=1\) the cofactor is 1.

*Bad composite divisors.* For a bad divisor \(d\mid m\) with \(\Omega(d)=j\ge2\), either it contains the largest prime factor or it does not. In the first case write \(m=dv\) and use the rank count \(O(X/(v\log X))\), valid since \(X/v\ge X^{1/(2k)}\), then sum over the \(k-j\) prime factors of \(v\) in reciprocal weights. In the second case fix \(d\) and the other \(k-j-1\) small factors, and count the largest prime by the same prime upper bound. Partial summation gives \(\sum_{d\le X,\ d\ {\rm bad}}1/d=O(\log\log X)\), so both cases cost at most \(O(X(\log\log X)^{k-j}/\log X)\). These are lower-order sets.

*Ordinary cross-factors.* For \(u\le X^\epsilon\), \(\epsilon<1/3\), if the cross-factor \(p=r\), then \(d\mid u\) as \(d<p\), and \(r\mid B^u+1\). The number of possible \(r\) summed over \(u\le X^\epsilon\) is \(O_a(X^{2\epsilon}/\log X)\) since \(m\) can first be restricted to \(m\ge X/(\log X)^2\) at lower-order cost, so \(\log r\gg\log X\). If \(p\ne r\), exact \(d<p\le r\) gives \(pd\mid u\). For \(d>1\) this uses at least two prime factors of \(u\), and \(\sum_p1/(pd)\) converges: \(p\mid B^d+1\) gives \(d\gg_a\log p\) for large \(p\), and each \(p\) has only one such \(d\). The finitely many seed primes with \(d=1\) cost lower order as fixed prime factors. A prime upper bound on \(r\) and reciprocal sums over the other small factors now give a lower-order set in all cases. This step is essential; merely excluding Wieferich ranks does not deterministically remove these cross-squares.

*Good prime factors.* Outside the preceding lower-order sets, a row is squarefree exactly when all its prime factors are good prime ranks. Choose the \(k-1\) small factors from good primes at most \(X^{\epsilon/(k-1)}\); their reciprocal product sum over unordered tuples is asymptotically the \((k-1)\)-st power of the reciprocal sum divided by \((k-1)!\) at the scale \((\log\log X)^{k-1}\), since equal pairs contribute a lower-order term from \(\sum_p1/p^2\). Restrict the largest good prime to \([\sqrt X,X/u]\); its lower count is \((\delta_--o(1))X/(u\log X)\) uniformly, from the definition of lower relative density. This gives the lower bound. For the upper bound discard the lower-order rows with \(u>X^\epsilon\), use \((\delta_++o(1))X/((1-\epsilon)u\log X)\) for the largest-prime count, and let \(\epsilon\downarrow0\). For \(k=1\) the statement follows directly from the rank and cross-factor criteria.

## Summable ranks and simultaneous natural density

A separate sufficient condition for a **positive natural density among all odd \(m\)** is
\[
 \sum_{\substack{p\ {\rm Wieferich}\\ \operatorname{ord}_p(2)=2^a d,\ d\ {\rm odd}}}\frac1d<\infty .
\]
Indeed the ordinary forbidden moduli \(pd\) have summable reciprocals too. The union of moduli consists of odd integers greater than 1 because the seed is squarefree. For any finite collection, interpret avoidance of divisibility on independent Haar \(q\)-adic valuation coordinates at the finitely many odd primes involved. The individual avoidance events are coordinatewise decreasing, so the product correlation inequality gives density at least the product of the individual \(1-1/m_0\) for the forbidden moduli \(m_0\). This product has a positive limit by summability. The infinite tail can change the finite densities by at most twice its reciprocal sum in upper relative density (use \(\lfloor X/m_0\rfloor\le X/m_0\) and normalize by the odd-row count), so the positive natural density exists. The same proof screens any fixed finite collection of squarefree seeds if the corresponding sums converge. The checked abc bound makes \(\sum 1/(\log p\,\log_4p)<\infty\) over the relevant Wieferich primes sufficient; even without abc, \(E_a(Y)\ll(\log Y)^{1-\epsilon}\) suffices by \(p\le B^d+1\).

For comparison, the classical random-quotient prediction \(W_2(Y)\sim\log\log Y\) is described by [Katz](https://web.math.princeton.edu/~nmk/wieferich37.pdf); it implies both sufficient count conditions above. It would even imply lower density at least \(1-\log2\) of squarefree Fermat numbers among their indices: every nonsquarefree \(2^{2^s}+1\) requires a distinct Wieferich prime of exact dyadic order \(2^{s+1}\), and for \(s\le S\) these primes are at most \(\sqrt{2^{2^S}+1}\). This last counting implication needs no abc. The prediction itself is not proved.

## A rank-specific version

For \(j\ge2\), let \(B_j(X)\) count exact bad ranks \(d\le X\) with \(\Omega(d)=j\). The general \(O(X/\log X)\) estimate for all ranks can be replaced, for the fixed \(k\)-layer conclusion, by the separate assumptions
\[
 B_j(X)=o\!\left(\frac{X(\log\log X)^{j-1}}{\log X}\right),\qquad 2\le j\le k.
\]
In the case where the largest factor lies inside \(d\), the \(j-1\) powers of \(\log\log X\) from the rank bound and the \(k-j\) powers from the other factors give a little-oh of the full row count. In the other case partial summation gives \(\sum_{d\le X,\ \Omega(d)=j,\ d\ {\rm bad}}1/d=o((\log\log X)^j)\), to combine with the \(k-j-1\) other small factors. The ordinary cross-factor argument is unchanged. Hence if a fixed almost-prime layer falls below the lower squarefree proportion predicted by the good prime ranks, some composite rank level \(2\le j\le k\) must have order of magnitude at least \(X(\log\log X)^{j-1}/\log X\) along a subsequence. By the individual size bound this would force a congruent-rank Wieferich count of order at least \(\log Y\,\log_4Y\,(\log_3Y)^{j-1}/\log_2Y\) along a subsequence. This is a necessary obstruction scale, not evidence that such a level exists.
