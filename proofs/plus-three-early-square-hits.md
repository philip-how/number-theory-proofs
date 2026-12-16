# Early ordinary square hits for $2^n+3$

Call an odd prime $p$ ordinary when $2^{p-1}\not\equiv1\pmod{p^2}$. An **early hit** is an ordinary prime $p$ with $p^2\mid2^n+3$ for some $1\le n<p$. There is at most one such $n$ per prime, and it can be found without a discrete logarithm.

For $p\ge5$ define the Fermat quotient $q_p(b)=(b^{p-1}-1)/p\bmod p$. Raising a square hit to the power $p-1$ gives
$$
 n q_p(2)\equiv q_p(3)\pmod p.
$$
For an ordinary prime this gives one candidate $n$ in $[0,p-1]$. Reject $n=0$ and test the original congruence at the remaining candidate. The tests do not claim that the Fermat-quotient equality alone suffices. Also neither 2 nor 3 divides any positive-row term.

## Extended exact census: prime bound \(10^9\)

Both [the direct implementation](../scripts/early-square-census.cpp) and [an independent segmented implementation](../scripts/early-square-census-independent.cpp) tested **all 50,847,532 primes \(p\ge5\) through \(10^9\)**. The only ordinary early pair was still \((395,937)\); the only nonordinary primes were \(1093,3511\) and neither is Wieferich to base 3. All modular arithmetic used exact integers.

The direct pass computes \(q_p(2),q_p(3)\) at exponent \(p-1\), obtains the unique candidate \(n<p\) using extended Euclid, and checks the original equation modulo \(p^2\). The independent pass uses a separate segmented sieve, the residues \(2^p,3^p\bmod p^2\), and a modular inverse computed by Fermat's theorem. It checks the remaining candidate modulo \(p\) only: the quotient equality ensures the lift because \(2^n/(-3)\) is already \(1\bmod p\), and on \(1+p\mathbb Z/p^2\mathbb Z\) the Fermat quotient has trivial kernel. The two counts and remaining pairs coincide.

This tests the **prime bound** \(10^9\), not a billion different primes and not all possible primes. It supplies no asymptotic high-tail estimate.


A complementary exact calculation in the exponent variable gives the following numbers for \(1\le n\le10^6\), with all squared-prime tests through the same prime bound \(10^9\):

| Quantity | Count |
| --- | ---: |
| Exponents avoiding every tested square | 882,133 |
| Prime exponents avoiding every tested square | 62,382 |
| Completed runs of 19 such consecutive exponents inside the interval | 2,823 |

To reproduce, for each \(5\le p\le10^6\) ordinary, compute \(w=q_p(3)/q_p(2)\bmod p\), mark each positive \(n\le10^6\) with \(n\equiv w\bmod p\) for which \(2^n\equiv-3\bmod p\), and then count unmarked rows. Their first-digit test is sufficient after the quotient filter as above. The one-billion census rules out any additional mark with \(10^6<p\le10^9\): such a hit would be early and \((395,937)\) is below this range. There are no common-Wieferich primes in the tested range. Run lengths still use a finite prime cutoff; [the unconditional truncated-run theorem](plus-three-cutoff-and-squarefree-runs.md) is separate.

## Original exact finite census

Through $20{,}000{,}000$ the only early hit is $(n,p)=(395,937)$, with valuation exactly two. Of the 1,270,605 tested primes $p\ge5$, only 1093 and 3511 are nonordinary, and neither has $q_p(3)=0$. The computation below was cross-checked with an independent exact-integer implementation. It is a finite search on the **prime** variable, not an assertion ruling out larger square divisors of any row.

~~~python
from math import isqrt

