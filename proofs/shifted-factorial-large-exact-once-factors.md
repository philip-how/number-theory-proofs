# Large exact-once prime factors in shifted factorials

*AI-assisted proof note. Section 1 is unconditional. Section 2 uses the classical abc inequality as an explicit input. This is not a proof that any fixed translate takes infinitely many squarefree values.*

Write \(\theta(Y)=\sum_{p\le Y}\log p\), and let \(P_1(m)\) be the largest prime of valuation exactly one in \(m\), with value \(1\) when there is none.

## 1. Unconditional truncation estimate

Let \(X\ge3\), \(I\subseteq[X,2X]\) be an interval of length \(H\), and \(M\ge1\) with \(M<X!\) when \(X\) is an integer (equivalently one can assume \(M<\lfloor X\rfloor!\)). Let
\[
 W(n)=\max_{1\le |c|\le M}\sum_{\substack{p\le Y\\p\mid n!+c}}\log p .
\]
For any positive integer \(L\) with \(X^L>M\), any \(k\ge1\), and any set \(S\) of \(T\) indices in \(I\),
\[
 \sum_{n\in S} W(n)
 \le (T/k+2L)\theta(Y)
   +\frac{L H(k^2-1)}6\log(2X)
   +\frac{T(k-1)}2\log(2M).
 \tag{1}
\]
The same bound holds with one arbitrarily selected nonzero shift per row, \(|c_n|\le M\), and any subset of the prime factors up to \(Y\) on each row. If \(M\le X\), one may take \(L=1\), including \(M=X\): a product of factors from \(n+1\) through \(m>n\) then exceeds \(X\).

To prove (1), choose the maximizing shift at each index, and partition by residue class mod \(L\). Write \(F_n=n!+c_n\). In any one class, if \(n<m\) and \(A=m!/n!\), then \(A>M\) and
\[
 \gcd(F_n,F_m)\mid |A c_n-c_m|,\qquad
 \log\gcd(F_n,F_m)\le(m-n)\log(2X)+\log(2M).
\]
The difference is nonzero since \(|A c_n|\ge A>M\ge|c_m|\). Now group the ordered selected rows of the class into consecutive blocks of \(k\) rows, allowing partial first and last blocks. Within any block, the union of the selected primes has weight at most \(\theta(Y)\). A prime of multiplicity \(r\) in the block contributes at most \(\binom r2\log p\) beyond its single union contribution, so duplicate log weight is at most the sum of pairwise log gcds.

Choose the starting phase of the blocks uniformly among \(k\) phases. A gap between successive selected rows contributes its length to the sum of in-block pair distances once for each pair straddling it in the same block. If its position in a full block is \(j\), this weight is \(j(k-j)\); if the gap is a block boundary it is zero. Partial blocks can only decrease the weight. The mean coefficient is \((k^2-1)/6\). The sum of gap lengths in each class is at most \(H\). In any partition the number of blocks is at most \(T_{\rm class}/k+2\) and the total number of pairs is at most \(T_{\rm class}(k-1)/2\). Average the resulting inequality and sum over classes.

For fixed \(A_0\ge0\), \(M\le(2X)^{A_0}\), \(H=X\), and \(2\le Y\le X^{3/2}\log X\), choose fixed \(L>A_0\) and \(k\asymp1+(Y/\log X)^{1/3}\). This gives
\[
 \frac1X\sum_{X\le n\le2X}W(n)
 \ll_{A_0}Y^{2/3}(\log X)^{1/3}+\log X.
\]
Here the endpoint term \(Y/X\) is at most the first displayed term, and the last term in (1) is absorbed since \(\log(2M)=O_{A_0}(\log X)\). No squarefree or radical lower bound is used.

## 2. Consequences of the classical abc inequality

