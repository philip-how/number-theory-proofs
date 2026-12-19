# Resultant bounds for repeated actual factorial ratios

Fix an integer lag \(h\ge1\), possibly growing with \(X\), and write \(R_h(n)=\prod_{i=1}^h(n+i)\). A pair of shifted factorials at rows \(n,n+h<p\) having a common owner \(p^e\) for shifts \(c,d\) forces \(R_h(n)\equiv d/c\bmod p^e\) when \(p\nmid c\). The bounds below concern repetitions of the physical ratio, not the occurrence of an isolated owner. They apply even when the unit ratio is selected separately for every prime. They use the same resultant-counting principle as the [factorial residue multiplicity note](factorial-average-residue-multiplicity-resultants.md), with a different root-separation statement for ratios.

For each prime \(p\in[X,2X]\) and depth \(e\ge1\), take only physical starts \(0\le n<n+h<p\). For \(1\le H\le 2X\), the aggregate number of triples of starts of span at most \(H\) whose ratios all agree up to sign modulo \(p^e\) is
\[
\ll \frac{H^2\min(h,H)^2}{e}
\tag{1}
\]
over these primes. In particular, on all but \(o(X/\log X)\) primes, every interval of span at most \(X^{1/4-\epsilon}\) has at most two starts for every ratio class up to sign, uniformly in a chosen lag and in depth. Here “a chosen lag” means one fixed \(h=h(X)\) for the estimate, not a union over all lags.

More generally, on a subset of \(M\) primes choose for each prime a ratio class up to sign and a physical window of length at most \(N\le2X\). Their total occupancy is
\[
\ll M(1+N/H)+H^2\min(h,H)^2/e\qquad(1\le H\le N).
\tag{2}
\]
As usual one may take the minimum with the degree bound for short lags.

## The ratio polynomials have all roots on distinct lines

For a gap \(a>0\), put \(k=\min(a,h)\), \(L=\max(a,h)\). On physical starts, cancelling common factors in \(R_h(n+a)/R_h(n)\) shows that a sign comparison \(\epsilon\in\{1,-1\}\) gives
\[
P_{h,a,\epsilon}(n)=0\bmod p^e,\qquad
P_{h,a,\epsilon}(T)=\prod_{i=1}^k(T+L+i)-\epsilon\prod_{i=1}^k(T+i).
\]
Every cancelled factor is a unit, since the larger start plus \(h\) remains below \(p\). Put \(z=T+(L+k+1)/2\). The factors in the two products become respectively \(z+c_i\) and \(z-c_i\), after reversing the order in the second product, where \(c_i=L/2+i-(k+1)/2>0\). For \(\Re z>0\) all \(|z+c_i|>|z-c_i|\), and for \(\Re z<0\) all inequalities reverse. Thus every root lies on \(\Re T=-(h+a+1)/2\).

In fact all roots are simple. On \(z=\mathrm i y\), the argument of \(\prod_i(\mathrm i y+c_i)/(\mathrm i y-c_i)\) has strictly positive derivative \(\sum_i 2c_i/(c_i^2+y^2)\). It makes \(k\) full turns from \(y=-\infty\) to \(+\infty\), tending to 1 at both ends. This gives \(k-1\) simple finite roots for sign \(+1\) (degree \(k-1\)), and \(k\) for sign \(-1\) (degree \(k\)). When \(k=1,\epsilon=1\), the polynomial is the nonzero constant \(L\).

For successive gaps \(a,b\), the roots of \(P_{h,b,\xi}(T+a)\) lie on \(\Re T=-a-(h+b+1)/2\), different from the first line. The resultant is therefore a nonzero integer for every gap and sign choice.

## Counting triples via the resultant

Let \(k_a=\min(a,h)\), \(k_b=\min(b,h)\). By the Sylvester determinant and Hadamard's inequality, the logarithm of the resultant is
\[
O(k_a k_b\log(2+h+a+b)).
\]
For example, use the coefficient \(\ell^1\)-norm bound \(2(2+h+a+b)^{k_a}\) for the first polynomial and the corresponding bound with \(k_b\) for the shifted second polynomial. The two row counts in the Sylvester matrix are their counterpart degrees.

If \(p^e\) gives \(v\) physical starts for this pair of gaps and signs, their residues modulo \(p\) are distinct. Both polynomials have leading coefficient prime to \(p\): for sign \(+1\) it is \(kL\), and for sign \(-1\) it is 2; the physical gaps and \(h\) are less than \(p\). A constant therefore gives no starts, and otherwise \(v\) does not exceed the smaller degree. As in the earlier note, the evaluation map from degree-bounded polynomials over \(\mathbb Z_p\) onto \((\mathbb Z/p^e\mathbb Z)^v\) is surjective by unit Vandermonde and kills the Sylvester image. Hence these starts cost at least \(ev\) of resultant valuation. Summing over \(p\) bounds the triple count for these gaps by
\[
O\!\left(\frac{k_a k_b\log(2+h+a+b)}{e\log X}\right).
\]
All parameters are at most \(2X\) when the physical triples exist. Summing this over \(a+b\le H\) and the four sign choices gives (1). To get (2), partition each selected window into blocks of span at most \(H\); a block of \(m\) occupied starts has \(m\le2+\binom m3\), and count its triples with (1). 

The estimates constrain repeated ratio matches or shared owners. They do not control the first ratio hit or the occurrence of any single factorial square divisor.


## An asymmetric square-depth reflection constraint

For a fixed nonzero shift \(c\) and same-prime square hits on rows \(p-1-s\) and \(p-1-s-h\), set
\[
H_0(T)=\prod_{i=1}^h(T+i)-(-1)^h,\qquad G_s=c\,s!-(-1)^s.
\]
Wilson reflection gives \(p\mid G_s,G_{s+h}\), and the physical square ratio gives \(p^2\mid H_0(s-p)\), as in the [fixed-gap note](factorial-near-endpoint-fixed-gap-power-owners.md). Hence \(H_0(s)\equiv pH_0'(s)\bmod p^2\). At every prime outside the discriminant of \(H_0\), the derivative is a unit, so
\[
v_p\big(G_{s+h}-(-1)^hG_s\big)=v_p(H_0(s))=1.
\]
Thus at most one of these chosen reflected markers can also carry a square at \(p\), and their signed first lifted digits are different. This is a statement about the paired physical heights, not a claim that every reflected marker fails square depth.

The exclusion can be made uniform for all gaps \(h\le H\), outside \(O(H^3\log(2H)/\log X)\) primes \(p\asymp X\). Each \(H_0\) is separable over \(\mathbb Q\): for \(h\ge3\) it is irreducible by the [fixed-gap factor argument](factorial-near-endpoint-fixed-gap-power-owners.md#irreducibility-in-the-needed-cases), and the linear and quadratic cases are immediate. The bound on its discriminant follows from the Sylvester determinant and coefficient norm \(O((2+h)^h)\), giving \(\log|\mathrm{disc}(H_0)|=O(h^2\log(2h))\). Summing the large prime divisors over the gaps proves the exceptional count. Consequently a cluster of any size in a complement window \(H=O(X^{1/4}\log X)\) has pairwise different signed lifted digits for all but \(o(X/\log X)\) primes, so at most one reflected square, even if every physical row in the cluster is a square hit. This complements the [stationary reflection analysis](factorial-average-residue-multiplicity-resultants.md#endpoint-charge-for-stationary-wilson-reflection).
