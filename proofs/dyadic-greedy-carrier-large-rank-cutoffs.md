# Polynomial primitive cutoffs on a sharp ordinary-safe carrier

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). This combines actual prime-factor exclusions on large divisor layers with the [sharp ordinary-square-free greedy carrier](dyadic-greedy-marker-exact-asymptotic.md). It uses only the cited checked \(31/32\) Dedekind zero-free strip, not full GRH. Smaller divisor ranks and larger possible Wieferich factors remain.*

Take the fixed odd-prime carrier \(S\) from that construction, with all 2-adic orders admitted to its marker rule, and put
\[
 W(V)=\sum_{\substack{v\le V\\v\text{ supported on }S}}\frac1v.
\]
Thus \(W(V)\sim\log V/(2\log_2 V)\) as \(V\to\infty\); the value \(W(1)=1\) is also allowed. Fix any finite list of nonnegative integers \(e\), and fix \(0<\eta<1\). For any large \(X\) and \(1\le V\le X^{1-\eta}\), there are \(\gg_\eta X/\log_2 X\) exponents \(d\in(X,2X]\) supported on \(S\) such that, simultaneously at every rank \(r=d/v\) with \(v\mid d\), \(v\le V\), there is **no** prime of order \(2^e r\) on base 2 through
\[
                         p\le2^e r\exp\!\left(\frac{c\log X}{W(V)}\right),
 \tag{1}
\]
where \(c>0\) can depend on \(\eta\) and the list. For \(V=1\), this is a polynomial cutoff at the entire top rank, on a positive relative proportion of the sharp carrier. With \(V=(\log X)^A\) for fixed \(A>0\), the multiplier in (1) is at least \(\exp(c_A\log X\,\log_3X/\log_2X)\). With \(V=X^{1-\eta}\), the multiplier is a positive power of \(\log X\), and all divisor ranks \(r\ge2X^\eta\) are included. Ordinary square factors of either sign at **all** sizes are already absent on this carrier.

This differs from the earlier [almost-prime method](dyadic-kummer-selberg-primitive-factor-cutoffs.md): there is no bound on the number of factors of \(d\), the carrier is fixed across scales, and its size is of order \(X/\log\log X\), but (1) is only a large-rank cutoff.

## 1. A per-multiplier bound on supported ranks

Write \(L=2^e\). If \(p\) has order \(Lr\), then \(p=1+Lkr\) and 2 is a \(k\)-th power modulo \(p\). Fix \(k\) and \(r\in(Y,2Y]\). For a squarefree test divisor \(a\) coprime to \(2Lk\), the condition \(a\mid r\) with this splitting criterion is complete splitting in
\[
 E_{k,a}=\mathbb Q(\zeta_{Lka},2^{1/k}).
\]
The field is normal. Over its cyclotomic base, the radical degree is at least \(k/2\): otherwise \(2^{1/m}\) for some \(m>2\) would belong to an abelian field, although its real pure extension is nonnormal by Eisenstein. Its normalized logarithmic discriminant is \(O_L(\log(2ka))\), from the cyclotomic discriminant and the radical polynomial \(T^k-2\) (or \(T^{k/2}-\sqrt2\) if that is its minimal polynomial over the base). Since \(a\) is coprime to \(2Lk\), adjoining \(\zeta_a\) multiplies the degree of \(E_{k,1}\) by \(\varphi(a)\): the two fields have disjoint finite ramification. Thus the main split density is \(1/[E_{k,1}:\mathbb Q]\) times \(1/\varphi(a)\).

