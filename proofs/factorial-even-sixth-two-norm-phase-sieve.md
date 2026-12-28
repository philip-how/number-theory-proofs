# A two-norm sieve for the Wilson phase of even-sixth factorial square contacts

AI-assisted partial research, 28 December 2026.

## The central unit-shift theorem

Let $p=6m+1\equiv1\pmod {12}$ be prime. Write $W_p=((p-1)!+1)/p\bmod p$, $H_n=\sum_{i=1}^n 1/i\bmod p$. For $n=m$ put $U=W_p-H_m$; for $n=5m$ put $U=-5(W_p-H_{5m})$. Let $a$ be its centered integer representative.

**Theorem.** If $p^2\mid n!\pm1$, then $p\equiv1\pmod {24}$ and there exists $K\in\{0,1,2,3,4\}$ such that the positive integers
$$B=(4-K)p+a,\qquad C=Kp-a$$
satisfy both
- no prime $q\equiv3\pmod4$ divides $B$;
- no prime $q\equiv5,7\pmod {12}$ divides $C$.

Uniformly in $p$, the set of centered integers $a$ satisfying these necessary conditions for at least one $K$ has size $O(p/\log p)$. This is a deterministic restriction on admissible phases, not a distribution assertion about the actual Wilson quotient or a density estimate for factorial square contacts.

### Exact arithmetic

Use the split cubic Jacobi sum $J$ at the place above $p$ where it is a unit. Its norm is $p$, and its trace $L$ satisfies $4p=L^2+27M^2$ for an integer $M$. The Gross–Koblitz and Hasse–Davenport formulas give, for even $m$,
$$\Gamma_p(1/6)^6=-J^4,\qquad \Gamma_p(5/6)^6=-J^{-4}.$$
Here the cubic character is chosen consistently with $\Gamma_p(1/3)^3=J$. For example, writing $\chi=\omega^{-m}$, the duplication formula gives $\Gamma_p(1/6)=\bar\chi(4)\Gamma_p(1/3)^2 Q$, where $Q=\Gamma_p(1/2)$ and $Q^2=-1$ since $p\equiv1\pmod4$; raising to the sixth power yields the first identity. Reflection yields the second.

For $0\le n<p$, the unit-block expansion of Morita's gamma function gives
$$\Gamma_p(n+1+ps)/\Gamma_p(n+1)\equiv1+ps(H_n-W_p)\pmod {p^2}.$$
Indeed, for a positive integer number of blocks, each complete block from $n+1$ contributes $1+p(H_n-W_p)$ modulo $p^2$; expansion of the nonmultiples of $p$ uses Wilson's quotient and $\sum_{i=1}^{p-1}i^{-1}=0\bmod p$. The result extends to $s\in\mathbb Z_p$ by continuity. Apply this at $n=jm$, $j=1,5$, with $s=-j/6$, so that the argument on the left is $1-j/6$. Also $\Gamma_p(n+1)=(-1)^{n+1}n!$. An actual square contact gives $J^4\equiv-1+pU\bmod p^2$ at the unit place, for either $j$.

The conjugate $\bar J$ has valuation one there. Hence
$$J^4\equiv J^4+\bar J^4=L^4-4pL^2+2p^2\pmod {p^2}.$$
Using $4p=L^2+27M^2$, this yields
$$27L^2M^2-1+ap=Kp^2.$$
Since $0<27L^2M^2\le4p^2$ and $|a|<p/2$, necessarily $0\le K\le4$. Reduction modulo $p$ gives $L^4=-1$, so $8\mid p-1$, and thus $p\equiv1\pmod {24}$.

The integer $V=(L^2-27M^2)/2$ satisfies $V^2+27L^2M^2=4p^2$. Therefore
$$pB=V^2+1,\qquad pC=27L^2M^2-1.$$
Neither $L$ nor $M$ is zero; the primality of $p$ and the norm relation rule out either case. Both right sides are strictly positive. A prime $q\equiv3\pmod4$ cannot divide $V^2+1$, and a prime $q\equiv5,7\pmod {12}$ cannot divide $3(3LM)^2-1$, since 3 is a quadratic nonresidue modulo such $q$. As $p$ is distinct from every inert prime in question, the asserted exclusions follow.

### Uniform count of candidate phases

Fix $K$. For primes $5\le q\le z<p$, the number of forbidden residue classes for $a$ is
$$r(q)=1_{q\equiv3\ (4)}+1_{q\equiv5,7\ (12)}.$$
The two possible classes, $-(4-K)p$ and $Kp$, differ by $4p$ and are distinct when both appear. For the four reduced classes $1,5,7,11\bmod12$, the values of $r$ are $0,1,2,1$ respectively.

For completeness, an elementary Selberg upper-bound argument yields the required uniformity. Restrict to squarefree integers supported on primes with $r(q)>0$ and $q\le z$. Set $\rho(d)=\prod_{q\mid d}r(q)$, $g(d)=\rho(d)/d$, $h(d)=\prod_{q\mid d} g(q)/(1-g(q))$, and $G(z)=\sum_{d\le z}h(d)$. The number of integers in a centered interval of length $p$ belonging to the forbidden classes simultaneously at every prime dividing $d$ is $pg(d)+O(\rho(d))$ by CRT.

