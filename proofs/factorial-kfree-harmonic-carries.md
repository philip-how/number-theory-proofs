# A uniform second term for the k-free part of a factorial

An AI-assisted proof note. This concerns the factorization of the unshifted factorial; it does not prove any squarefreeness assertion for shifted factorials in Erdős #1102.

Write $n!=R_k(n)U_k(n)^k$, where $R_k(n)$ is $k$-free. There are absolute constants $c>0$ and $x_0$ such that, for every pair of integers $n,k$ with $k\ge2$ and $x=n/k\ge x_0$,
$$
\log R_k(n)=n\log k+(\sqrt{k}-1)\zeta(1/2)\sqrt n
 +O\!\left(\sqrt{kn}\exp[-c\sqrt{\log(n/k)}]\right),
$$
with an absolute implied constant. In particular, this is a two-term asymptotic uniformly as $n/k\to\infty$. The second term for $k=2$ is already in [Broughan and Casey, Theorem 4.1](https://doi.org/10.1017/S0004972700038089), following Sárközy. For fixed $k$, the leading asymptotic was proved by [Jakimczuk, Theorem 2.1](https://doi.org/10.12988/imf.2017.7542).

## Carries in Legendre's formula

Put $P=\sqrt x$, $m=\lfloor x\rfloor$, and $C=U_k(n)/m!$. For each prime $p$ put
$$
a_j=\frac{\lfloor n/p^j\rfloor\bmod k}{k}
   =\{x/p^j\}-\{n/p^j\}/k.
$$
Since $\lfloor\lfloor n/p^j\rfloor/k\rfloor=\lfloor m/p^j\rfloor$, Legendre's formula gives $v_p(C)=\lfloor\sum_{j\ge1}a_j\rfloor$. In particular $C$ is integral; $0\le a_j\le\min(1,x/p^j)$; and $v_p(C)=0$ for $p>\sqrt n$. The geometric tail past $p^j=x$ gives $v_p(C)\le \log x/\log p+2$.

Take $E=\exp(\kappa\sqrt{\log P})$ with a sufficiently small absolute $\kappa>0$. We use weighted discrepancy on any $(u,v]\subset[P/E,PE]$:
$$
\sum_{\substack{u<p\le v\\\{x/p\}\in I}}\log p
=|I|(\theta(v)-\theta(u))+O(P^{1-\eta})
$$
for all intervals $I\subset[0,1)$ and some absolute $\eta>0$. Here $\theta(y)=\sum_{p\le y}\log p$. Indeed [Sárközy, Lemma 2](https://doi.org/10.1016/0022-314X(85)90017-4) gives Jutila's bound for $\sum_{p\le Y}e(T/p)$:
$$
\ll\big(Y^{1-c_0(\log Y/\log T)^2}+Y^{3/2}T^{-1/2}\big)
          \exp(O((\log\log Y)^2)).
$$
With $T=hP^2$, $1\le h\le P^{1/100}$ and $Y\in[P/E,PE]$, both terms save a fixed power of $P$. Erdős–Turán on $(u,v]$ followed by partial summation gives the stated weighted discrepancy. Endpoint conventions are immaterial to the bound, which holds also for half-open intervals by approximation. We will use $\theta(y)=y+O(y\exp[-c_1\sqrt{\log y}])$. With $\kappa$ small enough, replacing $\theta(v)-\theta(u)$ by $v-u$ in up to $O(E^5)$ such intervals costs $O(PE^{-1})$ in total.

## Small k: \(2\le k\le E\)

The primes $p\le P/\sqrt E$ contribute $O(P/\sqrt E+n^{1/3})$ to $\log C$: beyond the first digit each $p^j\le n$ permits at most one extra carry, and $\sum_{j\ge3}\theta(n^{1/j})\ll n^{1/3}$. The latter is negligible since $n=kP^2\le EP^2$. For the remaining primes up to $\sqrt n$, $p^3>n$. On $p\in(\sqrt{n/(\ell+1)},\sqrt{n/\ell}]$, the carry condition is exactly $\{x/p\}\ge1-(\ell\bmod k)/k$; this threshold follows from $a_1=\lfloor k\{x/p\}\rfloor/k$. There are at most $kE+1$ intervals after truncation. Discrepancy and the prime number theorem replace their weights by lengths times $(\ell\bmod k)/k$. Restoring the omitted real lengths costs at most $P/\sqrt E$. Thus
$$
\log C=\gamma_k\sqrt n+O(PE^{-1/2}),\qquad
\gamma_k=\frac1k\sum_{\ell\ge1}(\ell\bmod k)
                  (\ell^{-1/2}-(\ell+1)^{-1/2})
        =\frac{1-\sqrt k}{k}\zeta(1/2).
$$
For the last equality, sum by parts using the differences $1-k\,1_{k\mid\ell}$ of the residues, then use $\sum_{\ell\le L}\ell^{-1/2}=2\sqrt L+\zeta(1/2)+O(L^{-1/2})$ with $k$ fixed in the evaluation of this infinite series.

## Large k: \(k>E\)

At $p\le P/E$ the bound $v_p(C)\log p\ll\log x$ suffices, with total $O(P\log x/E)$. For $p>PE$, $\sum_{j\ge2}a_j\le x/[p(p-1)]<1$. If there is a carry, $t+1-x/p\le x/[p(p-1)]$ with $t=\lfloor x/p\rfloor$, whence
$$
0<p-\frac{x}{t+1}\le\frac{p}{p-1}<2.
$$
Consequently there are at most two possible integers $p$ per $t\le P/E$, all $p\le x+2$, and each has at most one carry. The total weight in this tail is $O((P/E+1)\log x)$, independent of how large $k$ is.

It remains to count the carries on $[P/E,\min(PE,\sqrt n)]$. Put $v=x/p^2$ and $u=\{x/p\}$. The carry there is
$$
v_p(C)=\lfloor u+\{v\}+\varepsilon_p\rfloor,\qquad
-2/k\le\varepsilon_p\le O(E^3/P),
$$
because $\sum_{j\ge3}a_j\le x/[p^2(p-1)]$. Partition $v\in[0,E^2]$ at integers and then into intervals of mesh at most $E^{-3}$. In each of $O(E^5)$ pieces, bracket the floor above by two fixed step functions of $u$ by taking the endpoints of the range of $\{v\}$ and the indicated error bounds. For real $b$ the mean of $\lfloor u+b\rfloor$ on $[0,1)$ is exactly $b$. Weighted discrepancy applies to the two bracketing functions, each with only a bounded number of jumps and bounded values. The mesh errors total $O(PE\,E^{-3})$; the $2/k$ bracket costs $O(\sqrt n/k)=O(P/\sqrt{k})$; the upper error costs $O(E^4)$. The same bracketing with real lengths after the prime number theorem therefore gives
$$
\log C=P\int_{1/E}^{\min(E,\sqrt{k})}\{z^{-2}\}\,dz+O(PE^{-1/3}).
$$
Possible boundary primes cost $O(\log P)$ at each outer cutoff. Extending the integral to $(0,\infty)$ costs $O(1/E+1/\sqrt{k})$ before multiplication by $P$. Substitution $v=z^{-2}$ and the fractional-part integral for zeta give
$$
\int_0^\infty\{z^{-2}\}\,dz
=1+\tfrac12\int_1^\infty\{v\}v^{-3/2}\,dv=-\zeta(1/2).
$$
Thus again $\log C=\gamma_k\sqrt n+O(PE^{-1/3})$, since $\gamma_k\sqrt n=-\zeta(1/2)P(1-1/\sqrt k)$.

Finally Stirling gives $\log n!-k\log m!=n\log k+O(k\log(2x))$, including the effect of $m=\lfloor x\rfloor$. Subtracting $k\log C$ and absorbing that error proves the theorem. The cancellation occurs at primes of scale $\sqrt{n/k}$, not $\sqrt n$ when $k$ grows.
