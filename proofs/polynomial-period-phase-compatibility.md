# Compatible phases for moduli dividing a polynomial in the prime

*AI-assisted proof note.* This is a compatibility lemma for completely arbitrary assigned phases. It generalizes the [previous case of moduli dividing $p-1$](shifted-powers-many-prescribed-valuation-primes.md) to polynomially varying divisors, and in the earlier case gives a different proof using only elementary smooth-part bounds and Brun--Titchmarsh. It does not prove that actual prime-square witnesses exist for a fixed shift.

Let $P(T)\in\mathbb Z[T]$ be fixed, nonconstant and squarefree over $\mathbb Q$. For each sufficiently large $Q$ let $\mathcal P_Q$ be a family of $\gg Q/\log Q$ primes in $[\kappa Q,Q]$ for fixed $\kappa>0$. To each prime assign any positive $d_p\mid |P(p)|$ and any residue $a_p\bmod d_p$; omit the finitely many possible zeros of $P$. There is a fixed $\theta>0$ such that one can select at least $Q^\theta$ of these primes with both properties:

* The assigned congruences $n\equiv a_p\bmod d_p$ are jointly compatible.
* No selected prime divides the modulus of a **different** selected prime.

The constants depend on $P$, $\kappa$ and the lower bound on the size of the input family, not on its residues or divisors. If all the assigned residues are units and $p\nmid d_p$, one can also prescribe independent reduced residues modulo arbitrary powers of the respective selected primes, still on a single reduced progression.

## Restrict the small part, then equalize the probabilities

Let $L=Q^\alpha$ for a small fixed $\alpha>0$, and write $s_p$ for the part of $d_p$ supported on primes at most $L$. There is a constant $C_P$ bounding the number of roots of $P$ modulo every prime power. At primes not dividing the leading coefficient or discriminant, this follows from the degree bound and Hensel. At the finitely many other primes use an integral resultant identity $UP+VP'=D\ne0$. Once a candidate root is deeper than $v_\ell(D)$ its derivative has bounded valuation; strong Hensel then puts sufficiently deep roots within bounded precision loss of the finitely many actual $\ell$-adic roots. The finitely many small powers can be absorbed in the same constant. Denote these root counts, extended multiplicatively by CRT, by $\rho_P$.

We have
$$
 \sum_{\substack{p\le Q\\P(p)\ne0}}\log\left(\prod_{\ell\le L}\ell^{v_\ell(P(p))}\right)
 \ll_P (Q/\log Q)\log(2L).
 \tag{1}
