# Lower deviations for $r$-free numbers and a sharp finite translate threshold

*AI-assisted proof note, December 2026. This concerns densities of intervals and sets of positive upper density. It does not solve the fixed powers or factorial cases of Erdős #1102.*

Fix $r\ge2$, write $q=1/\zeta(r)$, and let $H$ be a large integer. Let $P_r(H,K)$ be the natural density of integers $n$ for which at most $K$ of $n+1,\ldots,n+H$ are $r$-free. Let $B_r(H,K)$ be the supremum of the upper natural densities of sets $A\subseteq\mathbb N$ for which at most $K$ shifts $1\le j\le H$ have
$$
\overline d\bigl(\{n\in A:n+j\ \text{is }r\text{-free}\}\bigr)>0.
$$
Set $U=\lfloor qH\rfloor$, $m=U-K>0$, and $J_r=\pi/(r\sin(\pi/r))$. Uniformly in the regime
$$
m\big/\left(H^{3/(2r+1)}(\log H)^{1-6r/(2r+1)}\right)\ \longrightarrow\ \infty,
$$
we have
$$
\begin{aligned}
\log B_r(H,K)
 &=-(r-1)m\log m-rm\log\log m+(r-1+r\log J_r)m+o(m),\\
\log P_r(H,K)
 &=\log B_r(H,K)+\log\binom{U}{K}+o(m).