Use a fixed nonnegative smooth test function dominating the prime range \(LkY<p\le2LkY+1\), at scale \(LkY\). The [normalized smoothed split-prime estimate](fermat-prime-power-order-support.md#deductions-from-the-curetonthorner-zero-free-strip) gives a prime log-weight main term of size \(O_L(Y/\varphi(k))\) before sifting, and a per-\(a\) error \(O_L((kY)^{31/32}\log(2kaY)+(kY)^{1/2}\log(2kY))\).

Sift \(r\) by the omitted primes \(q\in Q\) coprime to \(2Lk\) through a sufficiently small polynomial level \(D=Y^b\). The local density is \(g(q)=1/(q-1)\). The standard Selberg denominator is the sum of \(\prod_{q\mid a}g(q)/(1-g(q))\) over allowed \(a\le D\). It is at least a fixed constant times the full Euler product up to \(D^{b'}\), for sufficiently small absolute \(b'>0\): the normalized divisor weights on that product include \(q\) independently with probability \(g(q)\), so the mean logarithm of \(a\) is \(O(b'\log D)\). Markov gives the truncation. Since \(\sum_{q\le z,q\in Q}1/q=\log_3 z+O(1)\) for the greedy omitted set, this product is at least a constant times
\[
       \frac{\log_2 Y}{B(k)},\qquad
       B(k)=\prod_{\substack{q\mid k\\q>2,\ q\ {\rm prime}}}
                        \frac{q-1}{q-2}.
\]
Leaving out the primes of the fixed \(L\) costs at most a fixed factor. Selberg weights at level \(D\) have absolute value at most \(\prod_{q\mid a}(1-g(q))^{-1}\le a\). In the squared sum the count argument \(a\) is a least common multiple of two such divisors. Summing absolute error over the two weights costs at most \(O(D^4)\). For \(K\le Y^{\delta_0}\) with small fixed positive \(b,\delta_0\), even after summing over \(k\le K\), this is \(O_L(Y^{1-\xi})\) for some \(\xi>0\), by \(31/32+(63/32)\delta_0+4b<1\). After removing log weights, the resulting bound for all candidates is
\[
 \#\{(r,p):Y<r\le2Y,\ r\text{ supported on }S,\ 
                   \operatorname{ord}_p(2)=Lr,\ p\le LrK+1\}
       \ll_L \frac{Y\log(2K)}{\log Y\,\log_2Y}.
 \tag{2}
\]
To sum the main terms, \(\sum_{k\le K} B(k)/\varphi(k)\ll\log(2K)\). Indeed \(kB(k)/\varphi(k)\) has value \(q/(q-2)\) at odd prime powers and 2 at powers of 2. Its convolution with the Möbius function is supported on squarefree integers and has a convergent reciprocal Euler sum, giving the harmonic bound. The same proof with \(L=2^e\le Y^{\delta_0}\) has uniform implied constants, using \(L/[E_{k,1}:\mathbb Q]\ll1/(k\varphi(k))\) up to an absolute factor, and with a correspondingly smaller \(\delta_0\) for the errors.

## 2. Large divisor ranks of the whole exponent

For \(d=vr\in(X,2X]\) and \(v\le V\) supported on \(S\), apply (2) at \(Y=X/v\). Uniformly \(\log Y\ge\eta\log X\), \(\log_2Y\asymp\log_2X\), and \(K\le Y^{\delta_0}\) for the choice below. Summing over \(v\) and the fixed color list bounds the number of excluded exponents by
\[
           O_\eta\!\left(\frac{X}{\log_2 X}
                     \frac{\log(2K)}{\log X}\,W(V)\right).
\]
Take \(\log K=c\log X/W(V)\) with \(c\) small in terms of \(\eta\) and the color list. This count is less than half the carrier count in \((X,2X]\) for large \(X\), proving (1). The asymptotic for \(W\) used in the examples follows by partial summation from the carrier count.

One may also impose a common *absolute* cutoff \(p\le r\,H\) over **every** \(e\ge0\) on the same selected ranks. Then \(2^ek\le H\), and summing \(\log(2H/2^e)\) over the available colors costs \(O((\log(2H))^2)\) instead of \(O(\log K)\) in (2). Taking
\[
              H=\exp\!\left(c\sqrt{\frac{\log X}{W(V)}}\right)
\]
preserves a positive relative proportion. This extra option clears the small cross-color factors without requiring a fixed dyadic endpoint. It still leaves only an *upper portion of the divisor-rank lattice* screened: it is not a proof that any \(2^n+1\) or \(2^n-1\) along the carrier is fully squarefree.
