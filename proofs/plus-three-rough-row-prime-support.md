# Small prime support on rough rows of \(2^n+3\)

*AI-assisted proof note. All claims below are unconditional. This is a statement about the actual integers \(2^n+3\), not a squarefreeness theorem or a claim of publication priority.*

Write \(A_n=2^n+3\). There are infinitely many \(n\) with no prime divisor \(p\le c\log n\), for an absolute \(c>0\), and with
\[
 \sum_{p\mid A_n}\frac{\log p}{p}\ll\frac{\log\log n}{\log n},
 \qquad \frac{\varphi(A_n)}{A_n}=1-O(1/\log n).
\]
More precisely, let \(B\) grow, put \(M=\prod_{q\le B}q^{\lfloor2\log B/\log q\rfloor}\) over primes, and put \(X=\lfloor e^{CB}\rfloor\) for a sufficiently large fixed \(C\). The average of the displayed log-weighted sum over the multiples of \(M\) in \([X,2X)\) is \(O(\log B/B)\), and all those rows have no prime divisor \(p\le B\).

## Rank bound

For \(p\ge5\), put \(h_p=|\langle 2,-3\rangle\bmod p|\). If \(h_p\le T\), two of the more than \(T\) products \(2^i(-3)^j\), \(0\le i,j\le\lceil\sqrt T\rceil\), coincide modulo \(p\). Thus \(p\) divides the numerator of \(2^u(-3)^v-1\) for a nonzero pair \((u,v)\) with \(\max(|u|,|v|)\le\lceil\sqrt T\rceil\). These numerators are nonzero by multiplicative independence. Their aggregate log size is \(O(T^{3/2})\), so \(\sum_{h_p\le T}\log p\ll T^{3/2}\). On \(P\le p<2P\), the Chebyshev bound also gives \(\sum\log p\ll P\). Partial summation of \(\min(T^{3/2},P)\) therefore gives
\[
 \sum_{P\le p<2P}\frac{\log p}{h_p}\ll P^{1/3}.
\]

## Conditional average

Write \(d=\operatorname{ord}_p(2)\). A prime can hit a row only if \(-3\in\langle2\bmod p\rangle\), in which case \(h_p=d\). If \(d\mid M\) then \(A_n\equiv4\bmod p\) for all sampled \(n\); this in particular excludes every \(5\le p\le B\). The primes 2 and 3 never divide \(A_n\). At any other prime the sampled \(u=n/M\) lie in a single congruence class modulo \(m=d/\gcd(d,M)\), if one exists; their frequency is at most \(1/m+O(M/X)\). Chebyshev gives \(\log M=O(B)\), hence \(M/X\) is exponentially small. Its contribution over all \(p\le X^2\) is \(O((M/X)\log X)\), by summing the Chebyshev bound bandwise. Over \(p>X^2\) the whole weight on each row is at most \(X^{-2}\log A_n=O(X^{-1})\).

Hereafter only the main term \(1/m\) matters. For every prime \(q\mid m\), \(q^{e_q}\mid p-1\), where \(q^{e_q}\) is the first power absent from \(M\). Moreover \(1/m\le1/q\). Bound the contribution by summing the upper bounds \(1/q\) over all possible such witnesses. On \(P\le p<2P\) the weight per prime is \(O(\log P/P)\). For \(B<q\le\sqrt P\), Brun–Titchmarsh and \(\sum_{q>B}1/(q\varphi(q))\ll1/(B\log B)\) give band contribution \(O(1/(B\log B))\). Each \(p-1<2P\) has at most two prime factors greater than \(\sqrt P\); the \(q>\max(B,\sqrt P)\) contribution is \(O(1/\max(B,\sqrt P))\).

For \(q\le B\), one has \(B^2<q^{e_q}\le B^3\). There are no corresponding primes if \(2P\le B^2\). For \(B^2/2<P\le B^6\), the trivial progression count, summed with \(1/q\), is \(O((P/B^2+1)\log\log B)\) before multiplying by \(\log P/P\). For \(P>B^6\), all these moduli are at most \(\sqrt P\), and Brun–Titchmarsh instead bounds the weighted sum by \(O(\log\log B/B^2)\). Consequently the dyadic bands through \(B^6\) total \(O(\log B/B)\). From \(B^6\) to \(\exp(C_1(\log B)^2)\) the same bound holds after summing \(O((\log B)^2)\) band contributions of size \(O(1/(B\log B)+P^{-1/2})\).

