# A derivative tail for uniform power-free tuples at larger translated heights

**Status.** Unconditional. This refines the large-divisor step of [the uniform tuple sieve](squarefree-tuple-uniform-asymptotics.md) using classical exponential-sum estimates instead of only inverting the divisor equation. It does not establish squarefree infinitude for any fixed translate of factorials or powers.

## 1. Statement

Fix an integer $r\ge2$ and fixed reals $A>0$, $0<\theta\le1$. Put $A_0=\max(1,A)$, and suppose $A_0<(r+2)\theta$. Let $I=(x,x+H]\subset[X,2X]$, $H\ge X^\theta$. For a finite set $B\subset[1,X^A]\cap\mathbb Z$, set $K=|B|$, $\nu_p=|B\bmod p^r|$, and
$$D_r(B)=\prod_p(1-\nu_p/p^r).$$
Assume admissibility ($\nu_p<p^r$ for every prime $p$) and $K=o((\log X)^r)$. Then uniformly in such intervals and menus,
$$
\#\{t\in I\cap\mathbb Z:p^r\nmid t+b\ \text{for every prime }p\text{ and }b\in B\}
=(1+o(1))H D_r(B).
$$
At full interval length this allows $A<r+2$, rather than the $A<r+1$ furnished by the elementary inversion tail. For squarefree tuples the translated heights may extend to $X^{4-\epsilon}$.

## 2. Uniform large-divisor estimate

Choose fixed $0<\beta<\theta$ sufficiently close to $\theta$ that
$$(r+2)\beta>A_0,\qquad \frac{A_0-(r-1)\beta}{3}<\theta.$$
Choose fixed $0<\delta<\theta$ small enough that
$$\frac{A_0}{r}-\frac{(r+2)(\theta-\delta)}{2r}<\theta.$$
This is possible since $A_0<(r+2)\theta\le(3r+2)\theta/2$. Write $Z=X^\beta$.

For one shift $b$, put $T=x+b$. Thus $X\le T\ll X^{A_0}$, $H\le X\le T$. We bound all pairs of positive integers $(t,p)$ with $t\in I$, $p>Z$, and $p^r\mid t+b$; counting composite $p$ as well only enlarges the bound.

For $Z<p\le H^{1/r}$, summing the per-divisor count $H/p^r+1$ gives
$$O_r(H/Z^{r-1}+H^{1/r}).$$

Define $P_0=(T/X^{\theta-\delta})^{1/r}$ and $Z_0=\max(Z,P_0)$. For $p\ge Z_0$, write $t+b=kp^r$. Necessarily $k\ll T/Z_0^r$; for given $k$, the possible integers $p$ lie in an interval of length
$$\ll_r H k^{-1/r}T^{1/r-1}.$$
Summing length plus one over $k$ gives
$$O_r(H/Z_0^{r-1}+T/Z_0^r)=O_r(H/Z^{r-1}+X^{\theta-\delta}).$$
If $Z_0>(T+H)^{1/r}$, the count is simply zero.

The remaining middle range is covered by $O(\log X)$ dyadic bands $(P,2P]$, starting at $\max(Z,H^{1/r})$ and with $P\le P_0$; an incomplete final band can be extended to the full band. In this range $p^r>H$, so there is at most one possible $t$ and a necessary condition is
$$\{T/p^r\}\in[1-H/P^r,1).$$
The fractional part zero cannot produce a multiple strictly greater than $T$ within distance $H<p^r$.

Use the classical van der Corput second-derivative bound on $f(u)=hT/u^r$, whose second derivative is comparable, with constants depending only on $r$, to $hT/P^{r+2}$ on this band. With $e(z)=\exp(2\pi i z)$, this gives
$$\left|\sum_{P<p\le2P}e(hT/p^r)\right|\ll_r \sqrt{hT}P^{-r/2}+P^{(r+2)/2}/\sqrt{hT}.$$
The sum is over integers. The Erdős–Turán discrepancy inequality with cutoff $L\asymp P^{(r+2)/3}T^{-1/3}$ (rounded to an integer) consequently bounds the middle-band count by
$$
\begin{aligned}
&\ll_r H/P^{r-1}+P/L+\sqrt T P^{-r/2}\sqrt L+P^{(r+2)/2}T^{-1/2}\\
&\ll_r H/P^{r-1}+T^{1/3}P^{-(r-1)/3}+P^{(r+2)/2}T^{-1/2}.
\end{aligned}
$$
Indeed $L$ tends to infinity by a fixed power of $X$ because $(r+2)\beta>A_0$. The second and third terms in the last expression are respectively at most constant multiples of
$$
X^{(A_0-(r-1)\beta)/3},\qquad
T^{1/r}X^{-(r+2)(\theta-\delta)/(2r)}
\ll X^{A_0/r-(r+2)(\theta-\delta)/(2r)}.
$$
Both are at most $X^{\theta-\sigma_0}$ for some fixed $\sigma_0>0$. Combining the three ranges, absorbing logarithmic factors and using $H\ge X^\theta$, proves
$$\#\{(t,p):t\in I\cap\mathbb Z,\ p>Z,\ p^r\mid t+b\}\ll_{r,A,\theta} H X^{-\sigma}$$
for some fixed $\sigma>0$, uniformly over every $b\in B$.

