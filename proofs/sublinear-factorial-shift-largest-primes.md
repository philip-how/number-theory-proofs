# Large prime factors uniformly over sublinear factorial shifts

Fix $0<\eta<1$. For each $n$ choose an integer $c_n$ with $0<|c_n|\le n^{1-\eta}$, without requiring any relation between the choices. Uniformly over these choices, all but $o(N)$ integers $n\le N$ can be matched to distinct primes $p_n>N$ with $p_n\mid n!+c_n$ (ignore the finitely many very small rows). In particular, for every $0<a<1$, a set of lower density at least $1-a$ satisfies
$$
 \min_{0<|c|\le n^{1-\eta}} P^+(n!+c)>a n\log n.
$$
Consequently this minimum divided by $n$ tends to infinity in natural density. The prime here need not have valuation one.

## Uniformity of the logarithm argument

Use the Taylor-order isolation method of [convariance, *Distinct prime divisors of polynomially shifted factorials*, §§2–4](https://hexagonmath.org/2612.01395v1), a December 2026 preprint. The modification is to its bounded-relation argument. Fix a small $\epsilon>0$ and an integer $K\ge1$, and choose the isolating prime order $q$ larger than both the bounds there and $(K+2)/\eta$. Set $x_n=c_n/n!$ on $\epsilon N\le n\le N$.

The phase and grid in Lemma 2.2 of that preprint depend only on the levels $kn$, not on the shifts. Its exact truncation argument in Lemma 3.1 applies here as well: the coefficient numerators are integers and $\log|c_n|\le n$ for large $n$. If a nonzero relation among the factors $1+x_n$, with integer coefficients $e_n$ bounded by $N^K$, held on the surviving rows, the two truncations would isolate
$$
\sum_{n\in J}e_nx_n^q=0
$$
on a nonempty interval of its support. Write $r=\min J$. The shift bound gives, without any smoothness assumption on the choices,
$$
\left|\frac{x_{r+h}}{x_r}\right|\le \frac{N^{1-\eta}}{(\epsilon N)^h},\qquad h\ge1.
$$
Thus, after division by $x_r^q$, the sum of the absolute values of all later terms is $O_{\epsilon,q}(N^{K+1-\eta q})=o(1)$, whereas $|e_r|\ge1$. This replaces the polynomial ratio estimate and proves the needed relation bound uniformly.

The remaining valuation-vector count applies with the same bounds since $\log(n!+c_n)\ll N\log N$. In detail, for $s$ retained rows in an arbitrary subset of the first $N$ rows, the exponent box $\{0,\ldots,N^K\}^s$ gives at least $N^{Ks}$ distinct rationals. Primes up to $N$ give $\exp(O_K(N))$ possible signed valuation vectors, since there are $O(N/\log N)$ such primes and each coordinate has polynomial size. If $d\le N$ distinct primes greater than $N$ appear among that subset, their joint valuations are nonnegative with sum $O(N^{K+2})$. Stars and bars bounds their number by $\exp((K+1)d\log N+O_K(N))$, using $d\log(N/d)\le N/e$. Hence
$$
 K s\log N\le(K+1)d\log N+O_K(N).
$$
If $d>N$ the Hall inequality already holds. The grid and phase discard at most $2\epsilon N+o_{\epsilon,K,\eta}(N)$ rows, so the maximum Hall deficiency is at most $(2\epsilon+1/(K+1)+o(1))N$, uniformly over the shifts. Let $\epsilon$ decrease and $K$ increase after taking the upper limit in $N$. Hall's theorem with dummy vertices gives the claimed matching.

Finally take $c_n$ to minimize $P^+(n!+c_n)$ over the admissible shifts. For rows with minimum at most $a n\log n$, every matched prime lies below $aN\log N$. The prime number theorem bounds the number of such primes by $(a+o(1))N$. The unmatched rows contribute $o(N)$, giving the simultaneous estimate.

## Multiplicative bands and all polynomially bounded shifts

The matching continues to hold for assignments on an arbitrary subset of the rows when the shifts lie in a common band
$$
T_N\le |c_n|\le T_N N^{1-\eta},\qquad T_N\ge1,\qquad \log T_N=o(N\log N).
$$
Here uniformity is for a prescribed sequence of bounds on $\log T_N$. The ratio estimate after isolating order $q$ is unchanged. To justify exact truncation, put $L_0=\log N$ and
$$
 U_N=2+\log(1/\epsilon)+\frac{\log T_N+L_0}{\epsilon N},\qquad
 w=N\sqrt{U_N/L_0}.
$$
Then $U_N=o(L_0)$, $w=o(N)$, and $wL_0/(N U_N)\to\infty$. On the retained rows $|x_n|\le\exp[-n(L_0-U_N)]$. Use the wider deletion radius $w$ in the phase and grid argument, which still removes only $o(N)$ additional rows. At each supplied level cutoff $u\le qN$ there is no active level in $(u,u+qw]$. Its rational partial sum has denominator dividing $\lfloor u\rfloor!\operatorname{lcm}(1,\ldots,H)$, where $H$ bounds the retained Taylor orders, since $(n!)^k\mid(kn)!$. Upon clearing it, the omitted tail is bounded by
$$
 O_{\epsilon,q}(N^{K+1})\exp[-qwL_0+u\log q+(u+qw)U_N]=o(1).
$$
So the two partial sums still vanish exactly. The numerator logarithms on $n\ge\epsilon N$ remain $O(N\log N)$, so the valuation counting and Hall argument are unaffected. Smaller rows may be discarded, also avoiding out-of-range values $n!+c_n\le1$.

Fix now $A>0$ and an integer $J>A$. For $n\le N$, partition the shifts $1\le|c|\le n^A$ into $J$ such bands of common ratio $N^{A/J}$. In each band choose the worst shift row by row and run the matching on the rows for which that band is nonempty. The same prime-number-theorem count gives at most $(a+o(1))N$ bad rows per band for the threshold $a n\log n$. Thus
$$
\limsup_{N\to\infty}\frac1N\#\left\{n\le N:
           \min_{0<|c|\le n^A}P^+(n!+c)\le a n\log n\right\}\le Ja.
$$
In particular the minimum divided by $n$ tends to infinity in natural density for every fixed $A$. There is still no conclusion that the large matched prime is a simple factor.