For the remaining bands let \(g=\gcd(p-1,M)\). Where \(g\le P^{1/4}\), the rank bound gives a band contribution \(O(P^{-5/12})\): use \(1/m\le g/d\), \(d=h_p\) on supporting primes, and the factor \(1/P\). Where \(g>P^{1/4}\), the \(B\)-smooth integer \(g\) has a divisor \(v\) with \(P^{1/4}/B<v\le P^{1/4}\), by multiplying its prime factors one at a time. Brun–Titchmarsh bounds the band's contribution by a constant times the sum of \(1/\varphi(v)\) over such divisors. With \(s=1/\log B\), this is at most
\[
 (P^{1/4}/B)^{-s}\prod_{q\le B}\left(1+\sum_{j\ge1}\frac{q^{js}}{\varphi(q^j)}\right)
 \ll e^{-(\log P)/(4\log B)}(\log B)^{O(1)}.
\]
Indeed \(q^s\le e\), and for large \(B\) the ratio \(q^{s-1}\) stays uniformly below 1. Taking \(C_1\) large makes the dyadic tail negligible, even after the \(O(\log B)\) factor from summing the geometric series. This proves the conditional mean. Markov gives the claimed bound on at least half the sampled rows with a suitably enlarged constant. Since \(\log p>\log B\) on these rows, \(\sum_{p\mid A_n}1/p\ll1/B\). The totient ratio follows by expanding the Euler product or using \(\prod(1-x_i)\ge1-\sum x_i\).

## A square-depth statement for the same sampled rows

Call \(p\ge5\) ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). Then \(\operatorname{ord}_{p^2}(2)=pd\). For \(p>B\) we have \(p\nmid M\), so an ordinary prime square has frequency at most \(1/(pm)+O(M/X)\) on the sampled rows, and only primes with a first-level hit class can contribute. The main terms total \(O(1/B)\), because each is at most \(1/\log B\) times the corresponding term in the log-weighted bound just proved. For primes \(p\le Y\), the endpoints cost \(O((M/X)\pi(Y))\). Hence a fraction \(1-o(1)\) of the sampled rows avoids **ordinary** prime squares through any \(Y=o((X/M)\log(X/M))\). This does not control primes above the stated cutoff, nor common base-2/base-3 Wieferich primes at square depth.

References: [Montgomery–Vaughan, *The large sieve*](https://doi.org/10.1112/S0025579300004708) for Brun–Titchmarsh; [Pappalardi, *On the Order of Finitely Generated Subgroups of \(\mathbb Q^*\) (mod \(p\))*](https://www.sciencedirect.com/science/article/pii/S0022314X9690044X) for the general rank context.

## Large ordinary square divisors with short rank relations

A separate argument controls some actual square divisors above the size of the exponent. Fix \(n\in[X/2,X]\), let \(p>X\) be ordinary with \(p^2\mid A_n\), and write \(d=\operatorname{ord}_p(2)\). Each such \(p\) can be assigned to at most one \(n\) in this interval, since its square-depth hit class has period \(pd>X\). The following bounds control the number of affected rows by controlling candidate primes.

1. **Short rational relations with the order.** For integers \(1\le a\le A\), \(b\in\mathbb Z\) and \(u=an-bd\) with \(|u|\le H\), the prime divides the nonzero numerator of \(2^u-(-3)^a\). Its log magnitude is \(O(a+|u|+1)\). Multiplying over the \(O(A(H+1))\) possibilities for \((a,u)\) shows that the number of rows with such a square divisor is
   \[
   O\!\left(\frac{A(H+1)(A+H+1)}{\log X}\right).
   \]
   There is no upper restriction on \(p\) in this bound.

2. **Short rational relations with the prime.** Suppose \(bp=an+c\) with \(1\le b\le B_0\), \(a\ge1\), \(|c|\le H\), and \(p\le P\). Writing \(Q_p(2)=(2^{p-1}-1)/p\), the true square hit gives, for the indicated rational number with denominator prime to \(p\),
   \[
   2^{c-b}(-3)^a-1\equiv b p Q_p(2)\pmod{p^2}.
   \]
   This follows by comparing \(2^{an+c}\) with \(2^{bp}=2^b(1+pQ_p(2))^b\). In particular \(p\) divides the nonzero numerator on the left and, if \(b<p\), divides it exactly once. With \(A=\lceil2(B_0P+H)/X\rceil\), these numerators run over at most \(A(2H+B_0+1)\) choices, each of log magnitude \(O(A+H+B_0+1)\). Thus they account for
   \[
   O\!\left(\frac{A(H+B_0+1)(A+H+B_0+1)}{\log X}\right)
   \]
   rows. In particular for bounded \(B_0,H\) and \(P=o(X^{3/2})\), this excludes all such squares on all but \(o(X/\log X)\) rows, including on a relative density-one set of prime-exponent rows.

3. **Large drops of order.** At any hit \(\operatorname{ord}_p(-3)=d/\gcd(n,d)\). If \(\gcd(n,d)\ge G\) and \(p\le P\), then \(p\) divides the product of the nonzero integers \((-3)^e-1\) for \(1\le e\le P/G\). Its log magnitude is \(O((P/G)^2)\) when the range is nonempty. Such primes therefore account for \(O((P/G)^2/\log X)\) rows. For prime \(n=r\) and \(P=o(X^{3/2})\), this removes the branch \(r\mid d\) on a relative density-one set; it does not remove the equal-order branch \(r\nmid d\).

These three bounds constrain structured witnesses, not generic large square divisors.
