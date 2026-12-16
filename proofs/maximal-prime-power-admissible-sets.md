# Two bounds for maximal prime-power-admissible sets

Fix an integer $r\ge2$ and let $\rho_r=1/\zeta(r)$. Let $A_r(x)$ be the largest cardinality of a subset of $\{1,\ldots,x\}$ missing at least one residue class modulo $p^r$ for every prime $p$; take $x$ to be an integer. Then
$$
\liminf_{x\to\infty}
\frac{A_r(x)-\rho_rx}
{x^{1/r}(\log x)^{-1/r}(\log\log x)^{-(r-1)/r}}
\ \ge\ \frac{(r\rho_r)^{1/r}}{r-1},
\qquad
A_r(x)-\rho_rx\ll_r
\frac{x^{2/(r+1)}}{(\log x)^{2r/(r+1)}}.
$$
In the squarefree case the lower bound has coefficient $\sqrt{12}/\pi$ at scale $\sqrt{x/(\log x\log\log x)}$, and the upper bound is $O(x^{2/3}/(\log x)^{4/3})$.

[Van Doorn and Tao, Theorem 9](https://arxiv.org/abs/2512.01087), prove lower and upper bounds of order $\sqrt{x}/\log x$ and $x^{4/5}$ respectively for this surplus when $r=2$. For the equivalent uniform upper count in shifted intervals, [Helfgott gives the $O(x^{2/3})$ bound by Selberg sieve](https://mathoverflow.net/questions/429365/square-free-numbers-in-an-interval/431816). The lower bound below combines the random deletion step from van Doorn–Tao with the classical CRT covering construction for long runs of non-$r$-free integers; see [Jiang, Section 5](https://arxiv.org/abs/2609.09221) for the sharp covering-modulus scale. The upper bound below uses a descending, stopped inclusion–exclusion. These estimates do not settle the fixed-shift squarefreeness questions for powers or factorials in Erdős #1102.

## Lower bound: make the remaining deletions redundant

For a large positive integer $k$, cover $\{0,\ldots,k-1\}$ by one class $i_q\bmod q^r$ for each of a finite collection of distinct primes $q$. First take the zero classes for primes $q\le z=\sqrt{\log k}$. They leave $(\rho_r+o(1))k$ positions: the period is $\prod_{q\le z}q^r=\exp(O_r(z))=k^{o(1)}$, and the proportion in one period is $\prod_{q\le z}(1-q^{-r})$. Assign one fresh prime to each remaining position, taking the first available primes above $z$. The largest prime used is $O_r(k\log k)$ by the prime number theorem, and the modulus $M=\prod_q q^r$ satisfies
$$
\log M\le(r\rho_r+o(1))k\log k.
$$

Fix $0<c<1/(r\rho_r)$, and take $k=\lfloor c\log x/\log\log x\rfloor$ and $y=(x/k)^{1/r}$. For large $x$, every prime in the covering construction is at most $y$ and $M<x/k$. Delete any one class $a_q\bmod q^r$ for each prime $q\le y$. For each prime $p>y$, the CRT gives $1\le a\le M<p^r$ such that
$$
a+i_qp^r\equiv a_q\pmod{q^r}
$$
for each covering prime $q$. Every integer in $[1,x]$ congruent to $a\bmod p^r$ has the form $a+ip^r$ with $0\le i<k$, since $kp^r>x$. Its index $i$ is covered by some $i_q\bmod q^r$, so it was already deleted. Thus every choice of small-prime deletions produces an admissible survivor set.

The average size over independent uniform choices of the small classes is $x\prod_{q\le y}(1-q^{-r})$. Partial summation using the prime number theorem gives $\sum_{p>y}p^{-r}\sim y^{1-r}/((r-1)\log y)$. Therefore
$$
A_r(x)-\rho_rx\ \ge\
\left(\frac{r\rho_r}{r-1}c^{(r-1)/r}+o(1)\right)
\frac{x^{1/r}}{(\log x)^{1/r}(\log\log x)^{(r-1)/r}}.
$$
Let $c$ increase to $1/(r\rho_r)$.

## Upper bound: stop the descending inclusion–exclusion

Fix excluded classes and write $I_p(n)$ for the indicator that $n$ is in the excluded class modulo $p^r$. Initially use only primes $p\le Z$, with $Z\ge Y$ for a cutoff $Y$ to be chosen. For $c\le\infty$, let $F(c)$ be the product of $1-I_p$ over these primes $p<c$. Its exact expansion by the largest prime is
$$
F(c)=1-\sum_{p<c}I_p F(p).
$$
At a node with an even prefix product $d$ and current cutoff $c$ (the last, smallest prime in the prefix, or $\infty$ at the root), retain a subset of the outer terms. Omitted terms are nonpositive. For each retained $p$, substitute the same exact expansion for $F(p)$, obtaining a negative single term $-I_p$ and positive child terms $I_p I_q F(q)$ for all $q<p$. Each positive child can in turn be replaced by its recursively constructed upper bound. This yields a pointwise upper bound $U$ for the root product.

At the root retain all $p\le Y$. At every other node retain a term only if $dp^2\le D$, where $D=Y^{3/2}$. The polynomial stabilizes for $Z\ge Y$. Apart from the root's first two levels, each monomial has product at most $D$: the new indices are $dp$ and $dpq<dp^2$. The primes of any monomial are distinct and their descending order is unique, so each monomial occurs once with coefficient $+1$ or $-1$. There are $O(D+\pi(Y)^2)$ monomials. By the CRT, the interval sum of a monomial of product $d$ differs from $x/d^r$ by less than one. Hence the interval sum of $U$ is at most $x\mathbb E U+O(D+\pi(Y)^2)$, where the expectation refers to independent indicators of means $p^{-r}$.

In this independent model, the error over the exact product propagates from each omitted term at a prefix $d$ with a factor at most $d^{-r}p^{-r}$. This follows by recursively subtracting the exact expansion from the upper one; each retained child multiplies the child error by two new indicators. At the root the exact omitted contribution, after letting $Z\to\infty$, is $\prod_{p\le Y}(1-p^{-r})-\rho_r$. At a nonroot omission $d>p^2$ because the prefix includes at least two primes, both greater than $p$. Distinct descending prefixes have distinct products. Relaxing $d$ to all integers, the sum of all such nonroot contributions is bounded by
$$
\sum_p p^{-r}\!\!\sum_{d>\max(p^2,D/p^2)}d^{-r}
\ \ll_r D^{-3(r-1)/4},
$$
where replacing $>$ by $\ge$ if needed has no effect on the bound. Indeed split at $p=D^{1/4}$ and bound the prime sums by integer sums: below the split the summand is $O_r(D^{1-r}p^{r-2})$, and above it the summand is $O_r(p^{2-3r})$.

The nonroot error is $o(Y^{1-r}/\log Y)$ with $D=Y^{3/2}$, while $D=o(\pi(Y)^2)$. The root monomials other than the constant have count at most $\pi(Y)+\binom{\pi(Y)}2$. We obtain, more precisely,
$$
A_r(x)-\rho_rx
\le
\left(\frac{\rho_r}{r-1}+o(1)\right)\frac{xY^{1-r}}{\log Y}
+\left(\frac12+o(1)\right)\frac{Y^2}{(\log Y)^2}.
$$
Taking $Y=(\rho_r x\log x/(r+1))^{1/(r+1)}$ gives the stated upper bound. It also gives the limsup coefficient $\tfrac{(r+1)^3}{2(r-1)}(\rho_r/(r+1))^{2/(r+1)}$ at the upper-bound scale.

For comparison with shifted intervals, the quantities are equal: $A_r(x)$ is the maximum possible number of $r$-free integers in an interval of length $x$. One direction follows because $r$-free integers miss the zero class at every prime. For the other, use the CRT to realize the excluded residues of a maximizing set as a translate for $p\le x^{1/r}$. For each $p>x^{1/r}$, the shifted interval has at most one point in the zero class. To conclude equality, fix the translate modulo the small-prime powers and additionally force all the elements of the maximizing set to remain $r$-free. This is possible by admissibility: the density of translations making every member $r$-free is the positive product $\prod_p(1-\nu_p/p^r)$, where $\nu_p$ is the number of represented residue classes of the maximizing set. For completeness, the finite-prime CRT gives the product through any cutoff $B$, and for a finite set of shifts the number of translations $1\le m\le T$ spoiled by any $p>B$ is at most $x\sum_{B<p\le(T+x)^{1/r}}(T/p^r+1)$, which is $O_r(xT B^{1-r}+x(T+x)^{1/r})$. First let $T\to\infty$, then $B\to\infty$ with $x$ fixed. This verifies the positive product and the equivalence.
