# A global prime-mass criterion for exact squares at prime exponents

*AI-assisted proof note, December 2026. No priority claim.*

Fix integers \(A\ge2\) and \(c\ne0\) and a constant \(D>0\). Let \(\mathcal S\) contain the odd primes \(p\nmid Ac\) such that
\[
 t_p=\operatorname{ord}_p(A)=\operatorname{ord}_p(-c),\qquad
 (p-1)/t_p\le(\log p)^D,
 \qquad A^{p-1},(-c)^{p-1}\not\equiv1\pmod{p^2}.
\]
Write \(F(X)=\sum_{p\le X,\,p\in\mathcal S}1/\varphi(t_p)\) and \(G(X)=(\log X)^{D+2}\). There is a set of at least \(F(X)-F(G(X))-o(1)\) distinct primes from \(\mathcal S\cap(G(X),X]\) whose valuations in \(A^r+c\) can be assigned independently to any exact depths at least two along infinitely many prime exponents \(r\).

In particular, if \(F(X)/\log^*X\) is unbounded, there are prime exponents with arbitrarily many simultaneous ordinary odd-square factors, all of exact depth two if desired. Conversely, an absolute bound \(K\) on the number of simultaneous ordinary square factors from \(\mathcal S\) on prime exponents would force \(F(X)=O_{D,K}(\log^*X+1)\). Here \(\log^*X\) counts iterated logarithms down to a fixed sufficiently large threshold. No such lower bound on the actual mass is asserted for \(A=2,c=3\). This is a sufficient condition for square-rich terms, not for squarefree terms.

## Compatible tame phases

The cyclic group modulo \(p\) gives a unique tame exponent \(a_p\bmod t_p\) with \(A^{a_p}\equiv-c\bmod p\). The equality of orders says that \(a_p\) is a unit modulo \(t_p\). At depth two the exact order of \(A\) is \(pt_p\), and the lifted phase is
\[
 r\equiv q_p(-c)/q_p(A)\pmod p,\qquad
 q_p(z)=(z^{p-1}-1)/p\bmod p .
\]
Both quotients are nonzero, so the lift is also reduced modulo \(p\). At any greater depth \(j\) there is one lifted phase modulo \(p^{j-1}t_p\). Choosing one of the \(p-1\) nondeeper lifts modulo \(p^j\), independently, makes the depth exactly \(j\), without losing reducedness.

For the primes in a fixed finite window choose a uniformly random unit modulo the least common multiple of their tame periods \(t_p\). Activate \(p\) if the sampled unit is \(a_p\bmod t_p\). Each activation has probability \(1/\varphi(t_p)\). The active tame classes are mutually compatible by construction. On active vertices put an edge between \(p<q\) if \(p\mid q-1\). An independent set thus has no overlap between an individual prime's wild modulus \(p^j\) and any other selected tame modulus. Its chosen depths can all be imposed in a single reduced arithmetic progression. Dirichlet gives infinitely many prime exponents in that progression.

## Bounding the compatibility loss

For a pair \(p<q\), joint activation has probability zero if their tame classes are inconsistent, and otherwise
\[
 \frac{\varphi(\gcd(t_p,t_q))}{\varphi(t_p)\varphi(t_q)}
 \le
 \frac{\sum_{d\mid\gcd(t_p,t_q)}\varphi(d)}{\varphi(t_p)\varphi(t_q)}.
\]
For \(Y<q\le2Y\), the index condition and the standard elementary totient bound give \(1/\varphi(t_q)\ll_D(\log Y)^D\log\log(3Y)/Y\). Along an edge, a summand with \(d\mid t_p\) and \(d\mid t_q\) has \(q\equiv1\bmod pd\), because \(d\mid p-1\) and \((d,p)=1\). If \(pd>2Y\) there is no such \(q\); otherwise there are \(O(Y/(pd))\) integers in the interval. Counting even composite \(q\) for this upper bound, the edge expectation for fixed \(p\) and this block is at most
\[
 \ll_D \frac{\tau(t_p)}{p\varphi(t_p)}
           (\log Y)^D\log\log(3Y).
\]
Summing dyadic blocks up to \(X\), then \(p>G(X)\), bounds the total expected edges by
\[
 \ll_D (\log X)^{D+1}\log\log(3X)
            \sum_{p>G(X)} \frac{\tau(t_p)}{p\varphi(t_p)}
 =o(1).
\]
Indeed \(t_p\ge(p-1)/(\log p)^D\) and the elementary divisor bound give a summand \(O_{D,\eta}(p^{-2+\eta})\) for any fixed \(\eta>0\); choose \(\eta<1/(2(D+2))\).

Deleting one endpoint per edge leaves an independent set of size at least the number of activated vertices minus the number of edges. The expectation of that difference is \(F(X)-F(G(X))-o(1)\), proving the quantitative claim. If the maximum is bounded by \(K\), it follows that \(F(X)\le F(G(X))+K+1\) for all large \(X\). Since \(G(G(X))\le\log X\) for all sufficiently large \(X\), iteration proves the claimed log-star bound.

For comparison, a prime at which both bases are Wieferich needs only the tame phase to guarantee a square, not to prescribe its exact depth: the unique prime-to-\(p\) lift of the tame subgroup already contains both bases. Thus divergence of the corresponding tame weight for both-Wieferich primes alone would yield arbitrary numbers of square factors on prime exponents by the activation expectation, with no graph deletion. Neither statement gives an unconditional abundance result for the needed primes in the independent \(+3\) case. See the [finite exact prime-index constellation](prime-exponent-square-constellations.md) and the [unbounded dyadically dependent example](shifted-prime-exponent-exact-squares.md).
