# A 33.46% lower density of base-2 non-Wieferich primes

*AI-assisted proof note. This refines the [preceding density estimates](non-wieferich-density-second-digit.md) for [Bachmann's matrix](https://arxiv.org/html/2612.09531v1).*

Call an odd prime ordinary if it is not base-2 Wieferich. Keep all the even rows and columns through $n$ in the original matrix of even size $n$, but only the odd ones through $\alpha n$, where $\alpha=7/8$. This gives a lower relative natural density of ordinary primes exceeding $3346/10000$. The same determinant gives the weighted intersection criterion below with threshold $0.52683$; neither assertion proves squarefreeness of a fixed dyadic translate.

## Height and low-prime valuation

Write $m=(1+\alpha)/2=15/16$, so the selected matrix has size $mn+O(1)$. Use the functions $J_1,J_2,K,L$ of the [underlying proof](../source/non-wieferich-density.tex). The real determinant is nonzero by the same proof for principal submatrices: the even block of $L$ is positive definite, the odd block negative definite, and eliminating the positive block leaves a negative definite Schur complement. The unscaled real determinant has upper logarithmic height $O(n\log n)$. The original $2$-adic feature expansion and its two Vandermonde factors still give $v_2\ge n^2-O(n\log n)$ since all $n/2$ even indices are present; the omitted odd indices simply remove their selector columns.

For $p\le n$ use the original row and column scalers, costing $(1+\alpha)n^2+o(n^2)$ in the logarithmic height. At $\epsilon n<p\le n$ each original scaler has exactly one factor of $p$, so the selected matrix at a nonzero residue block reduces as $p^2L$ after removing unit factors. Set $u=p/n$. For a center $0<x<p/2$ use the complete symmetric block of the selected indices congruent to $\pm x\bmod p$. The sufficient caps on $x/p$ are
$$
\begin{aligned}
 d_E(u)&=\min\left(\tfrac13,\operatorname{dist}(1/u,2\mathbb N_{\ge1}),
                       \operatorname{dist}(\alpha/u,2\mathbb N_{\ge0}+1)\right),\\
 d_O(u)&=\min\left(\tfrac12,\alpha/u,\operatorname{dist}(1/u,2\mathbb N_{\ge0}+1),
                       \operatorname{dist}(\alpha/u,2\mathbb N_{\ge1})\right).
\end{aligned}
$$
Indeed $jp-x$ and $jp+x$ have parity $j+x$; the chosen cap ensures that the two indices are either both retained or both excluded for each positive $j$. The extra odd-center cap retains the center itself.

The [second-digit argument](non-wieferich-density-second-digit.md) applies within each center parity. To check the even case, $x<p/3$ also keeps every increment denominator a unit: the applicable $d=3$ numerators in the reflected interval have absolute value at most $3x-1<p$, and those at $d=2$ are units by the easier bound $x<p/2$. Pairing opposite denominators modulo $p$ gives the same second-digit identity for $U=pJ_1$; the retained pole sets and the $V=p^2J_2$ identity are unchanged by reflection. The first digit's pole profile is constant within a given center parity once the caps hold. Choose the common symmetric null vector in each of the blocks of the larger parity family. Their within-block second digits vanish by reflection and their cross pairings vanish by the common-profile antisymmetry. If the full first-digit nullity is $\nu$ and the chosen family has size $N$, the second-digit rank is at most $2(\nu-N)$, so the determinant valuation is at least $\nu+\max(0,2N-\nu)\ge2N$. This gives the integrated valuation saving
$$
 G_\alpha=\int_0^1 u\max(d_E(u),d_O(u))\,du>0.14325.
$$
For a rational certificate restrict to $[1/32,1]$. After multiplication by $u$ the active affine branches have slope of absolute value at most $34$. A midpoint sum of mesh $1/N$ therefore underestimates the integral by at most $34/(4N)$ when this amount is subtracted. The code gives the needed lower bound.

~~~python
from fractions import Fraction as F
N = 262144
D = 48*N
def dist(x, u, b):
    j = b + 2*max(0, (x-b*u)//(2*u))
    return min(abs(x-j*u), abs(x-(j+2)*u))
s = 0
for i in range(N//32,N):
    u = 24*(2*i+1)
    a = min(u//3,dist(D,u,2),dist(42*N,u,1))
    b = min(u//2,42*N,dist(D,u,1),dist(42*N,u,2))
    s += max(a,b)
assert s == 472623606672
assert F(s,N*D)-F(34,4*N) > F(14325,100000)
~~~

## High-prime scalers and ranks

For $u=p/n>1$ keep the alias-pair scalers from the original proof on retained pairs. Unpaired indices above $p/2$ are scaled by $p$: their diagonal poles have depth at most two and their off-diagonal denominators are units away from aliases. We may discard these rows and columns in a rank upper bound at cost two each. Low unpaired even pole indices in $S_p=(p/3,p/2)\cap2\mathbb Z$ are scaled by $p$ as before.

Start the scaler count with all even indices above $p/3$ and all odd ones above $p/2$ each scaled by $p$. Each pair whose low index is safe adds one extra factor $p$ to the higher index; if the low index is already in $S_p$, the starting assignment suffices. Counting the safe low even and low odd partners separately, the cost function is
$$
 (1-u/3)_++(\alpha-u/2)_++(\alpha-2u/3)_+
       +\bigl(\min(\alpha,u/2)-(u-1)\bigr)_+.
$$
Its integral is $2/3+9/64+25/768+31/128=277/256$.

For rank, the Gram sum has at most $p/12+O(1)$ terms. Each unpaired low scaled pole has its own Gram term removed by its pivot, and the two types of pair pivots have exactly the effects already computed in the original proof. A retained pair and an unpaired high index each cost at most two in rank. Thus the normalized ordinary-independent Wieferich nullity is bounded below by
$$
 w_\alpha(u)=\left(m-u/12-(1-u/2)_+-(\alpha-u/2)_+\right)_+.
$$
At an arbitrary prime the parity correction costs at most twice the smaller of the safe even and odd counts. In the same normalization these doubled counts are $\min(1,u/3,u-\alpha)$ and $\min(\alpha,u/2,u-1)$. Subtract their minimum from the raw expression inside the positive part to obtain the unconditional nullity lower bound $o_\alpha(u)$. Direct piecewise integration gives
$$
 \int_1^\infty w_\alpha(u)\,du=\frac{2807}{704},\qquad
 \int_1^\infty o_\alpha(u)\,du=\frac{19}{448}.
$$
For example, the positive pieces of $w_\alpha$ have successive endpoints $45/44,7/4,2,45/4$ and slopes $11/12,5/12,-1/12$; those of $o_\alpha$ have endpoints $45/28,7/4,2,9/4$ and slopes $7/12,1/12,-5/12$.

## Density and transfer

Put
$$
 H_\alpha=1+\alpha+277/256-\log 2-G_\alpha,\qquad
 \Delta_\alpha=2807/704-H_\alpha .
$$
Subtracting the low and high determinant contributions as in equation (11) of the original proof yields
$$
 \sum_{p\ {\rm ordinary}} (w_\alpha-o_\alpha)(p/n)\log p
       \ \ge\ (\Delta_\alpha+o(1))n.
$$
In particular a prime set with natural relative density larger than $(H_\alpha-19/448)/(2807/704-19/448)$ intersects the ordinary primes with positive lower relative density. This follows by subtracting the maximum weighted contribution from the complement using the prime number theorem. The ratio is less than $0.52683$ using the preceding certificate.

In fact $w_\alpha(u)-o_\alpha(u)=m\,v(u/(12m))$ for precisely the same piecewise linear $v$ as in the [five-scale certificate](non-wieferich-density-tail-certificate.md): the breakpoints in the $u$ variable are $45/44,45/28,9/4,45/4$. Apply that certificate with even matrix sizes $n_j=2\lfloor s_jX/(24m)\rfloor$ and replace $\Delta/12$ there by $\Delta_\alpha/(12m^2)$. The area and tail constants are unchanged. The lower density therefore exceeds
$$
 \frac{500}{327}\left(
 \frac{\Delta_\alpha}{12m^2}\frac{5287}{3456}
    -\frac{121}{4080}-\frac{142294539}{6400000000}\right)>0.3346.
$$
Both final strict inequalities follow by rational substitution of $G_\alpha>0.14325$ and $\log 2>0.69314718055$ (the latter also follows from the first 20 positive terms of the log series).
