# A uniform upper height for every square divisor on rough primorial ranks

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). This concerns actual prime-square divisors of selected rows and uses the independently checked effective abc bound. It does not exclude small or intermediate square divisors.*

Fix any finite set of pairs of coprime integers \(A>B\ge1\). For each large \(y\), put
\[
 z=\log y,\qquad M=\prod_{z<q\le y}q,
 \qquad C=\sum_{c\mid M}c^{-1}.
\]
For every fixed \(0<a<b\), there are \(\gg_{a,b,A,B} y^a C\) divisors \(d=M/c\) with \(y^a\le c\le y^b\) such that, simultaneously for every chosen pair and both signs, every prime \(p\) with \(p^2\mid A^d\pm B^d\) satisfies
\[
                         \log p\ll_{a,b,A,B}\frac{d}{\log_2 d}.
 \tag{1}
\]
Here \(\log_j\) denotes \(j\) repeated natural logarithms. In particular for \(A=2^{2^s},B=1\), the same exponents work at all of any fixed finite list of Fermat colors \(s\). No residual-index or special-prime-shape hypothesis is made. The pointwise effective-abc bound alone has denominator \(\log_3 d\); (1) saves the unbounded factor \(\log_2 d/\log_3 d\) on these rows.

## Harmonic packing of actual ranks

For an odd prime \(p\nmid AB\), use its multiplicative order on \(A/B\bmod p\). A minus rank \(r\) means order \(r\), and a plus rank \(r\) means order \(2r\), with \(r\) odd. Say the prime is repeated at its rank if \(p^2\mid A^r\pm B^r\), with the corresponding sign. For \(r\mid M\) let \(L(r)\) be the sum of \(\log p\) over these actual repeated primes at rank \(r\), over the chosen pairs and signs. This definition counts repeated primes once per pair and sign, not by valuation.