The analytic inputs are the usual van der Corput second-derivative test $N\lambda^{1/2}+\lambda^{-1/2}$ for $|f''|\asymp\lambda$, and the Erdős–Turán inequality with weights $1/h$. No estimates specific to primes are needed for this tail.

## 3. Completion of the sieve

For completeness, here are the uniform error margins for the small and medium primes. We may assume $K\ge1$. Set
$$y=(K^{1/r}\log X)^{1/2},\qquad V=(\log X)^{r+1}.$$
Then $y=o(\log X)$, $K/y^r=o(1)$, and $\log y\gg\log\log X$. The small-prime modulus $M=\prod_{p\le y}p^r=X^{o(1)}$ has exactly $MD_y$ surviving classes, where $D_y=\prod_{p\le y}(1-\nu_p/p^r)\ge1/M$.

For $y<p\le V$, write $\alpha_p=\nu_p/p^r$ and $\mu=\sum\alpha_p$. The Chebyshev prime bound and partial summation give
$$\mu\ll_r K/(y^{r-1}\log y),\qquad \mu\log\log X=o(\log X).$$
The product $D_{\rm med}=\prod_{y<p\le V}(1-\alpha_p)$ is at least $\exp(-(1+o(1))\mu)=X^{-o(1)}$.

Use Bonferroni upper and lower truncations at an even integer $R\ge4\mu+20\log\log X$ and at $R-1$, choosing the least such even integer. Their main-term difference is at most
$$\mu^R/R!\le(e/4)^R=o(D_{\rm med}),$$
since $4\log(4/e)>1$. The CRT counting error for either truncation, summing over all selected residue classes, is bounded by $M(1+KV)^{R+1}=X^{o(1)}$. Hence retaining all primes through $V$ leaves $(1+o(1))H D_yD_{\rm med}$ integers.

For each prime $V<q\le Z$, apply the same upper truncation with the additional forbidden residue condition at $q$. CRT independence gives an upper bound $(1+o(1))H D_yD_{\rm med}\alpha_q+O(KX^{o(1)})$. Summing these bounds, the main-term loss is $o(H D_yD_{\rm med})$, since $K\sum_{p>V}p^{-r}=o(1)$. The summed counting errors are $X^{\beta+o(1)}=o(H D_yD_{\rm med})$. All remaining primes exceed $Z$; the estimate in Section 2 loses at most $O(KH X^{-\sigma})=o(H D_yD_{\rm med})$.

Finally $D_r(B)=(1+o(1))D_yD_{\rm med}$, again by the convergent tail $K\sum_{p>V}p^{-r}=o(1)$. This proves the assertion.

## 4. Growing dyadic prefixes

For a single positive-power family $B=\{2^j:0\le j,\ 2^j\le X^A\}$, admissibility follows by taking $t=0\pmod p$ for odd $p$, and at $p=2$ choosing $t\equiv 1\pmod 4$ (the powers $2^0=1$, $2^1=2$, and $2^j\equiv0\pmod4$ for $j\ge2$ produce values $2,3,1\pmod4$, respectively). This choice avoids divisibility by $2^r$ for all $r\ge2$. Also $K=O(\log X)=o((\log X)^r)$. Thus for each fixed $0<\epsilon<r+2$, at full interval length there are unbounded positive integers $t$ such that every $t+2^j$ with $2^j\le t^{r+2-\epsilon}$ is $r$-free: apply the theorem with $A=r+2-\epsilon/2$ and $t\in[X,2X]$, then take $X$ large.

The conclusion is about moving translations. It is neither a fixed-shift theorem nor a result on pooled positive and negative power families; admissibility must always be checked for the particular menu.