\end{aligned}
\tag{1}
$$
The density of intervals with *exactly* $K$ survivors has the same logarithmic asymptotic as $P_r(H,K)$. In particular both formulas cover every fixed $K/H\to\lambda<q$; the binomial term then is the usual entropy correction to order $H$. At $K=0$, the formulas recover [Jiang's three-term gap-density asymptotic](https://arxiv.org/abs/2609.09221), whose leading term is due to [Grimmett](https://www.statslab.cam.ac.uk/~grg1000/papers/USsieve.pdf). The finite translate formulation quantifies the positive-density obstruction behind [van Doorn–Tao's property $P$ theorem](https://arxiv.org/abs/2512.01087).

## 1. A uniform lower bound for the truncated sieve

Choose an arbitrary excluded class modulo $p^r$ for each prime $p\le Y=H^{1/r}$, and let $M$ be the number of survivors in $[1,H]$. Then
$$
 M\ge qH-O_r(D),\qquad D=(H/(\log H)^{2r})^{3/(2r+1)}.
\tag{2}
$$
The estimate is uniform in the excluded classes. We give the signed sieve proof because control at this scale is useful when the deficit $m$ is sublinear.

Write $I_p(n)$ for an excluded-class indicator, $I_d=\prod_{p\mid d}I_p$ for squarefree $d$, and $F(c)=\prod_{p<c,\ p\le Y}(1-I_p)$. The largest-prime expansion is $F(c)=1-\sum_{p<c,\ p\le Y}I_pF(p)$. At the root include every negative term $-I_pF(p)$. At a negative node whose prefix has odd product $d$, with primes descending and current cutoff $c$, expand
$$
 -I_dF(c)=-I_d+\sum_{\ell<c}I_dI_\ell F(\ell).
$$
Omitting any of the positive summands gives a lower bound. For a retained $\ell$, expand $F(\ell)$ once more, giving a positive monomial $I_{d\ell}$ and new negative nodes $-I_{d\ell s}F(s)$ for primes $s<\ell$. Thus a repeated choice of retained primes gives a pointwise lower-bound polynomial.

Put $Z=D^{1/3}\log D$, $\eta=2+1/(2r)$, and $T(p)=Z(Z/p)^{r/(r+1)}$. At the first negative prefix $d=p$, keep all $\ell<p$ for $p\le Z$; for $Z<p\le Z^\eta$ keep $\ell\le T(p)$, $\ell<p$; for $p>Z^\eta$ keep none. At any later negative node retain $\ell$ only if $d\ell^2\le D$. The only monomials of product possibly exceeding $D$ come from the root and its first pair of expansion levels. By descending uniqueness every monomial has coefficient $1$ or $-1$ and occurs once. The count of endpoints in interval summation is
$$
 O_r\!\left(D+\pi(Y)+\pi(Z)^3+
  \sum_{Z<p\le Z^\eta}\pi(T(p))^2\right)=O_r(D).
\tag{3}
$$
Indeed $\log T(p)\asymp_r \log Z$ on the indicated range (at the upper endpoint $T=Z^{1/(2(r+1))}$). The prime tail estimate with exponent $2r/(r+1)>1$ gives
$$
 \sum_{Z<p\le Z^\eta}\pi(T(p))^2
 \ll_r \frac{Z^{2+2r/(r+1)}}{(\log Z)^2}
       \sum_{p>Z}p^{-2r/(r+1)}
 \ll_r Z^3/(\log Z)^3.
$$
The choice of $Z$ and $Y=o(D)$ finish the estimate.

In the independent model with means $p^{-r}$, omitted terms cost at most their prefix weight $d^{-r}\ell^{-r}$. This follows by recursively subtracting the chosen polynomial from the exact expansion; all the error propagation coefficients between successive negative nodes are positive. For first prefixes $Z<p\le Z^\eta$, the omitted mass is at most
$$
 \sum_{Z<p\le Z^\eta}p^{-r}\sum_{\ell>T(p)}\ell^{-r}
 \ll_r Z^{-2(r-1)}/(\log Z)^2 .
$$
Indeed the inner prime tail is $O_r(T(p)^{1-r}/\log Z)$; after substitution the sum over $p$ is again a $p^{-2r/(r+1)}$ tail. First prefixes above $Z^\eta$ cost $O_r(Z^{-\eta(r-1)}/\log Z)$, smaller still. At a later omitted node, $d$ has at least three distinct prime factors exceeding $\ell$, and $d\ell^2>D$. Summing over all integers $d$ satisfying these necessary conditions bounds their contribution by
$$
 \sum_\ell \ell^{-r}\sum_{d>\max(\ell^3,D/\ell^2)}d^{-r}
       \ll_r D^{-4(r-1)/5},
$$
using integer sums below and above $\ell=D^{1/5}$. Replacing a strict inequality by a weak one at a boundary does not change the estimate. Thus the independent expectation is at least $\prod_{p\le Y}(1-p^{-r})-O_r(D^{-2(r-1)/3}/(\log D)^{2r})$. Each monomial has interval count $H/d^r+O(1)$ by CRT. Applying (3) and the choice of $D$ proves (2).

The average of $M$ over all excluded classes is $H\prod_{p\le Y}(1-p^{-r})=qH+O_r(H^{1/r}/\log H)$. So there is one class modulo $\prod_{p\le Y}p^r$ with $M$ at most this average. Its density is $\exp(-O_r(H^{1/r}))$. We will use this class for lower bounds and (2) for upper bounds.

## 2. Exact distinct-hit assignments

For a fixed class through $Y$, condition on its eligible $M$ positions. Each prime $p>Y$ hits at most one of those positions, since $p^r>H$, with probability $p^{-r}$ per position. Different primes act independently. This CRT probability equals the natural density: for a fixed $H$, discarding primes beyond $P$ affects upper density by at most $H\sum_{p>P}p^{-r}$, using the usual interval count and $p\le(N+H)^{1/r}$ on $n\le N$, then taking $N\to\infty$.

Write $e_j=e_j(\{p^{-r}:p>Y\})$ for the $j$-th elementary symmetric sum. The probability of at least $j$ distinct eligible positions being hit is bounded above by $(M)_j e_j$, simply summing over $j$ chosen primes and ordered distinct positions. A lower bound for *exactly* $j$ distinct positions hit is
$$
 (M)_j e_j\prod_{p>Y}(1-Mp^{-r}).
\tag{4}
$$
For (4), require exactly the $j$ assigned primes to hit any eligible position, each hitting its own assigned position. All other large primes must miss the eligible set. These events are disjoint over assignments. Multiplying by the no-hit factors for all primes rather than only unassigned primes only decreases their probability. For all sufficiently large $H$, $M\le(q+o(1))H$ uniformly, by the period count using primes $p\le c_r\log H$ whose moduli product is at most $\sqrt H$. Thus the product in (4) has logarithm $O_r(H^{1/r}/\log H)$ in absolute value. If instead $j$ specific eligible positions must all be hit, the identical argument gives the sandwich between $j!e_j$ times this product and $j!e_j$. The lower event can still insist that none of the other eligible positions be hit.

In the upper bound for $P_r(H,K)$, $j=M-K$. The bound $(M)_j e_j=(M!/K!)e_{M-K}$ decreases with $M$ over the relevant range, since
$$
 \frac{(M+1)e_{j+1}}{e_j}
 \le \frac{M+1}{j+1}\sum_{p>Y}p^{-r}=o(1)
$$
by (2), $j\sim m$ at the lower cutoff, and $m\gg H^{1/r}$. For every larger $M$, the right-hand side is no larger, because $(M+1)/(M-K+1)$ decreases. Hence the worst upper bound is at $M=\lfloor qH-O_r(D)\rfloor$. For a matching lower bound, use the class with $M$ at most its average, and (4). Taking natural logarithms the offsets in $M,j$ will cost $o(m)$, as justified below. This works for $\le K$ and for exactly $K$.

For the extremal density $B_r(H,K)$, fix the set $S\subset[1,H]$ of at most $K$ allowed good shifts, enlarging to size $K$ if necessary. The union of all intersections at the other finitely many shifts has upper density zero. Thus the upper density of $A$ is at most the natural density of starts having every shift outside $S$ non-$r$-free. Conversely the latter set itself has no good shift outside $S$. Given a small-prime class with $M$ eligible positions, the prescribed complement has size at least $M-K$. Apply the $j!e_j$ upper bound, which decreases with $j$ since the ratio is at most $\sum_{p>Y}p^{-r}$. For the lower bound, choose $S$ to consist of $K$ of the eligible positions in the class with $M$ at most its average, and use the lower bound with the exact prescribed complement. This achieves the upper logarithmic asymptotic without the entropy factor.

## 3. Evaluation

For $j\sim m$ in the stated range,
$$
 \log e_j=-rj\log j-rj\log\log j+r(1+\log J_r)j+o(j).
\tag{5}
$$
This is the elementary symmetric estimate in [Jiang, §§2–4](https://arxiv.org/html/2609.09221v4), with the same normalizing prime sum but variable $j$. To verify its uniform range here, use the exact saddle $s>0$ satisfying $\sum_{p>Y}(1+(p/s)^r)^{-1}=j$. Partial summation and the prime number theorem give $s=(1+o(1))j\log j/J_r$; the omitted small primes cost at most $\pi(Y)=o(j)$ in this equation. The sum $\sum_p\log(1+(s/p)^r)\sim rJ_r s/\log s$ loses only $O(\pi(Y)\log s)=O(H^{1/r})=o(j)$ from the omitted primes. The Bernoulli coefficient comparison at integer mean in Jiang's Lemma 2.4 loses $O(\log j)$. These estimates give (5).

Replacing $M$ by $U$ and $j$ by $m$ affects the explicit logarithms of the falling factorial, factorial, and (5) by $O_r((D+1)\log H)=o(m)$. The modulus cost $O_r(H^{1/r})$ and the product loss in (4) are also $o(m)$. Apply Stirling to $m!e_m$ and use $(U)_m=m!\binom{U}{K}$ to obtain (1). No estimate here is a uniform relative count of such rare windows with starting points bounded in terms of $H$; natural density first lets the starting-point range tend to infinity for each fixed window length.


## 4. A right-tail lower bound at the covering scale

Recall the pointwise surplus construction in [the maximal admissible-set note](maximal-prime-power-admissible-sets.md). In fact it also gives a right-tail **frequency** estimate. Fix $0<\kappa<1/(rq)$ and $0<\epsilon<1$. Uniformly for integers $1\le k\le\kappa\log H/\log\log H$, set
$$
 b_{H,k}=\frac{H^{1/r}k^{1-1/r}}{\log H}.
$$
Windows with at least $qH+(1-\epsilon)\frac{rq}{r-1}b_{H,k}$ $r$-free positions have density at least
$$
 \exp\!\bigl(-O_{r,\kappa,\epsilon}(b_{H,k}\log(k+2))\bigr).
\tag{6}
$$
At the upper end of the $k$ range, the exponent on the right has scale $(H\log\log H/\log H)^{1/r}$. This is a lower bound on frequency, not a matching large-deviation upper bound.

For the proof put $y=(H/k)^{1/r}$ and first sieve only with $q'\le y$ (here $q'$ denotes a prime, not the constant $q$). The number $M_y$ of surviving positions has
$$
 \mathbb E M_y=qH+\left(\frac{rq}{r-1}+o(1)\right)b_{H,k},\qquad
 \operatorname{Var}(M_y)\ll_r H^{1/r}.
\tag{7}
$$
The mean is the Euler product and prime tail used in the earlier note. For the variance, Fourier-expand the survivor indicator on $\mathbb Z/\prod_{q'\le y}q'^{\,r}\mathbb Z$. A frequency with nonzero prime support $d$ (squarefree) is of the form $a/d^r\ne0\bmod1$, has coefficient of magnitude at most $d^{-r}$, and occurs once. For a modulus $Q=d^r$, discrete Parseval gives
$$
 \sum_{a\bmod Q,\ a\ne0}\left|\sum_{j\le H}e^{2\pi i aj/Q}\right|^2
   =Q(H\bmod Q)-(H\bmod Q)^2\le Q\min(H,Q).
$$
This follows by discarding the complete periods in the exponential sums at nonzero frequencies. Multiplying by $d^{-2r}$ and summing over all $d\ge2$ bounds the variance by $O_r(\sum_d\min(1,H/d^r))=O_r(H^{1/r})$. Thus the lower threshold in (6) already holds for a proportion $1-o(1)$ of phases of the sieve through $y$.

Fix any such phase. For each prime $p$ satisfying $y<p\le H^{1/r}$, let $k_p=\lceil H/p^r\rceil\le k$. Use the CRT covering construction for the indices $0,\ldots,k_p-1$, whose modulus $C_p$ satisfies
$$
 \log C_p\le(rq+o(1))k_p\log k_p,\qquad
 \log C_p\ll_r k_p\log(k_p+2).
$$
The first inequality is for large $k_p$, and a fixed choice covers each bounded $k_p$. It uses only primes $O_r(k_p\log(k_p+2))<y$. Because $\kappa<1/(rq)$, these choices have $C_p\le p^r$ uniformly for large $H$. If the small deleted classes are $a_{q'}$, impose $a+i_{q'}p^r\equiv a_{q'}\bmod q'^{\,r}$ over the covering primes and their covering indices $i_{q'}$. Every representative $1\le a\le p^r$ in the resulting class modulo $C_p$ yields a redundant deletion modulo $p^r$: all its possible window indices $0\le i<k_p$ were covered already. There are at least $\lfloor p^r/C_p\rfloor\ge p^r/(2C_p)$ such representatives, so the independent choice of the deleted class at $p$ is harmless with probability at least $1/(2C_p)$.

The total logarithmic cost of preserving the survivors at these primes is bounded by
$$
 \ll_r \sum_{y<p\le H^{1/r}} k_p\log(k_p+2)
 \ll_r H\log(k+2)\sum_{p>y}p^{-r}
 \ll_r b_{H,k}\log(k+2).
$$
For $p>H^{1/r}$ the probability of avoiding the eligible set is $1-M_y/p^r$ and the product costs only $O_r(H^{1/r}/\log H)$ in logarithmic size; use $M_y\le(1-2^{-r})H+O(1)$ from the prime 2. All choices of large-prime residues are independent conditional on the small phase. This proves (6) by averaging over the good small phases and transferring the product probability to natural density as above.


If $k\to\infty$ in the same range, the right-tail rate constant can also be bounded explicitly. For each fixed $0<\theta<rq/(r-1)$, write $\Pi(H,k,\theta)$ for the density of windows with at least $qH+\theta b_{H,k}$ survivors. Then
$$
 \liminf_{H\to\infty}\frac{\log\Pi(H,k,\theta)}{b_{H,k}\log k}
 \ \ge -(r-1)\theta .
\tag{8}
$$
Indeed, for a fixed $C>1$ force redundant classes only at primes $y<p\le Cy$. In the covering construction for $k_p$ offsets, first cover the zero classes for very small primes, leaving $m_p=(q+o(1))k_p$ offsets. Take a fixed list of $m_p$ fresh primes $q'$ with $q'^r>k_p$, each $O_r(k_p\log k_p)$. Every bijection of those primes with the $m_p$ offsets gives a *distinct* CRT class in the same covering modulus $C_p\le p^r$. Thus the probability of redundancy at $p$ is at least $m_p!/(2C_p)$, with negative logarithm at most $((r-1)q+o(1))k_p\log k_p$. For fixed $C$, the estimate is uniform since $\min_{y<p\le Cy}k_p\to\infty$.

By partial summation,
$$
 \sum_{y<p\le Cy} k_p\log k_p
 =\left(\frac{r}{r-1}(1-C^{1-r})+o(1)\right)b_{H,k}\log k.
$$
Leave all primes $p>Cy$ unrestricted. Conditional on the small-prime phase and the forced redundant deletions, the numbers of eligible slots hit by each remaining prime are independent, with means $M_y/p^r$ and each bounded by $\lceil H/p^r\rceil=O(k)$. Their sum, which overcounts the number of distinct slots removed, has mean at most $((rq/(r-1))C^{1-r}+o(1))b_{H,k}$ and variance $O_r(kb_{H,k})=o(b_{H,k}^2)$. For the mean, one may restrict the small phases to $M_y=qH+(\frac{rq}{r-1}+o(1))b_{H,k}$, by the two-sided Chebyshev estimate in (7). It follows that on a conditional proportion $1-o(1)$ the survivors have surplus at least
$$
 \left(\frac{rq}{r-1}(1-C^{1-r})-o(1)\right)b_{H,k}.
$$
Choose $C$ with $\frac{rq}{r-1}(1-C^{1-r})$ strictly above $\theta$, then let it decrease to the value giving $\theta$. The cost bound is $(r-1)$ times this surplus coefficient, giving (8).
