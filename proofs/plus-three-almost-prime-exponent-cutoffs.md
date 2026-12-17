# Ordinary-square cutoffs on almost-prime exponents of \(2^n+3\)

*AI-assisted. All cutoffs here are unconditional and apply to the actual fixed shift \(3\). Larger ordinary square divisors and Wieferich squares are not excluded.*

Call an odd prime \(p\) **ordinary** if \(2^{p-1}\not\equiv1\bmod p^2\). Put \(L=\log\log X\). Uniformly along every integer choice \(m\ge0\) with \(m=o(L)\), there are
\[
 \gg \frac{X}{\log X}\frac{L^m}{m!}
\]
squarefree **exponents** \(n\le X\) having exactly \(m+1\) prime factors and satisfying
\[
 p^2\nmid 2^n+3
 \quad\text{for every ordinary prime }p\le
 2.84\,n\frac{(\log\log n)^m}{m!}.
\]
The implicit lower-bound constant can be absolute. For fixed \(m\) this is a positive lower proportion among the squarefree exponents of that type. For \(m=\lfloor\sqrt L\rfloor\), the gain over a linear cutoff is \(\exp((\tfrac12+o(1))\sqrt L\log L)\), larger than every fixed power of \(\log\log X\).

For each fixed \(B>0\), the scale and row count also hold uniformly for \(0\le m\le BL\), with the constant \(2.84\) replaced by a positive constant depending on \(B\). At \(m=\lfloor \lambda L\rfloor\) for fixed \(0<\lambda\le B\), the gain is of order \((\log X)^{\lambda(1-\log\lambda)}/\sqrt{\log\log X}\), including \(\log X/\sqrt{\log\log X}\) at \(\lambda=1\). The novelty is the count on an exact almost-prime layer, not an improvement over the unrestricted integer cutoff.

## 1. The exponents and their local distribution

Fix a constant \(0<u<1\), and count \(n=qr\in[uX,X]\), where \(q\) is a product of \(m\) distinct primes at most \(X^{1/10}\), \(q\le X^\eta\), and \(r\) is prime. For \(m=o(L)\), take \(\eta=\sqrt{(m+1)/L}\); eventually \(\eta<1/10\). This expression is unique because \(r\ge u X^{1-\eta}\) is the only prime factor larger than \(X^{1/10}\).

Write \(S=\sum_{\ell\le X^{1/10},\,\ell\ \mathrm{prime}}1/\ell=L+O(1)\). Draw \(m\) primes independently with probabilities \(1/(\ell S)\). Repeated primes have probability \(O(m^2/S^2)=o(1)\), and the expected logarithm of their product is \(O((m/L)\log X)\), by \(\sum_{\ell\le z}(\log\ell)/\ell=O(\log z)\). The probability that this product exceeds \(X^\eta\) is \(o(1)\) by Markov's inequality. Excluding any fixed set of primes from the draws also costs \(o(1)\). After dividing the ordered-draw sum by \(m!\), the harmonic mass of the allowed \(q\) is therefore \((1+o(1))L^m/m!\). The conventions for \(m=0\) give \(q=1\).

