# Exact rational-height compression barrier for a factorial

*AI-assisted proof note. This is an elementary optimization theorem about exact multiplicative representations of factorials. It rules out reducing the multiplicative rational-height budget in a logarithmic-form approach by splitting a factorial into many rational bases, even with arbitrary cancellation. It is not a bound on a p-adic valuation, does not cover algebraic bases, and does not exclude a singleton square divisor of a shifted factorial.*

Let \(K\ge0\) be fixed, let \(d\mid n!\) be a positive integer with \(d\le n^K\), and put \(M=n!/d\), \(L=\log M\). For a nonzero rational number \(\alpha=a/b\) in lowest terms, \(b>0\), write
\[
 h(\alpha)=\log\max(|a|,b).
\]
Given a positive real \(B\), let \(M_{>e^B}\) denote the part of \(M\) supported on primes greater than \(e^B\).

Consider all finite exact representations
\[
 M=\prod_{j=1}^k\alpha_j^{b_j},
 \qquad \alpha_j\in\mathbb Q^\times,\quad b_j\in\mathbb Z,
\]
with no bound on the number of bases, their signs, denominators, heights, or the exponents. Define the normalized multiplicative height cost
\[
 P_B=\prod_{j=1}^k\max\{1,h(\alpha_j)/B\}.
\]

**Theorem.** For each fixed \(B>0\), uniformly over the indicated \(d\), for all sufficiently large \(n\) the exact minimum is
\[
 \boxed{\displaystyle \min P_B=\frac{\log M_{>e^B}}{B}.}
\]
The same conclusion is uniform for the growing normalizations \(B=\log J\), where \(J\) is an integer and, for any fixed \(\epsilon>0\),
\[
 2\le J\le\frac{\log n}{(\log\log n)^{2+\epsilon}}.
\]
In particular \(B=1\) gives the exact minimum \(\log(M_{\rm odd})\), where \(M_{\rm odd}\) is the odd part of \(M\). For the theorem's entire range this minimum is \((1+o(1))L/B\). Since a representation by \(M\) itself costs \(L/B\), arbitrary exact rational compression cannot improve this multiplicative height budget by a nonvanishing relative factor in that range.

## Proof

A base with \(h(\alpha_j)\le B\) costs 1 and its reduced numerator and denominator have absolute value at most \(e^B\). Consequently all such bases together are supported only on primes \(q\le e^B\), regardless of their number or exponents. This includes \(\alpha_j=\pm1\), whose support is empty. Call the other bases costly and discard factors with exponent zero. By taking the single costly base \(M_{>e^B}\) with exponent 1, and each smaller prime \(q\le e^B\) with exponent \(v_q(M)\), we attain the claimed candidate cost; for sufficiently large \(n\) that base has height greater than \(B\). This follows also from the top-prime interval estimate below.

It therefore suffices to analyze representations with \(P_B\le L/B\). Let \(r\) be their number of costly bases. As reduced rational heights are logarithms of positive integers, each costly factor in \(P_B\) is at least
\[
 g_B=\frac{\log(\lfloor e^B\rfloor+1)}{B}>1.
\]
For fixed \(B\), \(g_B\) is fixed. For \(B=\log J\), \(g_B=1+\delta\) with
\[
 \delta=\frac{\log(1+1/J)}{\log J}\asymp\frac1{J\log J}.
\]
Thus \(r\le \log(L/B)/\log g_B\), which is \(O_B(\log n)\) for fixed \(B\), and \(O(J\log J\log n)\) in the growing range. In either case \(r\) is bounded by a fixed power of \(\log n\).

Every prime \(n/2<q\le n\) not dividing \(d\) has \(v_q(M)=1\), and no free base can contain it for large \(n\). The prime number theorem gives total logarithmic weight \((1/2+o(1))n\) in this interval, while the primes lost to \(d\) have weight at most \(\log d\le K\log n\). Each surviving prime must occur in the reduced numerator or denominator of at least one costly base. For each rational base, the sum of logarithms of all its supporting primes is at most \(2h(\alpha_j)\). Consequently the costly bases are nonempty, and their largest height, denoted \(H\), satisfies \(H\gg n/r\), uniformly.

