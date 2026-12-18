# Integrable intermediate-rank cutoffs in one fixed dyadic semigroup

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). The cutoff concerns genuine factors of exact order, so it excludes potential Wieferich square owners there without guessing their lifts. There is no bound beyond the specified size. The arithmetic input is the [checked Cureton–Thorner fixed strip](fermat-prime-power-order-support.md#deductions-from-the-curetonthorner-zero-free-strip), not full GRH.*

Two constructions below give all-divisor-rank rather than just top-rank cutoffs. In each construction \(S\) is a **single fixed** set of allowed odd primes, and all ordinary squares in signed dyadic values are excluded on its whole multiplicative semigroup. The additional primitive-factor statements refer to ranks \(d>1\); any fixed seed at rank one must be treated separately.

## 1. Dense fixed marker set: positive relative natural density

Fix \(0<\delta<1\) rational. Take a fixed set \(R\) of odd marker primes of relative prime density \(\delta\) with
\[
             \sum_{q\le X,\ q\in R}\frac1q=\delta\log_2 X+c_R+o(1).
\]
For example take a fixed periodic fraction of the prime ordinals; its bounded count discrepancy relative to that fraction of all primes gives the constant by partial summation. Declare \(p\in S\) when \(p\) is odd, \(p\notin R\), and some \(q\in R\) marks \(p\), meaning \(p\equiv1\bmod q\) and 2 is not a \(q\)-th power. Then every supported \(n\) is ordinary-clean in all colors: for \(p\mid n\), the odd marker \(q\nmid n\) divides \(\operatorname{ord}_p(2)\).

The joint marker density for a squarefree product \(d\) is \(1/d\), as in the [exact greedy construction](dyadic-greedy-marker-exact-asymptotic.md). The same split formula and upper Selberg sieve at a small polynomial level give \(O(Y/(\log Y)^{1+\delta})\) missed-marker primes in \(Y<p\le2Y\). In detail, for \(q\in R\) use density \(1/q\); the Selberg sum over squarefree moduli up to \(Y^b\) is at least a constant times the full Euler product over \(q\le Y^{b'}\), for fixed sufficiently small \(b'>0\) relative to \(b\). Its independent Euler-product weights include \(q\) with probability \(1/q\), so Markov's inequality on the logarithm of the modulus proves the truncation. The product is \(\asymp(\log Y)^\delta\). Errors from the smoothed strip count are power-saving after expansion and summation at a suitably small \(b\). The reciprocal sum of the missed-marker primes converges, so Wirsing gives
\[
                         A_S(X)\sim C_S X/(\log X)^\delta,\qquad C_S>0 .
 \tag{1}
\]

To count actual primitive factors with rank \(d\in(Y,2Y]\) supported on \(S\) and order \(Ld\), \(L=2^e\), fix \(k\) in \(p=1+Lkd\). A necessary condition is splitting in \(\mathbb Q(\zeta_{Lk},2^{1/k})\). A sieve divisor \(a\mid d\) adds the cyclotomic condition modulo \(Lka\). The radical degree is \(\ge k/2\) and unchanged for odd \(a\), and the local densities for divisibility by odd \(q\) are \(\varphi(Lk)/\varphi(Lkq)\ge1/q\). The argument is as in the [supported-rank split sieve](dyadic-greedy-carrier-large-rank-cutoffs.md), now sieving \(d\) by \(R\), rather than the greedy omitted set. Its denominator is \(\gg(\log Y)^\delta\); one can use Markov truncation of the Euler product as above. Thus the per-\(k\) main term is bounded by
\[
                    O_L\left(\frac{Y}{\varphi(k)(\log Y)^{1+\delta}}\right).
\]
The errors after summing the square of the Selberg weights are power-saving even over \(Y^{o(1)}\) values of \(k\) and \(L\), by taking their polynomial level small enough.

For fixed finite colors let \(0<\gamma<\delta\). Summing all \(k\le\exp((\log(2Y))^\gamma)\) shows that supported bad ranks with a genuine primitive prime \(p\le Ld\exp((\log d)^\gamma)\) have count \(O(Y/(\log Y)^{1+\delta-\gamma})\) in the band. Simultaneously for every color, use instead common cutoff \(p\le d\exp((\log d)^\gamma)\) with \(2\gamma<\delta\): summing \(Lk\) through that common multiplier costs a second log factor, giving \(O(Y/(\log Y)^{1+\delta-2\gamma})\). These bounds give a reciprocal-summable set of supported bad ranks.

Avoiding all these ranks leaves positive **relative natural** density within (1). For a finite set of rank divisibility conditions, (1) gives the usual prime-valuation law with density \(1/d\) for a supported modulus \(d\) and \(1/\operatorname{lcm}\) for intersections. Harris's inequality for the decreasing nondivisibility events gives a positive lower bound for all finite survivals, since the bad-rank reciprocals sum and \(d>1\). For the infinite tail, \(d\le\sqrt X\) has relative divisibility cost \(O(1/d)\). For \(d>\sqrt X\) use dyadic bands \(Y\asymp Xe^{-h}\); put \(\lambda=\gamma\) in the fixed-color case or \(2\gamma\) in the common-cutoff case. The contribution relative to (1) from one band is at most \(O((\log X)^{\lambda-1}/(1+h)^\delta)\), using \(A_S(X/d)\ll (X/d)/(\log(2X/d))^\delta\). Summing over \(0\le h\le\frac12\log X+O(1)\) gives \(O((\log X)^{\lambda-\delta})=o(1)\). Consequently there are \(\asymp X/(\log X)^\delta\) eligible exponents with the stated cutoffs simultaneously at **every** divisor rank, without a bound on the number of rank factors.

## 2. A sparser carrier with a larger integrable cutoff

Here is a near-polynomial multiplier on another fixed carrier. Fix \(\epsilon>0\) and \(0<b<1\). For \(\mu=\log_2 Y\) large put
\[
 K(\mu)=\frac1{\mu\,\log\mu\,(\log_2\mu)^{1+\epsilon}},\quad
 H(\mu)=\int_\mu^\infty K(u)\,du,\quad G(\mu)=H(\mu)^{-b},\quad
 \rho(\mu)=G'(\mu)/G(\mu)=bK(\mu)/H(\mu).
\]
In each dyadic prime band choose a preliminary allowed alphabet \(P_0\) of relative density \((1+o(1))\rho(\log_2Y)\), with cumulative reciprocal mass \(\log G(\log_2Y)+O(1)\). To construct it, assign each band the reciprocal quota \(\int \rho\,d\mu\) over its \(\mu\)-interval and distribute the selected primes evenly by ordinal within the band. Rounding contributes summably to the reciprocal mass; proportional subintervals have the same local asymptotic by the prime number theorem. Equivalently a periodic-ordinal selection with the appropriately rounded reciprocals has this bounded cumulative error. All these slowly varying functions change by \(1+o(1)\) under a bounded shift of \(\mu\).

Take \(R\) to be the odd-prime complement of \(P_0\), and \(S\) the primes of \(P_0\) marked by some \(q\in R\). The same sieve for missed markers counts \(O(YG(\mu)/\log^2Y)\) in a prime band; this is negligible relative to \(\rho(\mu)Y/\log Y\), and has summable reciprocals. The latter follows directly by replacing the dyadic sum with \(\int G(\mu)e^{-\mu}\,d\mu\), which converges for these iterated-log functions. Thus the actual \(S\) has the same local density \(\rho\) and reciprocal mass \(\log G+O(1)\); it is ordinary-clean.

Now the sieve denominator on ranks is \(\gg\log Y/G(\mu)\), since the reciprocal mass of \(R\) through a small fixed power of \(Y\) is \(\log_2Y-\log G(\mu)+O(1)\). Use the same split bound as in part 1 and sum the full range
\[
                         k\le\exp((\log Y)K(\mu)).
\]
At fixed colors the number of supported bad ranks in the band is \(O(YK(\mu)G(\mu)/\log Y)\). For a common absolute cutoff in all colors use multiplier \(\exp(\sqrt{(\log Y)K(\mu)})\), and the quadratic log sum gives the same bound. Both bounds correspond to thresholds in the rank \(d\) itself, because \(K(\log_2d)\) is stable over dyadic bands. The bad-rank reciprocal sum converges by
\[
                \int^\infty K(\mu)G(\mu)\,d\mu<\infty
\]
(substitute \(H\) and use \(b<1\)).

To count integers, sample a squarefree small factor \(u_0\) supported on \(S\) using the Euler reciprocal weights on primes at most a small fixed power \(X^\xi\). The product mass is \(\asymp G(\log_2 X)\), and the mean logarithm of \(u_0\) is \(o(\log X)\) because \(S\) has relative prime density zero. By Harris and reciprocal summability, requiring no bad rank to divide \(u_0\) costs only a fixed factor of this mass. Markov then restricts \(u_0\le X^\xi\) while retaining \(\gg G\) reciprocal mass. Append a prime \(P_0'\in S\) in \((X/(2u_0),X/u_0]\). This prime is the unique largest factor for small \(\xi\); local prime density gives at least \(\gg X\rho G/\log X=XG'/\log X\) distinct exponents.

If a bad divisor rank uses this largest prime, write the omitted part as \(v\) (a squarefree allowed factor \(\le X^\xi\)); its reciprocal mass is \(O(G)\). For each \(v\), the rank lies in \((X/(2v),X/v]\), so the just-proved bad-rank bound costs \(O((X/v)KG/\log X)\). Summing counts at most \(O(XKG^2/\log X)\) exceptions, which is little-oh of the construction because \(KG^2/G'=H^{1-b}/b\to0\). Hence \(\gg XG'(\log_2X)/\log X\) exponents have no such primitive factors at any divisor rank. At fixed colors, the multiplier just obtained is
\[
 \exp\!\left(\frac{\log d}{\log_2 d\,\log_3 d\,(\log_4 d)^{1+\epsilon}}\right)
\]
above \(Ld\), and the common all-color multiplier uses the square root of this exponent. These bounds leave larger intermediate and high factors in the true shifted sequences.
