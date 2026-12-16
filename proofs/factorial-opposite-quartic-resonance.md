# Opposite factorial residues at an exceptional four-step spacing

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

There is an absolute $\eta>0$ such that, for all sufficiently large $X$, at least $(1/2+\eta)X$ integers $1\le n\le X$ have a prime $p>n+4$ with
$$
 v_p\bigl((n+4)!+n!\bigr)=2.
$$
Among primes $p>n+4$ with positive valuation in this sum the prime is unique. This is an actual congruence between two factorials. It does **not** prescribe either factorial's residue at that prime, so it does not give a fixed shifted-factorial recurrence.

The identity
$$
 (n+4)!+n!=n!Q(n)^2,\qquad Q(n)=n^2+5n+5
$$
reduces the assertion to the occurrence of some prime $p>n+4$ in $Q(n)$; that prime is unique and simple, since $Q(n)<(n+4)^2$.

## Abundance of the large prime

For $p\ne5$, the number of roots of $Q$ modulo $p^j$ is two if $p$ splits in the real quadratic field of discriminant 5 and zero otherwise; the only ramified prime, 5, contributes $O(X)$ to the logarithmic product. The Chebyshev log-product method gives
$$
 \sum_{n\le X}\log Q(n)=2X\log X+O(X).
$$
The contribution of primes $p\le X$ to this sum is at most
$$
 X\sum_{p\le X}\frac{\rho(p)\log p}{p-1}+O(X)
   =(1+o(1))X\log X ,