Fix a base \(\alpha_*\) of height \(H\). Dividing the cost by \(H/B\), the product of the normalized height factors of all *other* costly bases is at most
\[
 \frac{P_B B}{H}\le\frac{L}{H}\ll r\log n.
\]
Each such factor is at least 1 and therefore is individually at most this product. Their total height is thus \(O(B r^2\log n)\). Let \(S\) be the union of all primes supporting these other costly bases and the primes \(q\le e^B\) supporting the free bases. The logarithmic support weight is bounded by
\[
 W=\sum_{q\in S}\log q
 \ll B r^2\log n+\sum_{q\le e^B}\log q
 \le (\log n)^{C}
\]
for an appropriate constant \(C\), uniformly in the stated growing range (and with a constant allowed to depend on fixed \(B,K\) in the fixed range). In particular it is \(o(n)\).

There is a prime \(q\in(n/2,n]\) not in \(S\) and not dividing \(d\). At this prime the exact multiplicative relation reads \(1=b_*v_q(\alpha_*)\); both factors are integers, so \(b_*=\pm1\). At every other prime outside \(S\), the exact relation now says \(v_q(\alpha_*)=b_*v_q(M)\). All these valuations have the same sign, because \(M\) is a positive integer. They occur unopposed in the numerator or unopposed in the denominator of \(\alpha_*\), depending on \(b_*\). Hence
\[
 H=h(\alpha_*)\ge L-\sum_{q\in S}v_q(M)\log q.
\]

The loss is \(O(n\log\log n)\), uniformly. Indeed Legendre's elementary bound \(v_q(M)\le v_q(n!)\le n/(q-1)\) applies. Taking \(U=(\log n)^{C+2}\), split at \(q=U\); Mertens' prime sum \(\sum_{q\le U}\log q/(q-1)=\log U+O(1)\) bounds the small-prime contribution by \(O(n\log\log n)\), while the remainder is at most \(nW/(U-1)=O(n)\). Therefore
\[
 H\ge L-O(n\log\log n).
\]

If there were a second costly base, we would have
\[
 P_B\ge g_B\,H/B
 \ge \frac{g_B}{B}(L-O(n\log\log n))>L/B,
\]
a contradiction. For fixed \(B\) the final strict inequality follows from \(g_B>1\) and \(L\sim n\log n\). In the growing range it holds uniformly because \(\delta\log n/\log\log n\to\infty\), using \(J\le\log n/(\log\log n)^{2+\epsilon}\).

Thus exactly one costly base remains, with exponent \(\pm1\). Every prime greater than \(e^B\) is absent from the free bases, so the height of this costly base is at least \(\log M_{>e^B}\). The explicit representation already attaining this cost proves the exact minimum. The asymptotic comparison with \(L/B\) follows from the same weighted factorial loss estimate for the free prime set. This completes the proof.

## Scope for p-adic logarithmic forms

At an actual exterior prime \(p>n\), sufficiently large relative to fixed \(c\ne0\), an actual congruence \(p^2\mid n!+c\) can be viewed through the exact rational product \(n!/(-c)\equiv1\bmod p^2\). For fixed \(c\) its absolute factorial normalization \(n!/|c|\) is an integer once \(n\) is sufficiently large. The theorem shows that even rational-base representations with unrestricted integer exponents and large cancellations cannot make the product of normalized rational-height factors smaller than the stated exact optimum. The factor \(n\log n\) in this multiplicative budget is intrinsic, not an artifact of using the complete factorial as one base.

This does not optimize the *entire* bound in any particular p-adic logarithmic-form theorem: its constants, dimension, degree, residue-field factors and coefficient heights matter separately. Nor does it assert that such a method can never be strengthened by specially exploiting the actual factorial sequence. In particular it does not infer a bound on \(v_p(n!+c)\) from a lower bound on an auxiliary cost. It establishes only the stated obstruction to improving the rational multiplicative-height factor via exact rational compression. Arbitrary algebraic bases and identities depending only on congruences, rather than exact equalities, are outside the theorem. The unrestricted fixed-shift squarefree-infinitude question remains open.
