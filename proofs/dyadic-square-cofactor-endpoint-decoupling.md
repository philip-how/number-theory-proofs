# Endpoint constraints on actual binary square cofactors

*AI-assisted proof note for Erdős #1102. This screens structured binary shapes of genuine fixed \(+3\) square cofactors. It does not rule out unstructured square owners.*

Suppose \(p^2\mid 2^n+3\), \(p\) is an odd prime and \(Q=(2^n+3)/p^2\). On \(P\le p<2P\) one can screen the endpoint words of \(Q\) uniformly **without knowing \(n\)**, provided \(n\) is large enough to contain the requested blocks. In particular, for same-orientation equality or bitwise complement between its leading and trailing \(k\) bits, the number of candidate primes \(p\) is \(O(P^{3/4}\log^2 P)\) simultaneously for all lengths \(k\ge\frac14\log_2 P\). At any one length \(2^k\asymp P\), the bound improves to \(O(P^{2/3})\).

For ordinary square owners, this excludes these shapes on density-one prime exponent rows in \([X,2X]\) throughout \(p\in[X^\eta,X^{4/3-\varepsilon}]\) for any fixed \(\eta,\varepsilon>0\). At one length \(2^k\asymp p\) the latter range can reach \(X^{3/2-\varepsilon}\), allowing \(O(1)\) such lengths per prime dyad. Exceptional owners are not included in that transfer.

## Exact endpoint representations

Write \(m=\lceil\log_2 p^2\rceil\). The bit length of \(Q\) is \(n-m+1\) once \(n\ge m+2\): the normalized leading value \(2^m/p^2\) lies strictly between 1 and 2, away from the upper endpoint by at least \(1/p^2\), and the added \(3\) is too small to cross it. For the \(k\)-bit block starting \(i\) bits below the leading bit, put
\[
 K=2^{m+i+k-1},\qquad A=\lfloor K/p^2\rfloor .
\]
The block is \(A\bmod 2^k\) if \(n-m+1-i-k\ge2\). Indeed the contribution of \(3\) to the truncated quotient is less than \(1/p^2\), the distance from a noninteger rational of denominator \(p^2\) to the next integer. The lower \(k\)-bit block at distance \(j\) above the last bit is the top \(k\) bits of the residue of \(3p^{-2}\) modulo \(q=2^{k+j}\), since \(2^n\equiv0\bmod q\) if \(n\ge k+j\).

For \(i=j=0\), prescribing a leading word puts \(p\) in \(O(1)\) intervals of total length \(O(P/2^k)\): \(m\) has \(O(1)\) values on the dyad and \(2^{m+k-1}/p^2\) has derivative of size \(\asymp 2^k/P\). A prescribed suffix of \(k\ge3\) bits allows at most four classes modulo \(2^k\), from the kernel of squaring on odd units. Thus any fixed matching or permutation of the words allows \(O(P/2^k+2^k)\) candidates after summing over leading words. More generally offsets \(i,j\) give \(O(P/2^k+2^{i+j+k})\): there are \(O(2^i)\) real intervals per top word, and \(O(2^j)\) residue classes per bottom word. This already screens reversed matches, without an analytic estimate.

## Oscillatory completion for long affine matches

Let the bottom word equal \(a\) times the top word plus \(b\), modulo \(2^k\), with fixed integers \(a,b\). A candidate then has the circle quantity
\[
 Z(p)=\frac{3p^{-2}\bmod q}{q}
        -a\,\frac{2^{m+i-1}}{p^2}-\frac{b}{2^k}
\]
within \(O_{a}(2^{-k})\) of zero. This follows from the two exact truncations, each changing the corresponding normalized value by less than \(2^{-k}\). It replaces the discontinuous word by a smooth real phase.

The elementary completion bound needed here is
\[
 \left|\sum_{\substack{x\bmod 2^\kappa\\x\ \mathrm{odd}}}
 e\!\left(\frac{3h x^{-2}+t x}{2^\kappa}\right)\right|
 \ll 2^{\kappa/2}2^{v_2(h)/2}
 \qquad(0<h<2^\kappa),
\]
where \(e(z)=e^{2\pi i z}\). If \(r=v_2(h)\) and \(2^r\nmid t\), translation by \(2^{\kappa-r}\) gives cancellation. Otherwise remove the common \(2^r\) and work with odd \(h\). Writing \(x=x_0+2^{\lceil\kappa/2\rceil}u\), the inner sum vanishes unless \(t x_0^3\equiv6h\bmod 2^{\lfloor\kappa/2\rfloor}\). Above the small moduli this forces \(v_2(t)=1\), and cubing is bijective on the reduced odd unit group, so only \(O(1)\) lifts of \(x_0\) contribute. The displayed bound follows.