limit = 20_000_000
prime = bytearray(b"\x01") * (limit + 1)
prime[0:2] = b"\x00\x00"
for i in range(2, isqrt(limit) + 1):
    if prime[i]:
        prime[i*i:limit+1:i] = bytes((limit - i*i)//i + 1)

ordinary_hits = []
wieferich, common = [], []
tested = 0
for p in range(5, limit + 1, 2):
    if not prime[p]:
        continue
    tested += 1
    p2 = p*p
    q2 = (pow(2, p-1, p2) - 1) // p
    q3 = (pow(3, p-1, p2) - 1) // p
    if not q2:
        wieferich.append(p)
        if not q3:
            common.append(p)
        continue
    n = q3 * pow(q2, -1, p) % p
    if n and pow(2, n, p2) == p2 - 3:
        ordinary_hits.append((n, p))

assert tested == 1_270_605
assert wieferich == [1093, 3511] and common == []
assert ordinary_hits == [(395, 937)]
assert (pow(2, 395, 937**3) + 3) % (937**3) == 434 * 937**2
~~~

## A conditional way this could close the high tail

Let $U(Y)$ count early-hit primes through $Y$. If
$$
 \liminf_{Y\to\infty} \frac{U(Y)}{\log Y}=0,
$$
a positive upper density of exponents avoids **all ordinary squares**. If, in addition, only finitely many primes are Wieferich to both bases 2 and 3, then a positive upper density of exponents has $2^n+3$ squarefree. Neither hypothesis follows from the census.

Here are the details, including how to preserve the small-prime sieve on a chosen progression. Begin with any fixed modulus $M_0$ and take $n\equiv1\bmod M$. Enlarge $M_0$ to a fixed multiple $M$ such that $\operatorname{ord}_{p^2}(2)\mid M$ for every odd prime $p\mid M$. This closure is finite: new prime factors introduced by the orders are strictly smaller than the odd prime being processed, and after collecting this finite set it suffices to take one least common multiple of $M_0$ and their orders. Thus every prime divisor of $M$ is already square-safe; at odd $p\mid M$ the term is congruent to $5$ modulo $p^2$, and the term is odd.

For ordinary $p$ not dividing $M$, an excluded class has period $p\operatorname{ord}_{p}(2)$. Process the ordinary primes through a fixed threshold $P$ in increasing order. The residue coordinate modulo $p$ is unconstrained by $M$ or by the smaller primes' periods; conditioning on the tame factor $\operatorname{ord}_{p}(2)\mid p-1$ does not affect that coordinate. The relative survival factor is at least $1-1/p$ at each step. Mertens's theorem therefore bounds the finite surviving density from below by $\gg 1/(M\log P)$.

For $P<p\le\kappa X\log X$, the ordinary squares remove at most
$$
 X\sum_{p>P}\frac1{p\operatorname{ord}_{p}(2)}+\pi(\kappa X\log X)
$$
rows up to $X$. The order tail is $O(P^{-1/3})$ by the dyadic product argument in [the fixed-translate note](chosen-translate-square-divisor-confinement.md). Choose $P$ large (with $M$ fixed), then $\kappa>0$ small, so the sum of these losses is less than the finite surviving density. This leaves $\gg_M X$ rows.

Along a subsequence where $U(Y)=o(\log Y)$ put $X=\lfloor 2\log_2Y\rfloor-1$. Every squared prime on rows up to $X$ is less than $Y$. A remaining ordinary squared prime has $p>\kappa X\log X>X$, so it is early, and each such prime removes at most one row. There are only $o(X)$ of them by hypothesis.

Finally, a nonordinary $p^2$ witness forces $q_p(3)=0$ as well. If the common-Wieferich primes are finite, put all their orders modulo $p^2$ into the starting $M_0$. This removes those primes for the same reason that $2^1+3=5$ is squarefree. A squarefree subsequence here would answer the two base-two families in Erdős #1102 by a fixed positive translate. The high-prime hypothesis remains open.

## Unconditional exclusion around many rational slopes

There is a separate unconditional bound that includes Wieferich primes and in fact counts prime divisibility, not only square hits. Given $A,W\ge1$, count $(n,p)$ with $1\le n\le X<p$, $p\mid 2^n+3$ and
$$
 \left|n-\frac ba(p-1)\right|\le W
 \quad\text{for some integers }1\le a\le A,\ b.
$$
Their number is
$$
 \ll \frac{A^3W(1+W)\log(2A)}{\log X}. \tag{1}
$$
Thus if $A\le X^\eta$ and $W\le X^\alpha$ with $3\eta+2\alpha<1$, the union of all these rational bands accounts for $o(X/\log X)$ rows, even before restricting to prime exponents. The numerators do not enter the bound. This concerns the union of specified bands, not generic ratios $n/(p-1)$.

For the proof set $s=an-b(p-1)$; then $|s|\le aW$ and $p$ divides the nonzero integer
$$
 2^{s_+}-(-3)^a2^{s_-},\qquad s_+=\max(s,0),\quad s_-=\max(-s,0).
$$
Here we use $2^{p-1}\equiv1\bmod p$ and the multiplicative independence of 2 and 3. This integer has logarithmic absolute value $O(a(1+W))$, so for each $a,s$ it has $O(a(1+W)/\log X)$ prime divisors above $X$.

For each such prime put $g=\gcd(a,p-1)$. Necessarily $g\mid s$, and the congruence $an\equiv s\bmod p-1$ allows $O(g)$ rows up to $X$ because $p>X$. For each divisor $g\mid a$, there are $O(aW/g)$ allowable $s$. The factor $g$ in the row count cancels with this saving in the number of $s$. Summing over the divisors of $a$ and then over $a$ yields
$$
 \ll \frac{W(1+W)}{\log X}\sum_{a\le A}a^2\tau(a),
$$
which proves (1). The argument works for any fixed positive shift in place of 3 that has an odd prime divisor, with a constant depending on that shift.

## A weaker conditional criterion via the anchor quotient

For an odd prime \(p\ge5\), say \(p\) is ordinary if \(2^{p-1}\not\equiv1\pmod{p^2}\). Define
\[
 U(H)=\#\{p\le H:\ p\text{ ordinary},\quad p^2\mid 2^n+3
                  \text{ for at least one }1\le n<p\},
\]
as above.
Let \(\mathcal W\) be the set of primes \(p\ge5\) Wieferich to both bases \(2\) and \(3\), write \(W(H)=\#\{p\in\mathcal W:p\le H\}\), and set \(r_p=\operatorname{ord}_p(-3/2)\).

**Proposition.** Suppose
\[
 \liminf_{H\to\infty}\frac{U(H)+W(H)}{\log H}=0,
 \qquad \sum_{p\in\mathcal W}\frac1{r_p}<\infty .
\]
Then \(2^n+3\) is squarefree on a set of positive upper natural density. In particular it is enough to assume \(\liminf_{H\to\infty} U(H)/\log H=0\) and \(\sum_{p\in\mathcal W}1/\log p<\infty\). The common-Wieferich set need not be finite under either formulation.

**Proof.** Since \(p\mid(-3)^{r_p}-2^{r_p}\), a nonzero integer of absolute value at most \(2\cdot3^{r_p}\), we have \(r_p\gg\log p\). Hence \(\sum_{p\ge5}1/(p r_p)\) converges by the prime number theorem. Choose a fixed \(Y\ge5\) such that the tails in this series and in \(\sum_{p\in\mathcal W}1/r_p\) beyond \(Y\) are each at most \(1/16\). Let \(L\) be the least common multiple of \(\operatorname{ord}_{p^2}(2)\) over the odd primes \(p\le Y\). The terms with \(n=1+Lm\) are congruent to \(5\) modulo \(p^2\) for every such odd \(p\), and are odd. Thus no prime up to \(Y\) divides these terms to second order. Moreover every prime factor of \(L\) is at most \(Y\), since each order divides \(p(p-1)\).

For \(p>Y\), a square hit in \(m\) solves
\[
 (2^L)^m\equiv-3/2\pmod{p^2}.
\]
If this equation is soluble, it specifies one class modulo \(t_p=\operatorname{ord}_{p^2}(2^L)\), with \(r_p\mid t_p\) after reduction modulo \(p\). At an ordinary prime, \(p\mid t_p\) because \(p\nmid L\) and the order of \(2\) lifts by a factor \(p\). Since \(p\nmid r_p\), the period is divisible by \(p r_p\). At a nonordinary prime, a square hit forces \(p\in\mathcal W\): raise the original equation \(2^n\equiv-3\pmod{p^2}\) to the power \(p-1\).

Choose \(H_j\to\infty\) along the *shared* liminf in the proposition, and put \(X_j=\lfloor(2\log_2 H_j-3)/L\rfloor\), with \(X=X_j\) below. Then \(n=1+Lm\le 2\log_2 H_j-2\) for \(1\le m\le X\), so \(2^n+3<H_j^2\) for large \(j\). Thus every squared prime factor in this multiplier block is less than \(H_j\). For \(Y<p\le b X\log X\) ordinary, the total number of rows hit is at most
\[
 X\sum_{p>Y}\frac1{p r_p}+\pi(bX\log X)\le X/16+X/16
\]
for a sufficiently small fixed \(b>0\) and all large \(X\), using the prime number theorem. For larger ordinary \(p\), we eventually have \(p>bX\log X>1+LX\), since \(L\) is fixed. Each such prime hitting the block is counted by \(U(H_j)\); it hits at most one row because its period in \(m\) is divisible by \(p>X\). Thus this loss is \(o(\log H_j)=o(X)\).

The loss from nonordinary primes is at most
\[
 X\sum_{\substack{p>Y\\p\in\mathcal W}}\frac1{r_p}+W(H_j)
 \le X/16+o(X).
\]
Here the \(o(X)\) terms for ordinary and nonordinary primes use the same sequence \(H_j\), and \(X_j\asymp_L\log H_j\). At least \(X/2\) multipliers survive for all sufficiently large \(j\), so the upper natural density in the exponent variable is at least \(1/(2L)>0\).

Finally, under the simpler sufficient hypothesis \(\sum_{p\in\mathcal W}1/\log p<\infty\), the order lower bound gives the required reciprocal-order convergence. Also \(W(H)=o(\log H)\): for fixed \(Y\),
\[
 \frac{W(H)-W(Y)}{\log H}\le
 \sum_{\substack{Y<p\le H\\p\in\mathcal W}}\frac1{\log p},
\]
and first taking \(H\to\infty\) and then \(Y\to\infty\) gives the claim. Hence one can choose \(H_j\) along the liminf for \(U\) alone in that formulation. Neither sparsity hypothesis follows from the finite early-hit census. \(\square\)
