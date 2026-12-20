# A prime-support criterion for $r$-free shifted factorials

*Research note for [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

Fix an integer $r\ge2$ and a nonempty finite set $C$ of distinct nonzero $r$-free integers (so no prime $r$th power divides any $c\in C$). Define the counting function for the **union** of the prime supports:
$$
 B_{C,r}(x)=\#\{p\le x:\ p\text{ prime and }p^r\mid n!+c
       \text{ for some sufficiently large }n\text{ and some }c\in C\}.
$$
Here one may impose any fixed lower cutoff on $n$ so that every $n!+c$ is positive. Changing this cutoff changes the count by at most a fixed constant. Put
$$
 \beta_{C,r}=\limsup_{x\to\infty}
       B_{C,r}(x)\frac{(\log\log x)^2}{\log x}.
$$

The final section improves the first-order constant below from \(2/r\) to \((2-\log3)/r\), including in the weighted criterion.

**Theorem.** The number of pairs $(n,c)$ with $N\le n<2N$, $c\in C$ and $n!+c$ not $r$-free is at most
$$
 \left(\frac{2\beta_{C,r}}r+o(1)\right)N
$$
when $\beta_{C,r}<\infty$. The same upper bound on the normalized pair count holds for $1\le n\le N$, ignoring the finitely many nonpositive values as needed.

For a single shift and $r=2$, this proves that the lower density of squarefree rows is at least $1-\beta_{\{c\},2}$. In particular, $\beta_{\{c\},2}<1$ would prove infinitely many squarefree rows, **including control of exponentially large square witnesses**. More generally, if every shift in $C$ has only finitely many $r$-free rows, then the union support necessarily satisfies $\beta_{C,r}\ge r|C|/2$. This is a lower bound for the number of distinct primes in the union, not a claim that supports for different shifts are disjoint. Conversely, if $\beta_{C,r}<r|C|/2$, at least one fixed shift in $C$ has a set of $r$-free rows with positive upper density.

## Proof

Take $N$ sufficiently large in terms of $C,r$. Every witness $p^r\mid n!+c$ in the block has $p>n$. Indeed, if $p\le n$ then $p\mid c$; such primes belong to a fixed finite set. For large $n$ one has $v_p(n!)\ge r>v_p(c)$ for those primes, a contradiction. For fixed $n,p$ at most one $c\in C$ can occur, since otherwise $p^r$ divides a nonzero fixed difference $c-c'$.

For one prime $p$, sort the hit rows with their associated shifts. Two consecutive hits at $n$ and $n+h$ imply
$$
 p^r\mid c_1\prod_{j=1}^h(n+j)-c_2.
$$
The integer on the right is nonzero for large $N$ and has absolute value at most $2\max_{c\in C}|c|\,(2N)^h$. For a fixed $h$, and one ordered pair $(c_1,c_2)$, the congruence modulo $p$ is a nonzero polynomial of degree $h$ in $n$. It gives at most $h$ possible starts since all eligible starts satisfy $N\le n<p$. Hence gaps at most $H$ account for $O_C(H^2)$ pairs of consecutive hits, and longer gaps account for at most $N/H$. Taking $H=\lfloor N^{1/3}\rfloor$ bounds the total occupancy of one prime by $O_C(N^{2/3})$.

The size inequality also bounds occupancy by
$$
 1+\frac{N\log(2N)}{r\log p-O_C(1)}
$$
whenever the denominator is positive. Let $L_0=N^{1/3}\log N$ and $L_1=r^{-1}\log((2N)!+\max_{c\in C}|c|)$. Every possible witness has $\log p\le L_1$. Write $K(L)=B_{C,r}(e^L)$ and $\beta=\beta_{C,r}$. For any $\epsilon>0$, for sufficiently large $L$,
$$
 K(L)\le(\beta+\epsilon)\frac{L}{(\log L)^2}.