Suppose \(\log M=o(X\log X)\). Uniformly for \(n\in[X,2X]\) and \(1\le|c|\le M\),
\[
 R_1(n!+c):=\sum_{v_p(n!+c)=1}\log p\ge (1-o(1))n\log n.
 \tag{2}
\]
Indeed, apply the classical inequality to \(n!\), \(|c|\), and \(n!+c\), in their order as a positive sum identity after division by \(\gcd(n!,c)\). The log height is \(n\log n+o(X\log X)\), uniformly. The radical of the normalized triple is at most \(\operatorname{rad}(n!)\operatorname{rad}(|c|)\operatorname{rad}(n!+c)\); the first two terms cost \(O(X)+\log M=o(X\log X)\) in logarithms. Thus \(\log\operatorname{rad}(n!+c)\ge(1-o(1))n\log n\). For any \(m>1\),
\(R_1(m)\ge 2\log\operatorname{rad}(m)-\log m\), prime by prime, proving (2). For the input see [Sutherland's independent Lean checks, ClassicalABC](https://math.mit.edu/~drew/abc/) at source revision d8a83e95f278. The arguments here are not themselves formalized.

Let \(q=Y/(X\log X)\). A bad row has some allowed \(c\) with \(P_1(n!+c)\le Y\), so (2) supplies log mass at least \((1-o(1))X\log X\) on its primes at most \(Y\). Select one such \(c\) per bad row before applying (1). Choose \(k=\lceil 2(1+q)\rceil\). Whenever \((1+q)\log(2M)=o(X\log X)\), the bad count satisfies
\[
  T\ll L\left(1+q+(1+q)^2H/X\right).
  \tag{3}
\]
Indeed \(\theta(Y)\le(1+o(1))Y\) when \(Y\to\infty\), by the prime number theorem (bounded \(Y\) is harmless). The term \(T\theta(Y)/k\) costs at most \((1/2+o(1))T X\log X\). The additive shift term costs \(o(TX\log X)\) and is also absorbed.

For \(M\le X\), \(H=X\), \(q\to\infty\), and \(q=O(\sqrt X)\), there is a sharper bound \(T\le(9/8+o(1))q^2\). Use \(k=\lceil 3q/2\rceil\): after dividing by \(X\log X\), the term linear in \(T\) on the right has coefficient \(2/3+o(1)\); the quadratic term is \((3/8+o(1))q^2\); the block-rounding error is \(O(q)=o(q^2)\).

Two uniform consequences:

- For every fixed \(A_0\ge0\) and \(0<\varepsilon<1/2\), all but \(O_{A_0,\varepsilon}(X^{1-2\varepsilon}/(\log X)^2)\) integers \(n\in[X,2X]\) have \(P_1(n!+c)>n^{3/2-\varepsilon}\) **for every** \(1\le|c|\le n^{A_0}\). Take \(M=(2X)^{A_0}\), \(Y=(2X)^{3/2-\varepsilon}\), and a fixed \(L>A_0\) in (3).
- For fixed \(0<\delta<1\) and \(0<\varepsilon<(1-\delta)/2\), all but \(O_{\delta,\varepsilon}(X^{1-2\varepsilon}/(\log X)^2)\) integers \(n\in[X,2X]\) have \(P_1(n!+c)>n^{(3-\delta)/2-\varepsilon}\) for every \(1\le |c|\le n^{\,n^\delta}\). Take \(M=(2X)^{(2X)^\delta}\), \(L=\lceil \log M/\log X\rceil+1=O_\delta(X^\delta)\) and \(Y=(2X)^{(3-\delta)/2-\varepsilon}\). Then \(q\to\infty\), \((1+q)\log(2M)=o(X\log X)\), and \(Lq^2\ll X^{1-2\varepsilon}/(\log X)^2\).

### Local private prime factors

If \(M\) is bounded by a fixed power of \(X\) and no two chosen shifts in the interval satisfy \(c_m=(m!/n!)c_n\), the same pairwise inequality gives a pointwise local statement. For an interval of length \(H\), fix one row and discard each valuation-one prime that appears at another row. The discarded log mass is at most
\[
 \tfrac12 H(H+1)\log(2X)+O_{A_0}(H\log X).
\]
The bound on distances is largest at an endpoint of the interval. Thus for \(H=o(\sqrt X)\) every row retains at least \((1-o(1))n\log n\) of log mass in primes of valuation one that are absent from every other row of the interval. If \(H\le(1-\epsilon)\sqrt{2X}\) for fixed \(\epsilon>0\), each row still retains a positive proportion of \(X\log X\) privately. The noncoincidence condition holds automatically for a common nonzero shift, or for arbitrary selected shifts of magnitude at most \(X\).

For comparison, [Lai's account](https://www.cambridge.org/core/journals/bulletin-of-the-london-mathematical-society/article/on-the-largest-prime-divisor-of-n-1/2919EE40454E1FFF2D9C4C18CA028EA0) records Murty–Wong's abc pointwise \(n\log n\) bound for the largest prime factor of \(n!+1\). The results above concern valuation-one factors and density, not a pointwise power improvement. They are also distinct from [Convariance's ordinary-prime matching](https://hexagonmath.org/2612.01395v1). A large prime occurring exactly once does not rule out a different prime occurring twice.


## 3. Unconditional ordinary-prime matching for adaptive shifts

There is also an ordinary-prime result without abc, via a small variation on [Convariance's Taylor truncation and matching](https://hexagonmath.org/pdf/2612.01395v1), Lemmas 2.2, 3.1 and 4.1 and Proposition 3.2. Fix \(A_0\ge0\), and let \(\ell=\lfloor A_0\rfloor+1\). For \(0<a<1/\ell\), the indices \(n\) such that
\[
       P^+(n!+c)>a n\log n\quad\text{for every }1\le|c|\le n^{A_0}
\]
have lower natural density at least \(1-\ell a\). In particular the constant is \(1-a\) for every fixed sublinear power window.

To see uniformity in the shifts, select any nonzero \(c_n\), \(|c_n|\le n^{A_0}\), for each row through \(N\), omitting finitely many rows where necessary for positivity. Consider one residue class mod \(\ell\) at a time. In the cited argument write \(x_n=c_n/n!\) and \(R_n=1+x_n\). The phase/grid Lemma 2.2 depends only on the indices and the auxiliary choices, and the denominator and tail estimates in Lemma 3.1 require only integer numerators and \(\log|c_n|\le n\) on \([\epsilon N,N]\). On one residue class the ratios satisfy
\[
 \frac{|x_{n+\ell}|}{|x_n|}
       \le \frac{N^{A_0}}{(\epsilon N)^\ell}
       \le N^{-(\ell-A_0)/2}
\]
for all sufficiently large \(N\). Thus after isolating one Taylor order, the first nonzero summand dominates as in Proposition 3.2 if the fixed prime order \(q\) is chosen so that \(q(\ell-A_0)/2>K+2\), in addition to the cited lower bounds on \(q\). All subsequent valuation-vector bounds use only \(\log(n!+c_n)=O(N\log N)\), uniformly. The argument gives Hall deficiency \(o(N)\) on each residue class, uniformly in the adaptive shifts: hold \(\epsilon,K\) fixed, use the same deletions and valuation count, then send \(\epsilon\) to zero and \(K\) to infinity. The match uses distinct primes \(>N\) **within** each class, not necessarily across classes.

For every bad index now choose an offending \(c_n\). Its prime factors are at most \(aN\log N\). Each residue class therefore contains at most \(\pi(aN\log N)+o(N)\) bad rows, proving the density bound by the prime number theorem. This ordinary-prime argument counts full valuation vectors; it does not yield a matching of exact-once primes or of square witnesses, since parity alone does not distinguish the rational products.