$$
Indeed for $\ell^a\le\sqrt Q$ use the root bound and [Brun--Titchmarsh](https://doi.org/10.1112/S0025579300004708), then sum $\log\ell/\varphi(\ell^a)$ over $\ell\le L$. A nonreduced residue class contributes only the possible prime $\ell$ itself, harmless in the same estimate. For larger powers use the integer count $O_P(Q/\ell^a+1)$. The former term summed over the geometric tail for each prime is $O_P(Q^{1/2+\alpha}\log Q)$, while the latter is $O_P(Q^\alpha\log Q)$ because $|P(p)|\ll_P Q^{\deg P}$. Both are negligible for fixed $\alpha<1/2$.

By Markov, for a sufficiently large fixed $B$, discarding $s_p>L^B$ still leaves $M\gg Q/\log Q$ primes in the family. Put $S=L^B$ and choose $\alpha$ small enough that $S\le Q^{1/16}$. Choose $n_0$ uniformly modulo the least common multiple of their $s_p$. A prime is tentatively kept if $n_0\equiv a_p\bmod s_p$; conditional on that, keep it with independent probability $s_p/S$. Every prime then has marginal probability $1/S$, so the mean number kept is $\mu=M/S$. For two distinct primes the probability of keeping both is at most
$$
 \frac{\gcd(s_p,s_q)}{S^2}.
 \tag{2}
$$
Indeed the two small-part congruences either disagree or match on exactly one class modulo their least common multiple, after which the two independent probabilities cancel their separate moduli. This equalization removes the need to locate prime windows where the smooth part is unusually small.

## Charge incompatibilities by the common small divisor

Join two primes if $d_p,d_q$ share a prime $\ell>L$, or if either selected prime divides the other's modulus. Let $\mathcal W$ be the sum of $\gcd(s_p,s_q)$ over edges. We claim
$$
 \mathcal W\ll_P M^2\frac{(\log(2L))^{C}}{L}
       +M Q^{1/4}S^2
 \tag{3}
$$
for a fixed $C$. For the first kind of edge, use
$\gcd(s_p,s_q)=\sum_{h\mid s_p,\ h\mid s_q}\varphi(h)$.
If $L<\ell\le Q^{3/4}/S$, a common divisor $\ell$ and a common small divisor $h\le S$ force $P(p)\equiv P(q)\equiv0\bmod\ell h$. The modulus is at most $Q^{3/4}$. The number of candidate primes in those classes is at most
$O_P(Q\rho_P(\ell h)/(\varphi(\ell h)\log Q))$ by Brun--Titchmarsh, since primes in this range exceed the modulus and hence do not occupy nonreduced classes. Squaring and summing gives
$$
 \ll \frac{Q^2}{(\log Q)^2}
 \left(\sum_{\ell>L}\frac{\rho_P(\ell)^2}{\varphi(\ell)^2}\right)
 \left(\sum_{\substack{h\ \mathrm{supported\ on}\\\mathrm{primes}\ \le L}}
       \frac{\rho_P(h)^2}{\varphi(h)}\right)
 \ll_P \frac{Q^2}{(\log Q)^2}\frac{(\log(2L))^{C}}L.
$$
Here $\ell$ and $h$ are coprime, the prime sum is $O_P(1/L)$, and the last product bound follows from the uniform prime-power root counts and Mertens.

Each $p$ has only $O_P(1)$ prime divisors $\ell>Q^{3/4}/S$ of $P(p)$. For each such $\ell$ there are at most $O_P(Q/\ell+1)=O_P(Q^{1/4}S)$ other primes satisfying $P(q)\equiv0\bmod\ell$. Charge weight at most $S$ per edge. Finally $p\mid d_q$ implies $P(q)\equiv0\bmod p$, which has only $O_{P,\kappa}(1)$ candidates for $q$ in the interval since $p\ge\kappa Q$. Its total weighted cost is $O_{P,\kappa}(MS)$. This proves (3).

The expected number of edges among the tentatively kept vertices is at most $\mathcal W/S^2$. Since $S\le Q^{1/16}$, $M\gg Q/\log Q$ and $\alpha$ can be taken still smaller if needed, (3) bounds the expectation by
$$
 C'\mu^2(\log(2L))^{C}/L .
$$
Keep each of the surviving vertices once more with independent probability
$$
 \lambda=\min\!\left(1,\frac{L}{2C'\mu(\log(2L))^C}\right).
$$
The mean number of kept vertices minus the mean number of kept edges is at least $\lambda\mu/2$. In some realization delete one endpoint from each remaining edge. This produces $\gg\min(\mu,L/(\log(2L))^C)\ge Q^{\alpha/2}$ compatible vertices for all large $Q$. Their small parts match $n_0$ and no shared factor above $L$ remains, so generalized CRT proves compatibility. The second absence-of-edges condition gives the assertion about the selected prime moduli themselves.

## Application to local congruences with liftable depths

Suppose a fixed sequence has, for a positive lower density of primes, a first-depth phase of period $d_p\mid P(p)$ with $p\nmid d_p$, and has the usual ordinary lift thereafter: each depth class has exactly one lift to the next depth among its $p$ lifts. Then the lemma permits simultaneous exact valuation prescriptions $e_p\ge1$ at a polynomial number of distinct primes from a comparable band. If the tame and chosen lifted classes are reduced, the common progression contains infinitely many prime exponents as well. For arbitrary integer exponents and a fixed depth bound, taking $Q$ to be a suitable fixed power of $\log X$ gives $\gg\log X/\log\log X$ prescribed primes with common period at most $X^\epsilon$. Here one retains only the required number from the polynomial pool and uses $\log(d_p p^{e_p})=O_P(e_p\log Q)$.

For $P(T)=T-1$, this supplies the compatibility step in the cited fixed-shift dyadic theorem without invoking the shifted-prime Kubilius model; it does not replace that theorem's separate input giving a positive density of ordinary compatible primes for a given fixed shift. Taking $P(T)=T^2-1$ also allows a mixture of periods dividing $p-1$ and $p+1$, as occurs for some quadratic recurrences. No such local-density premise is inferred merely from the period bound.