$$
The primes with $\log p\le L_0$ contribute at most $O_C(N^{2/3}K(L_0))=O_{C,r,\beta,\epsilon}(N/\log N)$ pairs. Above $L_0$, the sum of the constant terms in the second occupancy bound is at most $K(L_1)=O_{C,r,\beta,\epsilon}(N/\log N)$. Partial summation gives
$$
 \sum_{L_0<\log p\le L_1,\ p\text{ in the support}}\frac1{\log p}
 \le\frac{K(L_1)}{L_1}+\int_{L_0}^{L_1}\frac{K(L)}{L^2}\,dL
 \le(\beta+\epsilon)\frac{2+o(1)}{\log N}.
$$
Here the integral of $1/(L(\log L)^2)$ is $1/\log L_0-1/\log L_1$, and $\log L_0\sim(\log N)/3$, $\log L_1\sim\log N$. The remaining factor in the occupancy bound is $(1+o(1))N\log(2N)/r$ uniformly in this range. Summing over primes can overcount pairs but is a valid upper bound. Taking the limsup and then $\epsilon\downarrow0$ proves the block assertion. Summing geometric blocks gives the initial-interval assertion, since all sufficiently large blocks have the same upper bound per row. The finite-set conclusion follows by summing the individual good-row counts.

## Relation to the composite-divisor problem