First take \(q\ge P\). Split the dyad at breakpoints of \(m\) and at residue-period boundaries. Complete on each interval with smooth weight \(e(-h a\,2^{m+i-1}/p^2)\) restricted to that interval. The normalized Fourier coefficients of this weight have total absolute value
\[
 O_a\bigl(1+\sqrt{2^i h}+\log(2q)\bigr),
 \qquad h2^i=o(P).
\]
Indeed frequencies \(|t|\ll_a 1+qh2^i/P\) cost at most this square-root term by Parseval and Cauchy–Schwarz (the normalized energy is \(O(P/q)\)). For the remaining centered frequencies the derivative of the smooth phase minus \(tx/q\) is monotone and stays a distance \(\gg |t|/q\) from the integers. The elementary first-derivative exponential-sum bound gives normalized coefficient \(O(1/|t|)\). Here and in the completion only \(O(1)\) intervals are needed.

Using Erdős–Turán with cutoff \(H<q\), and grouping the nonzero Fourier frequencies by \(v_2(h)\), gives
\[
 O_a\left(\frac{P}{2^k}+\frac{P}{H}
             +\sqrt{q\,2^iH}+\sqrt q\,\log^2(2q)\right)
\]
candidates. The dyadic sums used are \(\sum_{h\le H}2^{v_2(h)/2}/\sqrt h\ll\sqrt H\) and \(\sum_{h\le H}2^{v_2(h)/2}/h\ll\log(2H)\). If \(q2^i\le P^{2-\varepsilon}\), use \(H\asymp(P^2/(q2^i))^{1/3}\); since \(q\ge P\), the condition \(H2^i=o(P)\) holds. The result is \(O_{a,\varepsilon}(P/2^k+(Pq2^i)^{1/3})\).

For \(q\le P\), split instead into \(O(P/q)\) intervals of length at most \(q\). The low-frequency cost in each is \(O(1+\sqrt{qh2^i/P})\) by Parseval, while the high-frequency cost is unchanged. This gives
\[
 O_a\left(\frac{P}{2^k}+\frac{P}{H}
          +\sqrt{P\,2^iH}+\frac{P}{\sqrt q}\log^2(2q)\right).
\]
In particular for \(i=j=0\) and \(P^{2/3}\le q\le P\), take \(H\asymp P^{1/3}\) to get \(O(P^{2/3}\log^2(2P))\).

## A short marker at the longest lengths

Put \(R=K-p^2A\), \(0\le R<p^2\). If the bottom affine match holds, then \(p^2(2^j(aA+b)+v)\equiv3\bmod q\) for some \(0\le v<2^j\). Since \(q\mid2^jK\),
\[
 r=\frac{2^j aR-(2^j b+v)p^2+3}{q}
\]
is an integer, with \(|r|\ll_{a,b}1+P^2/2^k\), and \(p^2\mid 2^j aK+3-qr\). For each \(m,r\) this is a nonzero odd integer of logarithmic size \(O_{a,b}(\log P)\) whenever the bit offsets and length are \(O(\log P)\). Hence there are only \(O(1)\) possible prime square divisors \(p\asymp P\) per marker, giving \(O(1+P^2/2^k)\) candidates. With no offsets, both exact equality and complement make the numerator defining \(r\) positive and less than \(p^2+3\). They are therefore impossible pointwise for \(2^k\ge p^2+3\); no large-length truncation assumption on \(k/\log P\) is needed in this last argument.

Combine the box bound for \(P^{1/4}\le2^k\le P^{2/3}\), oscillatory completion until \(2^k=P^{5/4}\), and the short marker thereafter. This proves the stated dyad bounds after summing \(O(\log P)\) possible lengths (the logarithm in the uniform bound can be absorbed in \(\log^2 P\)). Finally each ordinary \(p\) gives at most \(O(1+X/(p\log p))\) possible exponents in \([X,2X]\), since its period modulo \(p^2\) is \(p\,\operatorname{ord}_p(2)\) and \(\operatorname{ord}_p(2)\ge\log_2(p+1)\). Summing over dyads gives the prime-row transfer. The excluded binary relations are thin; the proof provides no upper bound on unrestricted owner counts.
