# Large common divisors in factorial differences of powers

*AI-assisted proof note. This is a restriction on representations in [Erdős #399](https://www.erdosproblems.com/399), not a solution to the squarefreeness question in #1102.*

Let $n!=y^k-a^k$ with integers $y>a\ge1$, $k\ge3$, and put $g=\gcd(y,a)$. As $n\to\infty$, uniformly in such representations,
$$
 k\ll\frac{\log n\,\log\log\log n}{\log\log n},\qquad
 \log g\gg n.
$$
In fact if $k\ne4$ then $\log g\gg n\log\log n/\log\log\log n$. At $k=4$ one has
$$
 4\log g\ \ge\ (\log 2-C+o(1))n,\qquad
 C=-\frac{L'}{L}(1,\chi_4)
       -2\sum_{p\equiv3\bmod4}\frac{\log p}{p^2-1}<0,
$$
where $\chi_4$ is the nonprincipal character modulo $4$. These assertions allow arbitrary common divisors; they do not exclude small examples such as $10!=48^4-36^4$. The residue-factor decomposition goes back to [Erdős and Obláth, §§2–5](https://www.renyi.hu/~p_erdos/1937-09.pdf), who treated coprime bases. No priority claim is made for the bounds here.

## 1. Bounds on the exponent

We first show $k\ll(\log n)^4$. Write $V=\log(n!)$. The inequality $y^k-a^k\ge y^{k-1}$ gives $k\le 1+V/\log y=O(n\log n)$. For every prime $n/2<p\le n$, the factorial valuation is one, so $p\nmid g$ and the congruence forces both bases to be units. Discard primes dividing $k$, at most $O(\log n)$. The quantity $d_p=\gcd(k,p-1)$ satisfies
$$
 \sum_{n/2<p\le n}d_p
 \le \sum_{d\mid k}\varphi(d)\#\{1<p\le n:p\equiv1\bmod d\}
 \le n\tau(k).
$$
The last bound counts integers in the progression. There are $\gg n/\log n$ primes with $d_p\ll\tau(k)\log n$, and one fixed value $d$ occurs at least $\gg n/(\tau(k)\log n)$ times among them, since $d_p\mid k$. Their product divides $y^d-a^d$, so $\log y\gg n/(\tau(k)^2\log n)$. It follows that $k\ll\tau(k)^2(\log n)^2\ll k^{1/2}(\log n)^2$, as required.

Now use primes in $(n/k,n]$. For large $n$ these have $p>\max(k,\sqrt n)$ and $v_p(n!)=\lfloor n/p\rfloor<k$, hence $p\nmid gk$. Restrict further to
$$
 p\equiv3\bmod4,\qquad p\not\equiv1\bmod\ell
       \quad\text{for every odd prime }\ell\mid k.
$$
The relative density of these residue classes is
$$
 \delta(k)=\frac12\prod_{\substack{\ell\mid k\\\ell\ \mathrm{odd\ prime}}}
                \left(1-\frac1{\ell-1}\right)
         \gg \frac1{\log\log(3k)}.
$$
For the last inequality apply the prime Mertens product below $(\log(3k))^2$; the remaining prime divisors of $k$ contribute a bounded factor since there are at most $\log k/\log 2$ of them. The common modulus is at most $4k$, which is polylogarithmic in $n$. The Siegel–Walfisz theorem, summed over the permitted classes and partially summed on $(n/k,n]$, gives
$$
 \sum_{\substack{n/k<p\le n\\p\ \mathrm{as\ above}}}\frac{\log p}{p}
   =\delta(k)\log k+o(\delta(k)\log k)
$$
uniformly. At these primes $\gcd(k,p-1)\le2$. Since $p\nmid k$, the order of $y/a\bmod p^{v_p(n!)}$ divides $\gcd(k,p-1)$, so $p^{v_p(n!)}\mid y^2-a^2$. Using $\lfloor n/p\rfloor\ge n/(2p)$ gives
$$
 2\log y\ge \log(y^2-a^2)\gg\delta(k)n\log k.
$$
With the bound $k\le 1+V/\log y$, this proves $k\log k/\log\log(3k)\ll\log n$. Inverting the inequality using the preliminary polylogarithmic bound gives the displayed bound on $k$.

## 2. The odd-prime and higher dyadic cases

Suppose first that an odd prime $\ell$ divides $k$. Set $Y=y^{k/\ell}$, $A=a^{k/\ell}$, $G=g^{k/\ell}$. For $p\ne\ell$ with $p\not\equiv1\bmod\ell$, divide both bases by $p^{v_p(G)}$. If the resulting difference of the $\ell$-th powers is divisible by $p$, the two reduced bases are units. The $\ell$-th power map is then injective in every unit group modulo $p^r$. Consequently
$$
 v_p(Y-A)\ge v_p(n!)-(\ell-1)v_p(G).
$$
It follows from $Y^\ell-A^\ell\ge(Y-A)^\ell$ that
$$
 \frac{V}{\ell}\ge\log(Y-A)\ge
 \left(1-\frac1{\ell-1}-o(1)\right)V-(\ell-1)\log G.
$$
To justify the weighted prime count: $v_p(n!)=n/(p-1)+O(\log n/\log p)$, with total weighted error $O(n)$. The prime $\ell$ contributes $O(n)$. For the class $1\bmod\ell$, split the sum of $\log p/(p-1)$ at $\exp(\sqrt{\log n})$. The contribution below this point is $O(\sqrt{\log n})$ even without the class restriction. Above it use Siegel–Walfisz and partial summation, since the preceding section gives $\ell\ll(\log n)^4$. This proves the estimate uniformly. Rearranging,
$$
 k\log g\ge\left(1-\frac{\ell}{(\ell-1)^2}-o(1)\right)V
            \ge (1/4-o(1))V .
$$

If $k=2^j\ge8$, factor $y^k-a^k$ as $y^2-a^2$ times the factors $y^{2^i}+a^{2^i}$, $1\le i<j$. For $p\equiv3\bmod4$, the latter factors, after dividing the bases by their common power of $p$, are nonzero modulo $p$ by the two-squares criterion. Thus
$$
 v_p(y^2-a^2)=v_p(n!)-(k-2)v_p(g).
$$
Summing and using $\log(y^2-a^2)\le 2V/k$ gives
$$
 k\log g\ge\left(\frac{k-4}{2(k-2)}-o(1)\right)V
            \ge(1/3-o(1))V .
$$
Combining either case with the exponent bound proves the stronger conclusion for $k\ne4$.

## 3. Fourth powers

Here $v_p(y^2+a^2)=2v_p(g)$ for $p\equiv3\bmod4$, and $v_2(y^2+a^2)\le2v_2(g)+1$. As $y^2+a^2>y^2-a^2>0$ we have $\log(y^2-a^2)\le V/2$. Therefore
$$
 4\log g \ge v_2(n!)\log2-\sum_p\chi_4(p)v_p(n!)\log p-2\log2 .
$$
The signed sum divided by $n$ tends to $\sum_p\chi_4(p)\log p/(p-1)$. For powers $p^r$ with $r\ge2$ in Legendre's formula this is dominated convergence. For $r=1$, writing $\vartheta_\chi(t)=\sum_{p\le t}\chi_4(p)\log p$ gives the Riemann sum $n^{-1}\sum_{m\le n}\vartheta_\chi(n/m)$. On compact subintervals in $m/n\in(0,1]$ this tends to the corresponding integral. The omitted tail tends uniformly to zero by $\vartheta_\chi(t)\ll t\exp(-c\sqrt{\log t})$ and dyadic splitting. Thus the limit is $\int_1^\infty\vartheta_\chi(t)\,dt/t^2=\sum_p\chi_4(p)\log p/p$, as desired.

The Euler product identifies the full limit with the displayed $C$: the even powers of primes $p\equiv3\bmod4$ in $-L'/L$ have the opposite sign from those in $\sum_p\chi_4(p)\log p/(p-1)$. Also $L'(1,\chi_4)>0$, since its Dirichlet-beta derivative at 1 is an alternating series starting with $+\log(3)/3$, with strictly decreasing term sizes. This and $L(1,\chi_4)>0$ give $C<0$. Finally $v_2(n!)=n+O(\log n)$, proving the claimed bound.
