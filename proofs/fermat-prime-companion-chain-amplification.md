# Prime-factor chains amplify an eventual Fermat square cover

*AI-assisted proof note. This is an implication of a hypothetical persistent covering, not a squarefree-infinitude proof.*

Let \(b(M)=\prod_p p^{\lfloor v_p(M)/2\rfloor}\), the square root of the largest square dividing \(M\). Fix \(s\ge0\), put \(A=2^{2^s}\) and \(C=2^{s+1}\), and suppose \(A+1\) is squarefree. If \(A^r+1\) is nonsquarefree for every sufficiently large prime \(r\), then \(b(2^n+1)/n^2\) is unbounded on an explicit multiplicative chain of exponents \(n\) with squarefree odd part. The corresponding assertion simultaneously in \(t\) distinct squarefree Fermat colors forces \(b(2^N-1)/N^{t+1}\) to be unbounded on a single Mersenne chain.

For an odd prime \(r\ge7\) not dividing \(A+1\), all primes dividing \(\Psi(r)=(A^r+1)/(A+1)=\Phi_{Cr}(2)\) have exact multiplicative order \(Cr\) in base \(2\). Indeed a prime divisor either has this order or divides the seed; by LTE the latter could contribute to the quotient only if it equals \(r\), which was excluded. The layer is not a proper perfect power: apply [Bennett and Levin, Proposition 1](https://personal.math.ubc.ca/~bennett/BeLe-Mona-2015.pdf), to the base \(-A\) in the Nagell–Ljunggren equation. The exceptional indices are at most five. Otherwise the perfect-power exponent would be odd at least three and some prime divisor of \(-A\) would be 1 modulo that exponent, impossible because its only prime divisor is 2. See also [Pineda Montoya, Proposition 8.1](https://hexagonmath.org/pdf/2612.02751v1).

In the hypothetical tail choose a square owner \(p_i\) in the layer at a prime \(r_i\). The layer has a distinct prime factor \(r_{i+1}\), else it would be a proper perfect power. This supplies an infinite chain, with \(r_{i+1}>Cr_i\). For \(u_m=r_0\cdots r_m\), all \(p_i\) with \(i\le m\) still divide \(A^{u_m}+1\) to exponent at least two. Each \(r_i\) with \(1\le i\le m\) divides \(A^{r_{i-1}}+1\), and because \(r_i\mid u_m/r_{i-1}\), LTE makes its valuation at least two in \(A^{u_m}+1\). The two sets of primes are disjoint: exact orders force \(p_j=r_i\) only if \(j=i-1\), which the choice of distinct companion excludes; \(r_0\) is smaller than all \(p_j\). Thus
\[
b(2^{2^s u_m}+1)\ \ge\ \frac{u_m}{r_0}\prod_{i=0}^m p_i
\ >\ C^{m+1}u_m^2/r_0.
\]

For several colors \(S\), build the companion chain in just one of them and choose one square owner \(p_{i,s}\) in every color at \(r_i\). Exact orders \(2^{s+1}r_i\) distinguish these primes from one another and from the chain primes in the other color. With \(N=2^{1+\max S}u_m\), each of those orders divides \(N\); all their squares divide \(2^N-1\), as do the chain squares by LTE in the chosen color. Hence
\[
b(2^N-1)>\left(\prod_{s\in S}2^{s+1}\right)^{m+1}u_m^{|S|+1}/r_0.
\]
The known distinct-prime factorizations of the [first twelve Fermat seeds](https://maths-people.anu.edu.au/brent/pd/rpb161.pdf) give \(t=12\). In particular, if \(2^n+1\) were squarefree only finitely often, the Mersenne ratio \(b(2^N-1)/N^{13}\) would be unbounded on this chain. No upper bound ruling out that behavior is proved here. The implication deliberately uses extremal exponent choices, not typical rows.


## A reusable carrier and a quantitative amplification

The same covering hypothesis gives a quantitative improvement without using Nagell–Ljunggren. Fix a palette \(S\) of \(t\) colors, a color \(s_0\in S\), and a large integer \(K\). Let \(L\) be the product of the odd primes up to \(1+K\max_{s\in S}2^{s+1}\); thus \(\log L=O_S(K)\) by Chebyshev's estimate. Set \(C_0=2^{s_0+1}\). By the [primitive divisor theorem](https://zenodo.org/records/2131326), choose \(r_0\) of exact order \(C_0L\), and recursively choose \(r_{i+1}\) of exact order \(C_0Lr_i\). There are no exceptional ranks for large \(K\). These are increasing primes congruent to 1 modulo \(L\). Every chain vertex has an order with composite odd part, so is distinct from every pure prime-rank owner \(p_{i,s}\).

For \(p_{i,s}=1+2^{s+1}r_i k\) we must have \(k>K\): otherwise an odd prime divisor \(q\) of \(1+2^{s+1}k\) divides \(L\), and hence divides \(p_{i,s}\), which is greater than \(r_i>L\ge q\). Now put \(U=L\prod_{i=0}^m r_i\). Every vertex \(r_i\), including \(r_0\), contributes a square by LTE: its original odd rank is \(L\) or \(Lr_{i-1}\), and the multiplier to \(U\) contains \(r_i\). All selected pure owners also contribute squares. Consequently, for \(N=2^{1+\max S}U\),
\[
\frac{b(2^N-1)}{N^{t+1}} >
\frac{(K^t\prod_{s\in S} 2^{s+1})^{m+1}}
{(2^{1+\max S})^{t+1}L^{t+1}}.
\]
In a single color the same bound with the appropriate fixed power-of-two constant holds for \(b(2^{2^s U}+1)/(2^sU)^2\), since all the odd multipliers are odd.

Take \(K=m\) and increase \(m\). The logarithm of the lower bound is \(t m\log m-O_S(m)\). Also \(r_0\le 2^{C_0L}\) and \(r_{i+1}\le 2^{C_0Lr_i}\); after rescaling by a sufficiently large fixed multiple of \(C_0L\), the chain is bounded above by \(m\) applications of the exponential function. Since \(\log N\le O_S(\log L)+(m+1)\log r_m\), the iterated logarithm \(\ell=\log^* N\) is at most \(m+O_S(\log^*m+1)\). The ratio is therefore at least \(\exp((t-o(1))\,\ell\log\ell)\) along these exponents, whose odd parts are squarefree. This strengthens the consequence of the hypothetical covering, but gives no upper bound contradicting it.
