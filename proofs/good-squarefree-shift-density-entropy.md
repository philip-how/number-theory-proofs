# How many shifts must meet a dense set in $r$-free values?

*AI-assisted proof note, December 2026. This is an extremal positive-density result related to property $P$ in Erdős #1102. It does not apply to the density-zero powers or factorial examples.*

Fix an integer $r\ge2$ and put $q=1/\zeta(r)$. For $A\subseteq\mathbb N$, call a positive integer $j$ good if
$$
 \overline d\{a\in A:a+j\text{ is }r\text{-free}\}>0.
$$
For $0<\alpha<1$, define
$$
 T_r(\alpha)=\inf_{\overline d(A)\ge\alpha}\ 
              \underline d\{j\ge1:j\text{ is good for }A\}.
$$
As $\alpha\downarrow0$, writing $Z=\log(1/\alpha)/r$, one has
$$
 T_r(\alpha)=q+\left(\frac{q}{r-1}+o(1)\right)
                     \frac{Z^{1-r}}{\log Z}.
\tag{1}
$$
In particular, for squarefree values the surplus over $6/\pi^2$ is asymptotic to
$$
 \frac{12/\pi^2}{\log(1/\alpha)\,\log\log(1/\alpha)}.
$$
The lower bound holds for arbitrary upper-density $A$, without a natural density assumption. A single residue class modulo the product of the first sufficiently many $p^r$ attains the upper bound to the stated precision. This gives a quantitative strengthening of the positive-density obstruction behind [van Doorn and Tao's property $P$ result](https://arxiv.org/abs/2512.01087).

## 1. From an integer set to a compact-group correlation

Use $G=\prod_p\mathbb Z/p^r\mathbb Z$, with product Haar measure $\mu$, and let $g$ be the indicator of $\{x:x_p\ne0\text{ for every }p\}$. The empirical measures of all natural numbers converge weakly to $\mu$, by CRT on finite quotients. For a given $A$, choose a prefix subsequence along which its proportion tends to $\alpha'=\overline d(A)\ge\alpha$, then a weakly converging subsequence of the counting measures divided by the prefix length. Their limit has density $0\le f\le1$ with respect to $\mu$ and mass $\int f=\alpha'$, because the original measures were dominated by the corresponding empirical measures of all natural numbers.

Define $F(j)=\int f(x)g(x+j)\,d\mu(x)$ for $j\in G$. Replacing $g$ by the screen through primes $p\le P$ gives continuous cylinder correlations converging uniformly to $F$, since the uniform error is at most $\sum_{p>P}p^{-r}$. For fixed integer $j$, along the chosen prefix subsequence the actual $r$-free intersection density tends to $F(j)$: first use the finite CRT screen, and bound the ambient upper density removed beyond it by $\sum_{p>P}p^{-r}$. For the latter claim, at prefix length $N$ a large square-power divisor has $p\le(N+j)^{1/r}$, so the interval endpoint errors divided by $N$ tend to zero. Thus every positive integer with $F(j)>0$ is good. The positivity set is open, so equidistribution on finite quotients, applied to increasing finite unions of cylinders in it, gives lower density of good shifts at least $\mu(F>0)$.

Let $\nu$ be the probability measure of density $f/\alpha'$, with marginal $\nu_p$ on the $p$-coordinate. For independent $x,y\sim\nu$, write
$$
 b_p=\Pr(x_p=y_p)=\sum_{u\bmod p^r}\nu_p(u)^2.
$$
We have $\int F=q\alpha'$. Also, by integrating first over $j$ in the second moment,
$$
 \int F^2=q(\alpha')^2\,\mathbb E_{x,y}
             \prod_{p:x_p\ne y_p}\left(1-\frac{1}{p^r-1}\right).
\tag{2}
$$
At a coordinate where $x_p=y_p$, there is only one excluded value of $j_p$; otherwise there are two. This gives the factor in (2). By Cauchy–Schwarz,
$$
 \mu(F>0)\ \ge\frac{(q\alpha')^2}{\int F^2}.
\tag{3}
$$

## 2. How much collision mass can a dense set buy?

The relative entropy of $\nu$ against $\mu$ is at most $L=\log(1/\alpha)$, since its density is at most $1/\alpha'$. Write $D_p$ for the relative entropy of $\nu_p$ against the uniform distribution on $p^r$ classes. For each finite collection of primes, the sum of marginal deficits is bounded by the joint deficit by entropy subadditivity, and the latter is bounded by the full relative entropy by Jensen. Thus $\sum_p D_p\le L$.

If $u_p$ is the largest atom of $\nu_p$, then $b_p\le u_p$. Its entropy is bounded above by $\log2+(1-u_p)\log(p^r)$, by separating out the largest atom and then maximizing the entropy of the remainder. Consequently
$$
 b_p\le y_p+\frac{\log2}{r\log p},\qquad
 y_p=\min\left(1,\frac{D_p}{r\log p}\right),\qquad
 \sum_p (r\log p)y_p\le L .
\tag{4}
$$

Fix $0<\epsilon<1/4$, and only use primes $p\ge\epsilon Z$ in (2), with $Z=L/r$. Their total weight $\sum_{p\ge\epsilon Z}(p^r-1)^{-1}$ tends to zero. Uniformly for all $x,y$, the product over those primes is at most
$$
 1-(1-o(1))\sum_{\substack{p\ge\epsilon Z\\x_p\ne y_p}}\frac{1}{p^r-1},
$$
using $\prod(1-u)\le e^{-\sum u}$ and the uniform small total. Thus we need a lower bound for $\sum_{p\ge\epsilon Z}(1-b_p)p^{-r}$. The additive entropy error from (4) costs at most
$$
 O_r\!\left(\sum_{p\ge\epsilon Z}p^{-r}/\log p\right)
 =o_{\epsilon,r}\bigl(Z^{1-r}/\log Z\bigr).
$$

The budget in (4) can save the most $p^{-r}$ weight by using the smallest primes first: the ratio of weight to cost, $p^{-r}/(r\log p)$, decreases with $p$. In fact for $T=(1+2\epsilon)Z$, the total cost of primes $\epsilon Z\le p\le T$ exceeds $L$ for large $Z$, by the prime number theorem. Any weight saved for $p>T$ can therefore be charged against unused cost at primes in $[\epsilon Z,T]$ at no better weight per cost. This proves
$$
 \sum_{p\ge\epsilon Z}(1-y_p)p^{-r}\ \ge\ \sum_{p>T}p^{-r}
 \ \sim\ \frac{(1+2\epsilon)^{1-r}}{r-1}\frac{Z^{1-r}}{\log Z}.
$$
Combining with (2)–(4), and then letting $\epsilon\downarrow0$, gives the lower bound in (1), uniformly over the original set $A$.

## 3. The matching construction

Choose $z=(1-o(1))Z$ such that $Q=\prod_{p\le z}p^r\le1/\alpha$, possible by the prime number theorem. Take $A=Q\mathbb N$. A shift $j$ is good exactly when $j\ne0\bmod p^r$ for all $p\le z$: otherwise there are no $r$-free values in that translate, and if the small classes are allowed the remaining primes give a positive product density on that progression by CRT and the summable tail. The density of good shifts is therefore $\prod_{p\le z}(1-p^{-r})$, which is
$$
 q+\left(\frac{q}{r-1}+o(1)\right)\frac{Z^{1-r}}{\log Z}.
$$
This proves (1).


## A finite-product reduction

There is also an exact finite combinatorial model behind the extremal problem. On
$$
 G_s=\prod_{i=1}^s\mathbb Z/m_i\mathbb Z,\qquad
 B=\prod_{i=1}^s\bigl((\mathbb Z/m_i\mathbb Z)\setminus\{0\}\bigr),
$$
minimize $|A+B|/|G_s|$ subject to $|A|/|G_s|\ge\alpha$. Its value equals the minimum, over hereditary families $\mathcal H\subseteq 2^{[s]}$, of
$$
 \mathbb P_{(1/m_i)_i}(S\in\mathcal H)
 \quad\text{subject to}\quad
 \mathbb P_{(1-1/m_i)_i}(S\in\mathcal H)\ge\alpha,
$$
where the subscript records independent coordinate inclusion probabilities. This applies in particular to $m_i=p_i^r$.

Indeed compress each coordinate fiber of $A$ to the initial segment of the same cardinality, using the order $0,1,\dots,m_i-1$. For a fixed output on the other coordinates, the contributing fibers are determined independently of the compressed coordinate. The neighborhood of a contributing fiber is empty for size zero, all classes except one for size one, and all classes for size at least two. Compression aligns all holes of the singleton neighborhoods and so cannot enlarge the union. Repeated compressions reach a downset: any nontrivial compression decreases the sum of all coordinate indices over $A$. For a point $y$ the coordinatewise smallest allowed representative of an $a$ with $y-a\in B$ has coordinate 1 where $y_i=0$ and 0 elsewhere. Hence $y\in A+B$ if and only if that zero-coordinate footprint belongs to the downset. Saturating $A$ by all vectors whose support indicator is in the downset increases its cardinality without changing its neighborhood. Such saturated sets correspond exactly to hereditary support families, and the two product measures follow. This is a reduction, not a claim of an exact optimizer for every finite $\alpha$.


## Stability of near-extremizers

Suppose $A=A_\alpha$ nearly attains (1), in the sense that the lower density of good shifts is at most $q+(1+o(1))q B_Z$, where $B_Z=Z^{1-r}/((r-1)\log Z)$. For any limiting probability measure $\nu$ constructed from density-maximizing prefixes in Section 1, and any fixed $0<a<b<1$,
$$
 \frac{1}{\#\{p:aZ<p\le bZ\}}
       \sum_{aZ<p\le bZ}(1-b_p)\ \longrightarrow\ 0 .
\tag{6}
$$
In each such band a $\nu$-typical point therefore agrees with the coordinatewise modal residues on a proportion $1-o(1)$ of the primes. This describes marginal concentration, not membership in one joint CRT class. Also $\sum_{p\le Z}D_p=(1-o(1))\log(1/\alpha)$.

To verify (6), fix $0<\epsilon<a$ and let $x_p=(b_p-\log2/(r\log p))_+$. Then $x_p\le b_p$ and $\sum_p(r\log p)x_p\le L$ by (4). Put $w_p=p^{-r}$, $c_p=r\log p$, and let $T$ be the last prime for which the total $c_p$ on $[\epsilon Z,T]$ is at most $L$. Thus $T\sim(1+\epsilon)Z$ and the unused budget is $O_r(\log Z)$. With $\lambda=w_T/c_T$, the tail payment for $p>T$ is at most $\lambda\sum_{p>T}c_p x_p$. Rearranging the budget therefore gives
$$
 \sum_{p\ge\epsilon Z}w_p(1-x_p)
 \ \ge\ \sum_{p>T}w_p-O(\lambda\log Z)
        +\sum_{\epsilon Z\le p\le T}(w_p-\lambda c_p)(1-x_p).
$$
On $aZ<p\le bZ$ the last coefficient is $\gg_{b,r}w_p$, and $1-x_p\ge1-b_p$. On the full truncated set the difference between the sums weighted by $1-x_p$ and $1-b_p$ is $o_{\epsilon,r}(B_Z)$. On the other hand (2)–(3) and near-extremality bound the latter sum above by $(1+o(1)) B_Z$. Subtract the tail $\sum_{p>T}w_p\sim(1+\epsilon)^{1-r}B_Z$, then send $\epsilon\downarrow0$. This makes the weighted band deficiency $o(B_Z)$, equivalent to (6) by the prime number theorem. Since the largest atom is at least $b_p$, Markov gives the modal statement. Finally $D_p\ge b_p r\log p-\log 2$ gives total deficit at least $(b-a-o(1))L$ on the band; let $a\downarrow0$, $b\uparrow1$ and use the full entropy bound $L$.

Upper **natural** density is essential throughout. For upper Banach density, CRT can make arbitrarily long whole blocks simultaneously non-$r$-free for an arbitrarily long initial list of shifts; taking the union of such blocks gives upper Banach density one but may have property $P$.


With the classical prime number theorem error term one can quantify the relative $o(1)$ in (1) by $O_r((\log Z)^{-1/r})$. In the lower bound take $\epsilon=(\log Z)^{-1/r}$. The budget boundary $T=(1+2\epsilon)Z$ still has cost at least $L$, since the prime number theorem error is $o(\epsilon Z)$. The prime-tail boundary incurs relative $O_r(\epsilon)$; the entropy overhead incurs relative $O_r(\epsilon^{1-r}/\log Z)=O_r(\epsilon)$; and the quadratic error in linearizing the product in (2) is smaller. The residue class upper bound has relative error $O_r(1/\log Z)$ by the same prime number theorem and partial summation.


The same asymptotic and stability hold **within fixed arithmetic progressions** for both variables: take $a=a_0+du$ and $j=j_0+dv$, use relative upper density $\alpha$ in the $u$-progression and relative lower density of good $v$. If some $p^r\mid d$ also divides $a_0+j_0$, there are no good shifts. Otherwise replace the base density $q$ in (1) by the local density of $r$-free values in the sum progression. Explicitly, for $p\nmid d$ the factor is $1-p^{-r}$. At $0<v_p(d)<r$ there is a factor $1-p^{-(r-v_p(d))}$ only if $p^{v_p(d)}\mid a_0+j_0$, and otherwise the factor is one; the compatible primes with $p^r\mid d$ contribute one. This follows by applying exactly the same product argument to $u+v$, after replacing or removing the finitely many coordinates at primes dividing $d$. Each remaining condition excludes one residue class in its coordinate. Fixed-prime changes do not alter the entropy budget or the large-prime tail at the leading scale, and the matching construction uses the product of the adjusted small moduli.


There is likewise a simultaneous-pattern version. Fix a finite set of $s$ distinct integer offsets $W$, with $\nu_p(W)<p^r$ for every prime (admissibility), where $\nu_p(W)$ is the number of distinct represented classes modulo $p^r$. Call a shift good only if a positive upper-density subset of $A$ makes **all** $a+j+w$, $w\in W$, $r$-free. With $q_W=\prod_p(1-\nu_p(W)/p^r)$, the sharp small-$\alpha$ asymptotic for the minimum good-shift density is
$$
 q_W+\left(\frac{s q_W}{r-1}+o(1)\right)\frac{Z^{1-r}}{\log Z}.
$$
Indeed, use $g$ excluding the local pattern classes $-W$. For all sufficiently large primes, these have size $s$ and their difference set has size at most $s^2$. If $x_p-y_p$ is outside that difference set, the two forbidden sets are disjoint, so the relative correlation loss is $s/(p^r-s)$; ignore the loss otherwise. Put $b_p$ equal to the probability that $x_p-y_p$ is in that difference set. Some translate of the difference set has $\nu_p$-mass at least $b_p$, by averaging its mass with a random center. Splitting entropy by membership in that translate gives $D_p\ge b_p\log(p^r/s^2)-\log2$, so $b_p\le D_p/(r\log p)+O_s(1/\log p)$. The same knapsack argument therefore applies with $s$ times the prime-tail weight. The upper construction is the same residue class; its good-shift density is the finite Euler product with factors $1-\nu_p(W)/p^r$. If the tuple is not admissible the good-shift density is zero.


## The opposite finite extremum: all members squarefree

For comparison, minimize the natural density of shifts making *every* member of an $r$-admissible finite set of size $M$ $r$-free. The infimum, allowing the set to vary without a height bound, is exactly
$$
 \mathcal P_r(M)
 =\prod_{p^r\le M+1}p^{-r}
   \prod_{p^r>M+1}(1-M/p^r).
$$
Indeed the density is the local product $\prod_p(1-\nu_p(A)/p^r)$; each represented count is at most $\min(M,p^r-1)$. For any finite prime cutoff containing the primes with $p^r\le M$, use CRT on the individual members of $A$ to achieve this maximum at each of those primes, choosing distinct positive representatives. Outside the cutoff admissibility is automatic since $p^r>M$. The matching finite product bounds the density from above for this construction; let the cutoff increase to prove the infimum.

Writing $y=M^{1/r}$, this also gives
$$
 -\log\mathcal P_r(M)=ry+\left(\int_1^\infty-\log(1-u^{-r})\,du+o(1)\right)\frac{y}{\log y}.
$$
Indeed $r\vartheta((M+1)^{1/r})=ry+o(y/\log y)$, and prime quantification in the other product gives the integral by the prime number theorem. To handle its endpoint, the interval from $y$ to $y(1+(\log y)^{-3})$ has at most $O(y/(\log y)^3+1)$ integer bases, each contributing $O_r(\log y)$ since $p^r-M\ge1$ when it occurs in the second product. Beyond this interval partial summation with the quantitative prime number theorem handles the logarithmic singularity; equivalently first stop at $1+\epsilon$, bound the intervening scaled integral by $O_r(\epsilon(1+\lvert\log\epsilon\rvert))$, then let $\epsilon\downarrow0$. The infinite tail is integrable. Expanding the logarithm gives the constant $\sum_{\ell\ge1}1/(\ell(r\ell-1))$. For $r=2$ this is $2\log2$, so the second term is $(4\log2+o(1))\sqrt M/\log M$. There is no claim here about the first successful shift at bounded height.