Use weights
$$\lambda_d = \frac{\mu(d)}{g(d)G(z)}\sum_{r\le z,\ d\mid r}h(r),\quad d\le z.$$
They satisfy $\lambda_1=1$ and $|\lambda_d|\le h(d)/g(d)\le d$. For a phase avoiding every forbidden residue, the sum of weights over its simultaneously forbidden divisors is one. Squaring and summing over all phases thus gives the upper bound
$$p\sum_{d,e}\lambda_d\lambda_e g([d,e])+O(z^6)=p/G(z)+O(z^6).$$
For the equality, expand $1/g((d,e))=\sum_{r\mid(d,e)}1/h(r)$ and use Möbius inversion to see that $\sum_{d:r\mid d}\lambda_dg(d)=\mu(r)h(r)/G(z)$. For the error, use $\rho([d,e])\le de$.

Finally $G(z)\gg\log z$. In fact restrict its Euler product to primes at most $z^{1/10}$. The weight $h(d)$ normalized by that product corresponds to independent prime inclusion with probabilities $g(q)$. The expected $\log d$ is at most $2\sum_{q\le z^{1/10}}\log q/q=(1/5+o(1))\log z$, so a bounded positive fraction of the weight has $d\le z$ by Markov's inequality. Mertens' theorem in the reduced classes modulo 12 gives $\prod_{q\le z^{1/10}}(1-g(q))^{-1}\gg\log z$, as the mean of the four class weights is one. Taking $z=p^{1/16}$ yields $O(p/\log p)$, uniformly in $K$. Summing over the five values gives the theorem.

## Fixed rational offsets and phase denominators

The same mechanism applies to offset rows and fixed nonzero rational target values. Let $j=1$ or $5$, $n=jm+t$, and define $R_t$ and $T_t$ by
$$R_t=\prod_{h=1}^{t}(6h-j)/6,\quad T_t=\sum_{h=1}^{t}(6h-j)^{-1}\qquad(t\ge0),$$
with reciprocal product and negative sum across $h=t+1,\ldots,0$ for $t<0$. Assume the row lies in $[0,p-1]$ and all denominators involved are $p$-units, and put $\beta=|c/R_t|$. Expansion of the ordinary factorial quotient gives $n!/(jm)!\equiv R_t(1+jpT_t)\bmod p^2$. If $p^2\mid n!+c$, where the congruence is interpreted in the localized rationals, then
$$J^4\equiv -(u/v)(1-pU)\pmod {p^2},$$
where $u/v=\beta^{-6}$ for $j=1$, and $u/v=\beta^6$ for $j=5$, in lowest terms. Both $u,v$ are positive integer squares. Here $U=W_p-H_m-6T_t$ for $j=1$, and $U=-5(W_p-H_{5m}-6T_t)$ for $j=5$. These signs follow by inserting $n!/(jm)!$ into the block-lift equations above.

Choose a positive integer denominator $b$ prime to $p$, and represent $U=a/b\bmod p$ with $|a|<p/2$. Then for an integer $K$,
$$27vbL^2M^2-ub+ua p=Kp^2,$$
and hence
$$pB=b(vV^2+u),\quad pC=b(27vL^2M^2-u),$$
where $B=(4vb-K)p+ua$, $C=Kp-ua$. In particular $B+C=4vbp$. The integer $K$ lies in an interval of length at most $4vb+u+3$ if $p^2>ub$.

For primes $q\nmid6uvbp$, the same inert exclusions hold for $B,C$, because $u,v$ are squares and may be divided out in the respective quadratic congruences. The two forbidden residue classes of $a$ are distinct whenever both apply. Omitting primes dividing $M_0=6uvb$ changes the sieve bound by the factor
$$E(M_0)=\prod_{\substack{q\mid M_0\\q\ge5}}(1-r(q)/q)^{-1}\ll(\log\log(3M_0))^2.$$
To see the latter bound, separate primes up to $\log(3M_0)$, where the estimate follows from Mertens' theorem and $r(q)\le2$, from larger primes, whose number is at most $\log M_0/\log\log(3M_0)$ and whose reciprocal sum is bounded. The preceding Selberg proof, with the omitted primes excluded from the independent inclusion model, therefore bounds the total number of possible numerators $a$ by
$$O\left((vb+u+1)\left(E(M_0)\frac p{\log p}+p^{3/8}\right)\right).$$
In particular, for fixed $c$, offsets $|t|\le\kappa\log\log p/\log\log\log p$ give $u,v\le(\log p)^{6\kappa+o(1)}$. For each $b\le(\log p)^\eta$ with $6\kappa+\eta<1$, the candidate set is $o(p)$, uniformly in those offsets and denominators.

This is a phase sieve, not an equidistribution theorem for the true phase. Neither the central theorem nor the offset extension proves squarefree infinitude for any fixed factorial shift.

## References

- B. Gross and N. Koblitz, Gauss sums and the p-adic Gamma-function, *Annals of Mathematics* 109 (1979), 569–581.
- H. Davenport and H. Hasse, Die Nullstellen der Kongruenzzetafunktionen in gewissen zyklischen Fällen, *Journal für die reine und angewandte Mathematik* 172 (1935), 151–182.
- Y. Morita, A p-adic analogue of the Gamma-function, *Journal of the Faculty of Science, University of Tokyo* 22 (1975), 255–266.