The prime number theorem in any fixed modulus \(T_0\), applied to \(r\in[uX/q,X/q]\), is uniform in these \(q\). When \(q\) is coprime to \(T_0\), multiplication by \(q\) permutes its reduced residues. Thus the row count is \(((1-u)+o(1))X L^m/(m!\log X)\), and any fixed union of reduced classes captures the same relative fraction as for prime exponents. The positive proportion claim for fixed \(m\) also uses the classical fixed-count almost-prime asymptotic (Landau; see [the integer formulas in Porritt’s introduction](https://arxiv.org/abs/1709.01963)).

## 2. The low-prime tail

Write \(t=\operatorname{ord}_p(2)\). A prime \(p\) can hit only if \(-3\in\langle 2\rangle\bmod p\); call this support. On support \(t\gg(\log p)^2\): the residues \(2^i(-3)^j\) for \(0\le i,j\le c\log p\) are distinct for sufficiently small absolute \(c>0\), since the corresponding signed integers are distinct by unique factorization and all pairwise differences have magnitude less than \(p\). An ordinary \(p\) has at most one square-hit residue modulo \(T=pt\).

For \(p\le X^{1/3}\), set \(g=(q,T)\). If the square-hit residue is compatible with \(g\), the prime \(r\) must lie in one class modulo \(T/g\). If it is nonreduced there can be no such \(r\), as \(r>T\). Otherwise Brun–Titchmarsh gives
\[
  O\left(\frac{X}{q\varphi(T/g)\log X}\right)
  =O\left(\frac{Xg}{q\varphi(T)\log X}\right).
\]
Here \(T/g\le X^{2/3}\) and \(q\le X^{1/10}\) give a fixed positive lower bound on the logarithm divided by \(\log X\) in Brun–Titchmarsh. To sum the factor \(g\), expand \(g=\sum_{d\mid g}\varphi(d)\). For squarefree \(d\mid T\) with \(j=\omega(d)\le m\), the unrestricted harmonic mass of \(q\) divisible by \(d\) is at most \(S^{m-j}/(d(m-j)!)\). Relative to \(S^m/m!\), the \(d\)-term is then at most \((m/S)^j\) after multiplying by \(\varphi(d)\). Therefore the normalized tail is bounded by a constant times
\[
 \sum_{\substack{p>R\\p\ {\rm on\ support}}}
 \frac{(1+m/S)^{\omega(T)}}{\varphi(T)}.
\]
For \(m=o(L)\), this is bounded by a convergent series with numerator \(2^{\omega(T)}\). More generally any fixed base in that numerator gives convergence: \(T=pt\), \(2^{\omega(T)}=2\cdot 2^{\omega(t)}\), and \(A^{\omega(t)}/\varphi(t)\ll_{A,\epsilon}t^{-1+\epsilon}\) for fixed \(A\). Now use the support lower bound for \(t\). Thus the tail beyond a fixed \(R\) can be made arbitrarily small.

For \(p\le R\), exclude the finitely many prime divisors of the periods from \(q\). The finite reduced-class calculation in the [prime-exponent note](plus-three-prime-exponent-cutoff.md) bounds the union by
\(\mu=0.215720425965-1/96+0.00017<0.205474\).
Its equal-order restriction holds here on these finitely many periods because the exponent is a unit there. Combining the finite calculation with the summable tail gives relative low-prime loss at most \(\mu+o(1)\), in the sense of a limsup, in the \(m=o(L)\) case.

## 3. The high-prime test only needs finitely many unit conditions

For all supporting ordinary primes \(p>X^{1/3}\), a square-hit class can eliminate at most \(1+X/(pt)\) rows. The second terms altogether cost \(O(X^{7/9})\). Indeed, the rank-two collision estimate in [§3 of the prime-exponent note](plus-three-prime-exponent-cutoff.md) gives \(\sum_{P<p\le2P}\log p/t\ll P^{1/3}\) on all support, not only equal-order support: its pigeonhole argument uses only membership of \(-3\) in the order-\(t\) group generated by \(2\). Dyadic summation of \(X/(pt)\) gives the claimed bound. We can therefore charge one incidence per compatible high prime, with a power-saving error.

The high-prime upper density \(D=0.27965\) from the [prime-exponent note, §§1–2](plus-three-prime-exponent-cutoff.md) still applies to this row family. The point is that its strict density bound is proved by **finite** Chebotarev tests: use one finite set of primary order-equality tests, and one finite selection of the tests that lock a hit onto \(17\bmod20\) or \(17\bmod21\). A hit with exponent \(n\) and \(\ell\nmid n\) suffices for equality of the two \(\ell\)-primary orders, even if the full orders might differ at untested primes. Exclude the fixed test primes from the exponent's factors. The locked progressions already fail the low-prime screen at 5 or 7. No global coprimality condition with \(p-1\), nor a count of large nonunit exceptions, is needed. As in the original Chebotarev calculation, this is an upper density bound, not an assertion of an exact compatible-prime density.

Put \(Y=2.84\,X L^m/m!\). Since \(1\le L^m/m!\le e^L=\log X\) in the stated small-\(m\) range for sufficiently large \(X\), the high primes below \(Y\) can delete at most
\((D\cdot2.84+o(1))X L^m/(m!\log X)\) rows. Taking \(u=10^{-4}\) leaves a positive margin even if the subtraction for the low screen is charged against the full, rather than truncated, asymptotic mass:
\[
 1-10^{-4}-0.205474-2.84(0.27965)=0.00022>0.
\]
For each surviving \(n\le X\), the cutoff asserted in the theorem is at most \(Y\).

## 4. A uniform fixed multiple of \(\log\log X\)

Keep \(\eta=1/10\) and \(u=1/2\), and restrict the small prime draws to \(H<\ell\le X^a\), with fixed \(a>0\) small and fixed \(H\) large. Now \(S=L+O_{H,a}(1)\); compare the harmonic mass with \(S^m/m!\), not with \(L^m/m!\) until the end. For \(m\le BL\) the probability of duplication is at most \(O_B(\sum_{\ell>H}\ell^{-2})\), and the expected log product is \(O_B(a\log X)\). Choose \(H\) sufficiently large and \(a\) sufficiently small so these two restrictions cost at most \(0.02\) of the draw weight. The prime number theorem and the reduced-class law still hold uniformly, counting against \(\operatorname{Li}(X/q)-\operatorname{Li}(X/(2q))\) before using its lower bound \((1+o(1))X/(2q\log X)\).

First choose a fixed \(R\) to make the Brun–Titchmarsh tail less than \(0.03\,X S^m/(m!\log X)\), now majorizing its weight by \((B+2)^{\omega(T)}/\varphi(T)\); the constants in the bound are independent of \(H,a\). Then enlarge \(H\) to include the finite low-period and high-test primes as well. Here \(S^m/m!\) is bounded above and below by fixed powers of \(\log X\) uniformly for \(m\le BL\), so \(\log Y\sim\log X\) and the \(O(X^{7/9})\) repeated-incidence cost is negligible. The high count with \(Y=X S^m/m!\) costs at most \((0.27965+o(1))X S^m/(m!\log X)\). The survivor margin is positive since \((1-\mu)0.98/2-0.03-0.27965>0\). Finally \(S^m/m!\) and \(L^m/m!\) are bounded positive constant multiples of each other uniformly for \(m\le BL\), so the theorem follows at that scale, with a possibly smaller fixed cutoff constant. Stirling's formula gives the stated gain at any fixed \(\lambda\).

A different construction gives growing [coprime multiplicative packets](plus-three-growing-coprime-packets.md) with simultaneous ordinary-square cutoffs, rather than restricting the exponents to a prescribed almost-prime stratum.