If $A(x)$ counts composite divisors of at least one $n!+1$ as in [Erdős #1073](https://www.erdosproblems.com/1073), then $B_{\{1\},2}(x)\le A(x^2)$. A subpolynomial bound on $A$ would be enough for the same gap argument to exclude square witnesses $p\le N^a$ on a density-one set for each fixed $a$, but would not by itself reach the exponential range. The theorem instead isolates the square-prime support at a logarithmic threshold. See [Bhav Jain's preprint](https://aixiv.online/abs/2612.04324) for finite data and a model of the broader composite-divisor count. Neither those data nor that model establishes the needed bound for $B_{\{1\},2}$. In particular, this note does not settle the factorial cases of Erdős #1102.

## Exact example: the support for $n!+1$ through one million

An independent [exhaustive scan](../code/prime-square-support.cpp) of the 78,498 primes $p\le10^6$ checks the factorial recurrence modulo $p^2$ for every $1\le n<p$. For this shift no $n\ge p$ can be a hit, since $n!+1\equiv1\pmod p$. The 37,550,323,525 updates give exactly seven pairs $(p,n)$:
$$
 (5,4),\ (11,5),\ (13,12),\ (47,23),\ (71,7),\ (563,562),\ (613,229).
$$
This agrees with the prime squares extracted from [Jain's finite composite-divisor data through $10^{12}$](https://github.com/BhavJain07/open-problems-results/blob/main/results/erdos-1073/data/a256519_upto_1e12.txt). In the scan, $m=p^2$ and the product to be reduced is $x<m p\le10^{18}<2^{64}$. Using $q=\lfloor x\lfloor 2^{64}/m\rfloor/2^{64}\rfloor$ underestimates $\lfloor x/m\rfloor$ by at most one, so one subtraction after forming $x-qm$ gives the exact remainder.

```sh
g++ -O3 -std=c++17 -fopenmp code/prime-square-support.cpp -o /tmp/prime-square-support
OMP_NUM_THREADS=4 /tmp/prime-square-support 1000000
```

Seven supported primes in this finite interval do not establish an asymptotic support bound.

## The critical constant, to second order

There is a refinement when the first-order threshold is attained. Put \(\beta_0=r|C|/2\). Suppose that, for some fixed \(A<2\), the actual prime-support count eventually satisfies
\[
 B_{C,r}(t)\le
 \beta_0\frac{\log t}{(\log\log t)^2}
 \left(1+A\frac{\log\log\log t}{\log\log t}\right).
\]
Then every sufficiently large block \(N\le n<2N\) contains at least
\[
 (4-2A+o(1))\,|C|\,N\frac{\log\log N}{\log N}
\]
good pairs \((n,c)\), meaning \(n!+c\) is \(r\)-free. Thus at least one fixed member of the menu has infinitely many good rows. This is still conditional on a bound for the **actual** prime support.

For the proof use the same two occupancy estimates. Put \(X=\log N,\ \lambda=\log X,\ L_0=N^{1/3}X\), and \(L_1=r^{-1}\log((2N)!+\max|c|)\). The low-prime term \(O_C(N^{2/3}B_{C,r}(e^{L_0}))\) and the high-prime constant terms \(O_C(B_{C,r}(e^{L_1}))\) are both \(O_{C,r,A}(N/X)\). After partial summation, the high-prime sum of reciprocals of \(\log p\) is bounded by \(O_{C,r,A}(X^{-2})\) from the boundary, plus
\[
 \beta_0\int_{L_0}^{L_1}
 \left(1+A\frac{\log\log L}{\log L}\right)\frac{dL}{L(\log L)^2}.
\]
The comparison is with the full positive envelope for the support count, so it also applies for negative \(A\). With \(u=\log L\) the endpoints are \(u_0=X/3+\lambda\) and \(u_1=X+\lambda+O_r(1)\). Hence
\[
 \frac1{u_0}-\frac1{u_1}
  =\frac2X-\frac{8\lambda}{X^2}+O_r(X^{-2}),
 \qquad
 \int_{u_0}^{u_1}\frac{\log u}{u^3}\,du
   =(4+o(1))\frac{\lambda}{X^2}.
\]
Multiplying the reciprocal sum by \(N\log(2N)/r\) and using \(\beta_0=r|C|/2\) gives the claimed bound after subtraction from \(|C|N\). The \(O_C(1)\) correction to \(r\log p\) in the occupancy denominator is negligible uniformly for \(\log p\ge L_0\).

If one deletes some witnesses from the support, the deleted families must cost \(o(N\log\log N/\log N)\) rows per block for this refinement. Exact affine graphs at the Wilson endpoints and midpoints cost \(O(N/\log N)\) and are harmless. The [marker bounds for strips](factorial-square-hits-small-shifts.md) also suffice if their widths are \(o(\sqrt{N\log\log N/\log N})\). The wider \(o(\sqrt N)\) strips in that note were only asserted for the first-order threshold.


## A weighted criterion with only a subsequence bound

There is another condition that does not require an eventual pointwise envelope for \(B_{C,r}\). Denote its actual union of prime witnesses by \(\mathcal B\). If every fixed \(c\in C\) has only finitely many \(r\)-free terms, then necessarily
\[
 \liminf_{X\to\infty}
 \frac{\displaystyle\sum_{\substack{p\le X\\p\in\mathcal B\\p>e}}
                    \frac{\log\log p}{\log p}}
      {\log\log\log X}
 \ \ge\ \frac{r|C|}{2}.
\]
In particular a finite sum of these weights suffices for infinitely many \(r\)-free values for each fixed shift in a finite menu. Under summability the pairs that are not \(r\)-free have finite total \(1/(n\log n)\) weight.

For the proof write \(L=\log p\) and \(x_n=\log(n!)\). For \(p\) large all possible hits have \(n<p\), and at most one menu entry can hit at a given \(n\). The first hit has \(x_n\ge rL-O_C(1)\). The comparison of two hits from the first proof gives \(x_{n+h}-x_n\ge rL-O_C(1)\), since the integer \(c_1\prod_{j=1}^h(n+j)-c_2\) has absolute size at most \(2\max|c|\exp(x_{n+h}-x_n)\) and is nonzero. These estimates hold once the finitely many initial rows and their prime factors are omitted.

For \(n\le L^3\), the last such \(x_n\) is at most \(3L^3\log L\). If \(n_j\) is the \(j\)-th hit, we have \(x_{n_j}\ge j(rL-O_C(1))\) and \(1/(n_j\log n_j)\le1/x_{n_j}\). The sum for this part of the prime's hits is therefore bounded by
\[
 \frac{2\log L+\log\log L+O_{C,r}(1)}{rL-O_C(1)}.
\]
For \(n>L^3\) use the previous \(O_C(T^{2/3})\) bound on the number of hits in each block \([T,2T]\), which still holds when the block is cut off at \(p\). The sum of the weights in all such blocks is \(O_C(1/(L\log L))\), by a geometric sum. Thus the total weight the prime can supply is at most
\[
 \left(\frac2r+o(1)\right)\frac{\log\log p}{\log p}.
\]

If every member of the menu has only finitely many \(r\)-free rows, the bad pairs among \(n\le N\) have weight \((|C|+o(1))\log\log N\). For arbitrary large \(X\), choose the largest \(N\) such that \(N!+\max_{c\in C}|c|\le X^r\). Every witness for those rows is at most \(X\), and \(\log\log N=(1+o(1))\log\log\log X\). Comparing the bad weight to the sum of the individual prime capacities gives the asserted liminf. The same per-prime bound shows directly that summable support weights give finite total bad weight, without any regularity assumption on the support count.

## Power moments and preassigned sparse prime families

Let \(2/3<\sigma<1\). For any prime \(p\), the actual hits \(n<p\) from the fixed menu satisfy
\[
 \sum_{\substack{n<p,\ c\in C\\ p^r\mid n!+c}} n^{-\sigma}
 \ll_{C,r,\sigma}
 \left(\frac{\log\log p}{\log p}\right)^{3\sigma-2},
\]
omitting the finitely many initial rows as before. This strengthens the weighted criterion in a different direction when the prime-support series on the right is summable. It also applies to an arbitrary preassigned subfamily \(\mathcal P\) of primes, regardless of what the other prime witnesses do.

To see the bound, put \(A_p=\log p/\log\log p\). The size of \(n!+c\) forces \(n\gg_{C,r} A_p\). For a dyadic block \([L,2L]\) below \(A_p^3\), transfer between two hits forces a gap \(\gg_{C,r}A_p\), since the transfer polynomial's value has logarithm at most \(h\log(2L)+O_C(1)\). There are \(O(1+L/A_p)\) hits, costing \(O(L^{-\sigma}+L^{1-\sigma}/A_p)\). Summing geometrically up to \(A_p^3\) gives \(O(A_p^{2-3\sigma})\). Above that scale use the earlier unconditional \(O_C(L^{2/3})\) per-prime occupancy, including in blocks cut off at \(p\); its weighted sum is again \(O(A_p^{2-3\sigma})\).

Thus if
\[
 \sum_{p\in\mathcal P}
  \left(\frac{\log\log p}{\log p}\right)^{3\sigma-2}<\infty,
\]
the pairs with any \(r\)th-power witness from \(\mathcal P\) have finite total \(n^{-\sigma}\) weight, so there are \(o(N^\sigma)\) of them up to \(N\). For example any fixed family with counting function \(O((\log X)^\beta)\), \(0\le\beta<1\), has this unconditional conclusion for every \(\sigma>(\beta+2)/3\) with \(\sigma<1\), by dyadic summation in \(\log p\). On the other hand, if every menu row is eventually bad and \(\mathcal P\) denotes the actual full support, then its truncated weighted prime sum through \(X\) is \(\gg_{C,r,\sigma}(\log X/\log\log X)^{1-\sigma}\): count pairs up to a suitably small constant times \(\log X/\log\log X\), so all their witnesses are at most \(X\). No such upper bound or summability is asserted for the full support. The gain is control of an explicit restricted family of genuine isolated witnesses, not proof of squarefree infinitude.



## At the critical second coefficient using the checked effective abc bound

Let \(\beta_0=r|C|/2\). The effective-abc witness cutoff permits the second coefficient \(A=2\), and some further slack. Suppose that for a fixed \(B<1/4\) the **actual union support** eventually satisfies
\[
 B_{C,r}(t)\le \beta_0\frac{\log t}{(\log\log t)^2}
 \left(1+2\frac{\log u}{u}+B\frac{\log\log\log u}{u}\right),
 \qquad u=\log\log t .
\]
Then every sufficiently large block \([N,2N)\) has at least
\[
 \left(\frac{|C|}{2}(1-4B)+o(1)\right)\frac{N\log_4N}{\log N}
\]
good pairs. Here \(\log_4\) is the fourth iterated natural logarithm. In particular \(B=0\) handles the exact second coefficient \(A=2\). The support assumption is not proved.

Indeed, the [checked effective-abc argument](effective-abc-high-square-witnesses.md) gives \(\log p\ll_{C,r}N\log N/\log_3 N\) for every actual witness in the block, since \(p^r\mid n!+c\) implies \(p^2\mid n!+c\). Let \(X=\log N\), \(\lambda=\log X\), \(\mu=\log_4 N\). Repeat the two occupancy estimates and the partial summation above. The low reciprocal endpoint remains \(u_0=X/3+\lambda\), and the high endpoint can be taken as \(u_1=X+\lambda-\mu+O(1)\). The low-occupancy and high constant terms are still \(O_{C,r,B}(N/X)\), as is the reciprocal boundary after scaling. The three integrals in the envelope respectively contribute
\[
 \begin{aligned}
 \frac1{u_0}-\frac1{u_1}&=\frac2X-\frac{8\lambda+\mu}{X^2}+O(X^{-2}),\\
 \int_{u_0}^{u_1}\frac{2\log u}{u^3}\,du&=\frac{8\lambda}{X^2}+O(X^{-2}),\\
 \int_{u_0}^{u_1}\frac{B\log\log\log u}{u^3}\,du&=\frac{4B\mu}{X^2}+O(X^{-2}).
 \end{aligned}
\]
Use \(u/X\) bounded away from zero and infinity for the last two expansions; their endpoint shifts \(O(\lambda)\) cost \(O(X^{-2})\). Multiplying by \(\beta_0 N\log(2N)/r\) gives the stated saving, which dominates \(O(N/X)\) since \(\mu\to\infty\). This change uses the smaller height cap, not an improved frequency estimate for isolated factorial square hits.

## Sharper first-order thresholds from spacing several prime contacts

The first-order coefficient \(2/r\) above can be replaced by \((2-\log3)/r\), using the [sorted-gap argument for distinct valuation-one primes](factorial-exact-once-matchings-e2.md). In particular the support-envelope condition improves to
\[
 \beta_{C,r}<\frac{r|C|}{2-\log3}.
\]
It still requires an unproved bound on the actual union support. The improvement is first-order only: the earlier second-order estimates were made at the earlier threshold.

### Variable-height capacity

Put \(x_n=\log(n!)\), \(L=\log p\), and work on \(N\le n<2N\). In a fixed compact subinterval of \(0<\alpha<1\), consider primes with \(L=N^\alpha\). Order the rows hit by \(p^r\), retaining the labels \(c\). The crude transfer argument above gives every log-factorial gap \(G_i\ge rL-O_C(1)\). For an arbitrarily small fixed \(\eta>0\), choose a sufficiently large fixed \(K\). Then every group of \(K\) chronological gaps has total log-factorial span at least
\[
 \frac{K r L}{1-\alpha+\eta}.
 \tag{*}
\]
Indeed, if a group already has this span there is nothing to check. Otherwise its physical span is \(O_{K,C,r}(L/\log N)\). Each constituent gap length \(h_i\) is \(\gg_{C,r} L/\log N\), and has a product \(P_i\) with a prime greater than the entire physical span. For this last fact, use \(\log\binom{n+h_i}{h_i}\ge h_i\log(n/h_i)\), while primes bounded by a fixed multiple of \(h_i\) could contribute only \(O(h_i)\) to this log, since each prime contributes at most \(\log(2N)\) by Legendre's formula and \(\log h_i\gg\log N\). The binomial coefficient divides \(P_i\). This prime is absent from every other gap product in that group.

Write the endpoint shifts of gap \(i\) as \(a_i,b_i\), so \(a_iP_i\equiv b_i\bmod p^r\). For two different gaps the nonzero integer \(a_i b_jP_i-a_j b_iP_j\) is divisible by \(p^r\min(h_i,h_j)!\). It is nonzero by the private prime just found, and the two divisors are coprime because \(p>n\) on all hit rows. Taking logs of its magnitude and sorting \(g_i=G_i/(rL)\) into \(g_{(1)}\le\dots\le g_{(K)}\) gives
\[
 g_{(1)}\ge1-o(1),\qquad
 g_{(i+1)}\ge 1+(\alpha-o(1))g_{(i)}-o(1).
\]
Here \(\log(h_i!)/G_i\ge\alpha-o(1)\) uniformly on the compact range. For large fixed \(K\) the mean of the lower bounds tends uniformly to \(1/(1-\alpha)\), which proves (*). In particular the number of hits is at most
\[
 (1-\alpha+\eta)\frac{N\log(2N)}{rL}+O(K).
\]
The same estimate on a compact range can use its lower endpoint as \(\alpha\). Splitting the ordered hits into \(K\) classes also makes (*) an individual spacing bound within each class.

### Applying the capacity to the support

Assume \(\beta=\beta_{C,r}<\infty\). Primes with \(\log p\le N^{1/3}\log N\) give \(o(N)\) hits, by the old \(O_C(N^{2/3})\) occupancy bound and the counting envelope. Above this height, sum the new capacity using a fixed finite partition in \(\alpha=\log L/\log N\) up to \(1-\delta\). In each bin, partial summation with \(B_{C,r}(e^L)\le(\beta+\varepsilon)L/(\log L)^2\) bounds its contribution by the corresponding integral against \(dL/(L(\log L)^2)\) times \(N\log(2N)(\beta+\varepsilon)/r\) and the bin's factor \(1-\alpha_{\rm lower}+\eta\). Boundary errors are \(O(N/\log N)\) per bin. The occupancy endpoint \(O(K)\) costs \(o(N)\) in total, since size alone bounds \(L=O_r(N\log N)\) and the total number of those primes is \(O_{C,r}(N/\log N)\). On the top bin \(1-\delta\le\alpha\le1+O_r(\log\log N/\log N)\), use the crude factor \(1\); its contribution after division by \(N\) is \(O_{C,r}(\delta)\). Refining the fixed partition and then sending \(\eta,\varepsilon,\delta\) to zero gives
\[
 \#\{(n,c):N\le n<2N,\ n!+c\text{ not }r\text{-free}\}
 \le \left(\frac{\beta}{r}\int_{1/3}^1\frac{1-\alpha}{\alpha^2}\,d\alpha+o(1)\right)N
 =\left(\frac{(2-\log3)\beta}{r}+o(1)\right)N.
\]
Dyadic summation gives the same normalized upper bound up to \(N\). For a single shift and \(r=2\), the lower density of squarefree rows is at least \(1-(2-\log3)\beta/2\).

### The weighted criterion without a counting envelope

For a fixed supported prime put \(L=\log p\). For rows up to \(L^{1+\delta}\), the crude separation in \(x_n\), and \(x_n\ge rL-O_C(1)\) at the first hit, give harmonic hit weight at most \((\delta+o(1))\log L/(rL)\), using \(1/(n\log n)\le1/x_n\). The old \(O_C(Y^{2/3})\) occupancy in each dyad \(Y\le n<2Y\) gives \(O_C(1/(L\log L))\) when summed over \(Y\ge L^3\).

In the middle range put \(t=\log Y/\log L\in[1+\delta,3]\), so \(\alpha=1/t\). Within each of the \(K\) residue classes of the ordered hits, integrate \(1/x\) over disjoint intervals ending at the hit coordinates \(x_n\) and having width \(KrL/(1-1/t+\eta)\). This width is \(o(Y\log Y)\) uniformly, and the integral bounds the harmonic hit weight in that dyad by
\[
 \frac{(1-1/t+\eta+o(1))\log2}{rL}.
\]
Summing over dyads integrates \(1-1/t\) in \(t\); the increment in \(t\) is \(\log2/\log L\). Sending \(\eta,\delta\) to zero gives total per-prime capacity
\[
 \sum_{\substack{(n,c)\\p^r\mid n!+c}}\frac1{n\log n}
 \le \left(\frac{2-\log3}{r}+o(1)\right)\frac{\log\log p}{\log p}.
\]
As throughout, omit the finitely many initial rows. Applying the same truncation \(n!+\max|c|\le X^r\) as in the earlier weighted criterion therefore replaces its necessary threshold \(r|C|/2\) by \(r|C|/(2-\log3)\), with no support-envelope hypothesis.