$$
where $\rho(p)$ is the root count. The first error follows by counting the roots modulo $p^j$ with an $O(\rho(p))$ error for each $j$ up to $\log Q(X)/\log p$; the second equality follows from the prime number theorem for the fixed quadratic character. At least $(1-o(1))X\log X$ of logarithmic mass must therefore come from primes $p>X$. Each row gives at most $2\log X+O(1)$, already establishing $1/2-o(1)$. This is the usual Chebyshev argument for large factors of a quadratic, as in [Everest and Harman](https://arxiv.org/abs/math/0701234); here it is applied to the exact factorial-square identity.

For a strict improvement, fix a sufficiently small constant $0<\delta<1/10$. The number of rows with some prime $p>X^{2-\delta}$ dividing $Q(n)$ is $O(\delta X)+o(X)$, with an absolute implicit constant uniform in this range of fixed $\delta$. In fact write $k=Q(n)/p\ll X^\delta$. For each root $a\bmod k$ of $Q$, the polynomial $Q(a+km)/k$ is integral quadratic of discriminant 5 on an interval of length at most $X/k+1$. At primes $\ell\nmid k$ it has $1+(5/\ell)$ roots (with the usual finite local exceptions), giving sieve dimension one by Mertens in the fixed splitting classes. Ignoring primes dividing $k$, the standard upper-bound Selberg sieve, with level a fixed sufficiently small power of $X/k$, bounds prime values exceeding $X^{2-\delta}$ by
$$
 \ll \frac{X}{k\log X}\prod_{\ell\mid k}(1+C/\ell).
$$
Here $C$ is absolute; this follows from the usual dimension-one local product, and the sieve remainder is uniform since $X/k\gg X^{9/10}$ and root counts for squarefree moduli off $k$ are at most $2^{\omega(d)}$. Summing over $k$ and its roots costs only $O(\log(2+X^\delta))$ in the reciprocal sum: the Euler factors at split primes are $1+2/\ell+O(\ell^{-2})$, inert factors are one, and ramified factors are bounded. This proves the claimed bound for the extreme primes.

If $M$ rows contribute mass from $p>X$, each contributes at most $(2-\delta)\log X$ except at these $O(\delta X)+o(X)$ extreme rows, with excess at most $\delta\log X+O(1)$ per extreme row. Hence
$$
 M\ge \left(\frac{1-O(\delta^2)}{2-\delta}-o(1)\right)X ,
$$
which is greater than $X/2$ by a fixed positive proportion for a sufficiently small fixed $\delta$. Discarding the last four rows ensures $p>X$ implies $p>n+4$.

## Turning the resonance into two moving shifted witnesses

For any such $p,n$, the unit class $c\equiv-n!\bmod p^2$ gives both
$$
 p^2\mid n!+c,\qquad p^2\mid(n+4)!-c .
$$
The [published arbitrary-modulus progression result of Nunes](https://doi.org/10.1112/S0025579317000043) supplies a positive squarefree representative $c\ll_\epsilon p^{72/25+\epsilon}$. Both expressions are positive for large $n$. One offset is added and the other is subtracted; the representative can change with $n,p$.

The four-step signed resonance is exceptional. If $P_h(x)=\prod_{j=1}^h(x+j)$, the only repeated-root case among $P_h(x)\pm1$ is $P_4(x)+1=Q(x)^2$. The derivative has exactly one root in each gap between consecutive zeros of $P_h$. For $h\ge5$ the absolute value at every gap midpoint is at least $45/32$, by the explicit products of half-integers minimized in the central gap. Thus no critical value is $1$ or $-1$ for such $h$; direct calculation handles $h\le4$. A prime-square congruence between opposite factorial residues is therefore automatic at this spacing in a way that is absent from the other fixed spacings.

## Very few of the resonances have near-linear witness size

For every fixed $A>0$, the number of rows $n\le X$ with
$$
 n+4<p\le n(\log n)^A,\qquad p^2\mid(n+4)!+n!
$$
is $O_A(X\log\log X/\log X)$. More generally for $0<\eta\le 0.04$, the number with $n+4<p\le n^{1+\eta}$ is $O(\eta X)+o(X)$ with the first implied constant absolute. Therefore the positive-density assertion above can also be made with $p>n^{1+\eta_0}$ for a sufficiently small fixed $\eta_0>0$. The upper bounds apply equally to any fixed signed offset in this exceptional channel.

Here is the sieve argument. For $N<n\le2N$, consider $P<p\le2P$, $P\ge N$. To majorize prime moduli of roots of $Q$, count all modulus-root pairs $(m,\nu)$ with $P<m\le2P$, $Q(\nu)\equiv0\bmod m$, $0\le\nu<m$, and $\nu/m$ in $I=[0,\min(1,2N/P)]$. For squarefree $d$ restrict to $d\mid m$. The total count without the condition on $\nu/m$ is
$$
 P C_Q g(d)+O(\sqrt P\log P),
 \qquad g(\ell)=
 \begin{cases}
 2/(\ell+1)&\ell\equiv\pm1\bmod5,\\
 1/6&\ell=5,\\
 0&\text{otherwise},
 \end{cases}
$$
extended multiplicatively. Indeed the root-count Dirichlet series is $\zeta(s)L(s,\chi_5)/\zeta(2s)$. Dirichlet's hyperbola method and the bounded partial sums of $\chi_5$ give the unrestricted estimate with the displayed error. Requiring $d\mid m$ multiplies it by $2\ell^{-s}/(1+\ell^{-s})$ at each split $\ell\mid d$, by $5^{-s}/(1+5^{-s})$ if $5\mid d$, and by zero at an inert factor. The corresponding series of absolute coefficients, weighted at $s=1/2$, is bounded uniformly in squarefree $d$ (each nontrivial factor has sum at most one, since the smallest split prime is 11). Convolution gives the stated uniform error and the main factor at $s=1$.

For the interval condition, [Ngo, Theorem 1.1](https://doi.org/10.1112/blms.13108) bounds the $h$-th Weyl sum for $d\mid m$ by
$$
 O_\epsilon\big(P^\epsilon(P^{12/13}d^{-11/13}h^{1/13}+h)\big).
$$
The Erdős–Turán inequality truncated at $H$ thus gives count $|I|P C_Qg(d)+R_d$, with summed errors up to $D$ bounded by
$$
 \sum_{d\le D}|R_d|
 \ll_\epsilon P^\epsilon\left(\frac{P}{H}D^\epsilon+
                   P^{12/13}H^{1/13}D^{2/13}+HD+\sqrt P D\right).
$$
Logarithmic factors can be included in $P^\epsilon$; here $\sum_{d\le D}g(d)\ll D^\epsilon$. If $\beta=\log N/\log P\ge 13/14+\tau$ for fixed $\tau>0$, take $D=P^\nu,\ H=P^{1-\beta+\nu}$ with $\nu>0$ sufficiently small in terms of $\tau$, then $\epsilon$ smaller still. All four terms are $o(N/\log P)$, uniformly in that range. Apply the dimension-one upper-bound linear sieve with level $D$ and $z=D^{1/4}$ to the moduli. Its coefficients have absolute value at most one, and $\prod_{\ell<z}(1-g(\ell))\ll1/\log z$ by Mertens in the splitting classes. Every prime modulus in the dyad survives this sieve, so the total of such prime-root pairs is $O_\tau(N/\log P)$.

For the first bound sum over $O_A(\log\log N)$ prime dyads per row dyad. For the second use a fixed $\tau$ valid for all $\eta\le0.04$ and sum over $O(\eta\log N+1)$ prime dyads. Finally sum the row dyads, discarding very small rows at $o(X)$ cost. The argument bounds the occurrence of a large prime in $Q(n)$ in these specific near-linear ranges; it does not count how often either factorial is congruent to a predetermined $c$ at the larger primes.


## Fixed-shift mirror restrictions

For a prime \(p>n+4\) dividing \(Q(n)\), the other root is represented by \(n'=p-5-n\) in the same range, when both rows are positive. Wilson reflection of \((n+4)!\), and \(P_4(n)\equiv-1\bmod p\), give
\[
 n!\,n'!\equiv(-1)^n\pmod p .
\]
Thus if both roots carry the fixed-shift opposite resonance, with \(n!+c,\ (n+4)!-c\) at the first and \(n'!+d,\ (n'+4)!-d\) at the second, where \(c,d>0\) are fixed, then \(cd\equiv(-1)^n\bmod p\). For \(p>cd+1\) this is impossible except \(c=d=1\) and \(n\) even. In particular for fixed \(c>1\), and excluding finitely many primes, the fixed-\(c\) opposite-pair incidence is a matching: at most one such prime per row, and at most one such row per prime.

Even in the remaining signed unit case there is an exact second-digit test. At a root of \(Q\), the identity \(P_4+1=Q^2\) gives \(H_{n+4}-H_n=P_4'(n)/P_4(n)=0\bmod p\). If \(n!\equiv-1\bmod p^2\), then \((n+4)!\equiv1\bmod p^2\), and Wilson reflection gives
\[
 n'!\equiv(-1)^{n+1}\{1+p(H_n-W_p)\}\pmod{p^2}.
\]
Thus the compatible mirror prime is exact-once unless \(H_n=W_p\bmod p\), when it is squared too. This imposes a real extra digit but no unconditional rarity of that digit is asserted here.

There is a useful integer parameterization of the mirrored locations. Let \(k=Q(n)/p\) and \(h=n-k\), so \(h\ge0\) since \(p\ge n+5\) and \(Q(n)<(n+1)(n+5)\). The identity
\[
 Q(n)=(n-h)(n+h+5)+Q(h)
\]
shows that \(\ell=Q(h)/k\) is an integer and
\[
 n=h+k,\qquad n'=h+\ell,\qquad p=2h+k+\ell+5,\qquad k\ell=Q(h).
\]
Conversely any factor pair \(k\ell=Q(h)\) with this \(p\) prime yields the two roots. In particular \(h\ge\sqrt p-O(1)\) by \(k+\ell\le1+Q(h)\), and \(h\le p/4+O(1)\) by the arithmetic-geometric mean inequality. This identifies the complementary positions, not either fixed factorial value there.
