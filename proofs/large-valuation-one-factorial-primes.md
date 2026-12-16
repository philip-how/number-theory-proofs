# Large valuation-one prime factors of shifted factorials

*An AI-assisted result related to [Erdős #1102](https://www.erdosproblems.com/1102). The starting input is the independently verified rational abc theorem. The estimates here concern exact valuation one, not whole-term squarefreeness.*

Write \(\mathcal L_Y(m)=\sum_{p>Y,\,v_p(m)=1}\log p\). Logs are natural unless indicated otherwise.

## Theorem

Fix \(A>0\). For any positive \(f(n)\to\infty\), on a set of integers \(n\) of natural density one,
\[
 \min_{0<|c|\le n^A}\mathcal L_{n^{3/2}\log n/f(n)}(n!+c)
       =(1-o(1))\log(n!).
\]
On a set of relative density one among prime integers \(n\), the corresponding statement holds with \(n^{3/2}\sqrt{\log n}/f(n)\). In particular, the large primes here really divide each of the stated factorial translates **exactly once**. The good set is common to all the shifts in the displayed menu.

More generally, for any \(M\) chosen rows in \([X,2X]\), with \(1\le M\le X+1\), and \(Y=o(M\sqrt X\log X)\), all but \(o(M)\) rows have \(\mathcal L_Y(n!+c)=(1-o(1))\log(n!)\) uniformly over that row's whole menu. The error is independent of the choice of rows.

## 1. Most log mass has valuation one

For \(N=n!+c>0\), divide the additive identity by \(g=\gcd(n!,c)\), moving the negative term to the other side if \(c<0\). The largest entry has log \((1+o(1))\log(n!)\); \(\log g=O_A(\log n)\), and the primes in the other two terms of the primitive identity contribute \(O_A(n)\) to the log radical. Thus the [pinned rational abc theorem](https://github.com/openai/math/blob/d8a83e95f278/lean/OAI/NumberTheory/ABC/Effective/Main.lean), covered by the [independent verification report](https://math.mit.edu/~drew/abc/), gives
\[
 \log N-\log\operatorname{rad}(N)=o_A(n\log n)
\]
uniformly in the permitted \(c\). This also follows with a rate from the threshold in [the effective-abc note](effective-abc-high-square-witnesses.md). Every prime exponent \(v\ge2\) has \(v\le2(v-1)\), so the *full* log mass on repeated primes is \(o_A(n\log n)\).

## 2. Charge repeated occurrences to short gaps

Choose arbitrary shifts \(c_n\) on the \(M\) selected rows. Split them into index residue classes modulo a fixed integer \(K>A+1\). For each prime \(p\le Y\) and each class, list the rows that \(p\) divides, in increasing order. Charge its log weight at a row \(n\) to its next hit \(n+h\) when \(h\le H\); otherwise count it as a long gap or the final hit.

For a given short gap \(n,h\), every prime charged there divides the nonzero integer
\[
 c_n(n+1)(n+2)\cdots(n+h)-c_{n+h}.
\]
Indeed both factorial congruences hold, so subtraction gives the divisibility even for \(p\mid c_n\). The integer is nonzero for large \(X\) because \(h\ge K>A\) and the product exceeds \((2X)^A\) in magnitude after multiplication by the nonzero integer \(c_n\). Its log absolute value is \(O_A(h\log X)\). The total short-gap charge is therefore \(O_A(MH^2\log X)\).

Long gaps in each list are disjoint and have total length at most \(X\). There is one final hit. Summing their log weights over \(p\le Y\) and classes gives \(O_A(Y(1+X/H))\) by Chebyshev's bound. Hence
\[
 \sum_{n\ {\rm selected}}\sum_{p\le Y,\,p\mid n!+c_n}\log p
       \ll_A MH^2\log X+Y(1+X/H).
\]
For \(Y=o(M\sqrt X\log X)\), choose \(H=\lfloor\sqrt X/g(X)\rfloor\), with \(g(X)\to\infty\) slowly enough that the right side is \(o(MX\log X)\). Maximize the inner sum separately over the finite shift menu at each row. The bound still applies to that adversarial choice, so Markov's inequality gives a single exceptional set of size \(o(M)\), and §1 gives the claimed exact-once mass. Dyadic summation proves the natural density statement, using on each dyadic interval a common upper bound for the requested cutoff.

## 3. Prime indices

For \(n,n+h\) both prime, the standard two-prime Selberg upper-bound sieve gives \(O(X\mathfrak S(h)/(\log X)^2)\) pairs for \(0<h\le X^{0.6}\); \(\mathfrak S(h)\) is zero for odd \(h\) and \(\ll\prod_{\ell\mid h,\,\ell>2}(1+1/(\ell-2))\) for even \(h\). Its mean is bounded: expand the product as a divisor sum and use convergence of \(\prod_{\ell>2}(1+1/(\ell(\ell-2)))\). Consequently the short-gap cost in §2 is \(O_A(XH^2/\log X)\), still for arbitrary \(c_n\), whereas the long-gap cost is unchanged. The total available factorial log mass is of order \(X^2\) by the prime number theorem. Take \(H=\lfloor\sqrt{X\log X}/g(X)\rfloor\) with \(g(X)\to\infty\) slowly. This permits every \(Y=o(X^{3/2}\sqrt{\log X})\), giving the prime-index statement.

## 4. Nearby rows do not account for the mass

For a fixed finite menu of shifts, a fixed row \(n,c\), and \(1\le |h|\le L=o(\sqrt n)\), each prime shared with \(n+h,c'\) divides the corresponding nonzero difference from §2 with the earlier index as base. Summing the log marker sizes over offsets and the menu gives \(O(L^2\log n)\) with a menu-dependent constant. Nonzero fixed differences also handle distinct shifts at the same index, except for a bounded set of primes. Thus the result for density-one rows still has almost the entire log mass on valuation-one primes that occur in **no other** row of that local window for that fixed menu.

The proof does not exclude an additional isolated square divisor. It is a different statement from, for example, [the distinct-prime matching and largest-factor bounds of Convariance](https://hexagonmath.org/2612.01395v1) and [the earlier shifted-factorial estimates of Luca and Shparlinski](https://doi.org/10.1112/S0024609305004923). No priority claim is made.


## Short intervals and sparse subsamples for fixed shifts

There is a stronger local cutoff when the shifts come from one fixed finite menu (or are values of one fixed polynomial), using the [triple-resultant bound](factorial-residue-fibre-average.md) rather than the preceding two-row argument. Let $I_X\subseteq[X,2X]$ be any integer interval of length $1\le L\le X$, and let $S_X\subseteq I_X$ have cardinality $M\ge1$. Fix either a finite set of nonzero integer shifts, with one shift chosen independently in each row, or one nonzero integer polynomial as the shift. With checked rational abc, if
$$
Y=o\bigl(\min(XM,(XM)^{5/4}/L)\log X\bigr),
$$
then all but $o(M)$ selected rows put $(1-o(1))n\log n$ of logarithmic mass on valuation-one primes above $Y$, uniformly over the sample and, in the finite-menu version, over the choices. For a full interval with $L\asymp X^\theta$, $0<\theta<1$, the cutoff is any smaller-order function than
$$
X^{\min(1+\theta,\,(5+\theta)/4)}\log X .
$$
The corresponding fixed-fraction conclusion from the [30-fold spectral estimate](repeated-prime-mass-30-fold-cover.md) holds with at least $0.3239509977\ldots-o(1)$ of the row's logarithmic mass.

To prove this, count only unit hits at $p>X$; nonunit prime logs and primes at most $X$ cost $O(\log X)$ per row, as every such prime dividing a term divides its polynomially bounded shift. Discard any zero polynomial shifts, of which there are none for all sufficiently large $X$. Let $P_0=\#\{X<p\le Y\}$. Sort the selected unit hits for each prime. Apart from the first two, each hit completes a consecutive triple of span summing to at most $2L$ per prime. Triples of span greater than $H$ thus number $O(P_0 L/H)$. For the others, use the triple-resultant proof in the cited note, which bounds their total number across all primes $>X$ by $O(H^4\log(2H)/\log X)$; in the menu and polynomial versions, bounded short gaps contribute only $O(P_0)$ and the implied constant depends on the fixed menu or polynomial. The proof is unchanged after restricting to a common interval and an arbitrary subset: the valuations are charged at distinct starting residues, since the hits have $n<p$. Thus for $Y\ge X$, weighting by $\log Y\asymp\log X$ in the stated cutoff range and choosing $H\asymp\max(1,(YL/\log X)^{1/5})$, the total small distinct-prime mass is
$$
O\!\left(M\log X+Y+(YL)^{4/5}(\log X)^{1/5}\right)=o(MX\log X).
$$
The balancing choice is $O(X^{3/5})$, and if it exceeds $L$ there are simply no long triples. For $Y<X$, the per-row $O(\log X)$ bound suffices. Applying Markov's inequality and the pointwise simple-prime mass yields the result. No part of the argument rules out an isolated square divisor.