Every such prime contributes to the repeated part of the row \(A^M\pm B^M\): the quotient \(M/r\) is odd and the rank relation lifts to depth two by raising the congruence. For each pair and sign, distinct exact ranks have disjoint primes. The [checked effective abc result](https://math.mit.edu/~drew/abc/#effectiveabc) gives, by the usual logarithmic radical budget,
\[
 \sum_{r\mid M}L(r)\ll_{A,B}\frac{M}{\log_3 M}.
 \tag{2}
\]
Indeed apply the checked radical bound to \(A^M\) and \(B^M\) with their sum, or to \(B^M\) and \(A^M-B^M\) with sum \(A^M\). The sizes are exponential in \(M\), and the contribution of \(\operatorname{rad}(AB)\) is fixed. Choosing the loss parameter a sufficiently large constant divided by \(\log_3 M\) meets the three-exponential threshold, as in the [prime-rank application](fermat-squarefree-rank-reductions.md#effective-abc-explicit-prime-rank-witness-rates). For \(N=A^M\pm B^M\), the sum of \(\log p\) over \(p^2\mid N\) is at most \(\log(N/\operatorname{rad}(N))\). Summing the resulting bounds gives (2).

Sample divisors \(c\mid M\) with probability \(1/(cC)\), and write \(d=M/c\). Then
\[
 \mathbb E\,\frac{L(d)}d
 =\frac1{MC}\sum_{r\mid M}L(r)
 \ll\frac1{C\log_3 M}.
 \tag{3}
\]
The size \(C=\prod_{z<q\le y}(1+1/q)\) is asymptotic to \(\log y/\log z\) by Mertens' theorem, and \(\log M\sim y\). Thus \(C\log_3 M\asymp\log y\) for \(z=\log y\).

There is a positive probability, bounded away from zero with \(a,b\) fixed, that \(y^a\le c\le y^b\). The prime choices in \(c\) are independent with inclusion probabilities \(1/(q+1)\). Choose finitely many disjoint exponent intervals \((u_j,v_j)\subset(0,1)\) so that any sum of one point from each lies in a compact subinterval of \((a,b)\). This can be done by first choosing sufficiently many distinct points close to \((a+b)/(2J)\) for large fixed \(J\). Require exactly one prime of \(c\) in each band \((y^{u_j},y^{v_j})\) and no other prime above \(y^\varepsilon\), with \(\varepsilon\) small and fixed. Mertens' theorem gives a positive limiting probability for that event. Independently the expectation of \(\log\) of the remaining small-prime factor is
\[
 \sum_{z<q\le y^\varepsilon}\frac{\log q}{q+1}
 \le(\varepsilon+o(1))\log y.
\]
Choosing \(\varepsilon\) small compared with the margin to \(b\), Markov's inequality gives positive probability that the small factor stays within that margin. This proves the claim. Another application of Markov to (3), with constant chosen in terms of that positive probability, leaves a positive probability of simultaneous \(y^a\le c\le y^b\) and \(L(d)\ll d/\log y\). Each such \(c\) has weight at most \(1/(y^a C)\), giving the asserted number of distinct \(d\).

Finally for a square divisor of \(A^d\pm B^d\), the exact rank \(r\) of \(p>2\) divides \(d\). If \(r=d\) its contribution is in \(L(d)\). If \(r<d\), then \(r\le d/z\) since \(d\) has no prime factor below \(z\), and already \(p\mid A^r\pm B^r\) gives \(\log p\ll_{A,B} r\). The prime 2 is harmless. Since \(d\ge M/y^b\), one has \(\log_2 d\sim\log y\), completing (1).

## More than one divisor rank: a tilted band

Now one may take any growing roughness lower bound \(z\) with \(C\to\infty\). Keep \(M,C,L\) and (2), put \(\mu=\sum_{q\mid M}1/(q+1)=\log C+O(1)\), and fix \(0\le\beta<1\). Let \(t=1-\beta\) and sample \(c\) with weight \(t^{\omega(c)}/(c C_t)\), where \(C_t=\prod_{q\mid M}(1+t/q)=C^{t+o(1)}\). The independent prime count \(\omega(c)\) is within \(w=\mu^{2/3}\) of \(t\mu\) with probability tending to one, and \(\log c\ll\log y\) with arbitrarily high fixed probability. For typical \(c\), the band
\[
 \{r\mid d:\ \omega(M/r)\le\mu+2w\}
\]
contains every divisor obtained by deleting up to \(\beta\mu+w\) further primes from \(d\).

For each fixed \(r\) in the band, any compatible typical \(c\) is a product of \(j=t\mu+O(w)\) primes from a set of at most \(\mu+2w\) primes. Thus the sum of its tilted numerators \(t^j\) is at most
\[
 \exp\bigl(\mu[-\beta\log\beta]+o(\mu)\bigr),
\]
by the binomial entropy bound, with \(0\log0=0\). The factor \(t^j\) cancels the \(-t\log t\) term. As the tilted probability of \(d\), divided by \(d\), is \(t^{\omega(c)}/(MC_t)\), (2) bounds the expectation of the band sum, divided by \(d\) and restricted to typical \(c\), by
\[
 \frac{C^{-1+\beta-\beta\log\beta+o(1)}}{\log_3 M}.
\]
Markov therefore gives large \(d=M/c\) with \(c\le y^K\) for fixed \(K\) and with the entire band sum of \(L(r)\) at most \(d\) times this bound. It controls the total log heights of actual repeated primes in that rank band, not just the largest one; ranks farther down are not covered by this mass bound.

The method alone cannot clear all ranks: for squarefree \(M\) and fixed \(0<\nu<1\), \(\sum_{r\mid M}r^\nu=M^{\nu+o(1)}\). Thus one hypothetical repeated prime of log height \(r^\nu\) at each rank would fit under (2) by a power margin. The cutoff (1) does not establish that any chosen row is squarefree.

## Many exponents in a prescribed size range, and a bound without abc

A large freely varying prime can be added to the primorial. Fix \(0<\alpha<1\), let \(X\to\infty\), take \(y=(\log X)^\alpha\), and write \(P=\prod_{\log y<q\le y}q\). For each source prime \(\ell\in[X/P,2X/P]\), run the same packing with \(M=P\ell\), sampling only \(c\mid P\). Formula (3) is now an upper bound rather than an identity using all ranks, since the sampled own ranks \(d=P\ell/c\) are only a subset of the divisors of \(M\). Its upper bound is unchanged. With positive weight on \(c\le y^K\) (fixed \(K\)), one obtains at least one such \(d\) for every source prime. These exponents are distinct because \(\ell\) is their unique prime factor larger than \(y\). Their sizes lie in \([X/y^K,2X]\), and
\(\log y\asymp_\alpha\log_2 d\), \(C\log_3 M\asymp_\alpha\log_2 d\). So (1) still holds and the prime number theorem gives \(X\exp(-O_\alpha((\log X)^\alpha))\) or more exponents in this range. The same positive-weight argument as before also allows a prescribed \(c\)-band \([y^a,y^b]\), with changed constants.

Without using abc, the elementary substitute for (2) is \(\sum_{r\mid M}L(r)\ll M\), by the same disjointness and the logarithmic size of the product of the rows. Choose \(z=\log y/\log_2 y\) (in both constructions). Then \(C\asymp z\). Formula (3) without \(\log_3 M\), and the same proper-rank comparison using \(r\le d/z\), give the entirely elementary-radical cutoff
\[
                  \log p\ll \frac{d\log_3 d}{\log_2 d}
\]
on families of the same stated abundance. Only prime distribution facts such as Mertens' theorem and the prime number theorem are used in this weaker conclusion. The checked radical inequality improves it by one factor of \(\log_3 d\).

## A lower and upper cutoff when the seeds are squarefree

For any fixed \(0<\gamma<1\), choose the roughness start instead as \(z=\exp((\log y)^\gamma)\). Then \(C\asymp(\log y)^{1-\gamma}\). The same own-rank estimate (3) and the proper-rank comparison give, on families of the same abundance construction,
\[
                 \log p \ll \frac{d}{(\log_2 d)^{1-\gamma}\log_3 d}
\]
for every squared prime. If a chosen sign has squarefree seed \(A\pm B\), then in that sign no prime \(p\le z\) is squared on these rows. For odd \(p\le z\) its rank divides \(d\) and is at most \(p-1\), hence can only be one because \(d\) is \(z\)-rough. It cannot lift from a squarefree seed without \(p\mid d\), by lifting the exponent. At 2, odd \(d\) preserves the seed's valuation for coprime \(A,B\). Thus this version has a genuinely growing lower cutoff as well, at the expense of some of the upper saving. The interval between them still contains possible square witnesses.

## A joint empty middle interval on ordinary-safe ranks

For any fixed finite list of dyadic colors (and the minus sign if desired), one can impose a genuine gap in the middle prime heights as well as retain an upper bound on **all** square owners. Here we restrict the bases to dyadic powers. Write \(u=\log_2 X,\ v=\log_3 X,\ w=\log_4 X\). Use the [sharp greedy ordinary-safe carrier](dyadic-greedy-marker-exact-asymptotic.md) with all colors, take \(y=u/2,\ z=\log y\), and put \(P=\prod_{z<q\le y,\ q\in S}q\). Then \(\log P\sim y\) by prime density one. The harmonic divisor normalizer is now
\[
 C=\sum_{a\mid P}\frac1a
   \sim\frac{\log y}{\log z}\frac{\log_2 z}{\log_2 y}
   \asymp\frac{v\log w}{w^2},
\]
by Mertens and the precise omitted harmonic estimate \(J(x)=\log_3 x+\mathrm{constant}+o(1)\) on this carrier. The factor \(\log_2 z/\log_2 y\) accounts for the omitted greedy primes.

Let the source prime \(\ell\in S\) vary in \([X/P,2X/P]\), and let
\[
                  K=\exp\bigl((\log X)\exp(-C_0 u/v)\bigr)
\]
for sufficiently large fixed \(C_0\). For every \(m\mid P\) screen actual orders \(L m\ell\) for the chosen dyadic \(L\) through normalized multipliers \(k\le K\). The [supported prime-rank sieve](dyadic-sharp-carrier-forced-rank-cutoffs.md#1-linear-rank-with-polylogarithmic-cofactor), applied before any forcing, gives an upper bound \(O((m/\varphi(m))Y\log(2K)/\log^2Y)\) per \(m\), \(Y=X/P\), plus power-saving errors. All \(m\le P\) are polylogarithmic and \(K=X^{o(1)}\); the error is still negligible after summation. Since \(P\) has at most \(\exp(O(u/v))\) divisors and \(m/\varphi(m)\ll\log y\), the total is \(o(Y/\log Y)\). Thus almost all source primes retain the stipulated exclusion at **all** ranks involving \(\ell\).

For each retained \(\ell\), run (3) at \(M=P\ell\) over complements \(a\mid P\), taking \(d=M/a\) with \(a\le y^{C_1}\) for fixed \(C_1\). These give distinct ordinary-safe ranks \(d\) with \(X/y^{C_1}\le d\le2X\), at least \((\log X)^{-1-1/2-o(1)}X\) of them. Any prime factor at a divisor rank not involving \(\ell\) has log height \(O(P)\). At a rank involving \(\ell\) every factor is above \(\ell K\) by the preceding sieve. Consequently there is an empty prime interval from \(\exp((\log d)^{1/2+o(1)})\) up through \(d\exp(\tfrac12\log K)\), with the lower endpoint taken large enough to include the fixed constants. This excludes first-power factors in that middle interval.

For repeated factors at the own rank the harmonic estimate is \(\log p\ll d/(C\log_3 d)\). For a proper rank \(r\le d/z\), ordinary squares are absent and a Wieferich square is already present at rank \(r\). The pointwise checked radical bound there gives \(\log p\ll r/\log_3 r\ll d/(z\log_3 d)\), interpreting the logs by the usual clipping when \(r\) is small. Thus every square owner on these same rows satisfies
\[
               \log p\ll \frac{d(\log_4 d)^2}
                 {(\log_3 d)^2\,\log_5 d}.
\]
There are still possible squares both in the small ranks and above the empty middle interval; the two-sided comparison does not establish squarefreeness.
