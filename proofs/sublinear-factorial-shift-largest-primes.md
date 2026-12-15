# Prime-factor matchings for factorial shifts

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

## One matching for several shifts at each row

Fix $r\ge1$ and, for each row $n\le N$, take up to $r$ distinct nonzero shifts $c_{n,j}$ with $|c_{n,j}|\le N^{o(1)}$, uniformly in the row. There is one matching of all but $o(N)$ of the labelled pairs $(n,j)$ to distinct primes $p_{n,j}>N$ dividing $n!+c_{n,j}$. The error is uniform for a prescribed subpolynomial bound. This simultaneous assertion is stronger than running a separate matching for each label: the matches are distinct across labels and rows.

Fix $0<\epsilon<1/10$ and an integer coefficient-height parameter $K\ge1$. Choose $r$ distinct primes $q_i\in[Q,2Q]$ for a sufficiently large fixed $Q$ and put $H=\lceil6Q/\epsilon\rceil<Q^2$. Call $q_i,2q_i$ the core orders and use the target set $\mathcal T=\{2^v q_i\le H:v\ge0\}$. This set has size bounded in terms of $r,\epsilon$ independently of $Q$.

**Phase isolation.** In the prime-log phase argument of the cited preprint, set the additive phases of $2$ and the selected primes to $0$ and $\epsilon/4$, respectively. Assign $-\delta\log p$ to each other prime, with $\delta=\epsilon/(20\log(2H))$, and extend by addition. Every target has phase $\epsilon/4$; an order $k\le H$ outside $\mathcal T$ has a strictly smaller phase, with difference less than $\epsilon/2$. Indeed $k$ contains at most one selected prime, to the first power, and any other odd multiplier decreases its phase. The rational independence of the prime logarithms and torus equidistribution yield $\tau>0,\lambda>0$ such that
$$
2\lambda<\{\tau\log(q/k)\}<\epsilon/2
$$
for every core order $q$ and every nontarget $1\le k\le H$.

For coefficients $|e_{n,j}|\le N^K$ put $A_{n,k}=\sum_j e_{n,j}c_{n,j}^k$. If the coefficients at a row are not all zero, then some core moment is nonzero. Group by the absolute values of the shifts. Odd core orders read differences of the positive and negative coefficients and even core orders read their sums. The corresponding matrices of powers of distinct positive magnitudes have full column rank: for a square submatrix, a linear combination of its distinct monomials cannot vanish at all the positive magnitudes by Descartes' rule of signs. Using both parities is necessary when opposite shifts occur.

**Separating magnitudes.** For distinct fixed $k,l\in\mathcal T$ and fixed $D>0$, the number of rows $n\in[\epsilon N,N]$ for which some $m\in[\epsilon N,N]$ satisfies
$$
|k\log(n!)-l\log(m!)|\le D\log N
$$
is $O(DN/l)+o_{\epsilon,k,l,D}(N)$, with an absolute constant on the leading term. Interpolate $f(x)=\log(x!)$ linearly between integers. It has derivative $\log x+O(1/x)$ almost everywhere and $f(x)=x\log x-x+O(\log x)$. Put $R=k/l$ and $g=f^{-1}\circ(Rf)$. On the indicated range, $g(x)/x=R+O_{\epsilon,R}(1/\log N)$ and hence
$$
(g(x)-Rx)'=-\frac{R\log R}{\log N}+O_{\epsilon,R}((\log N)^{-2})
$$
almost everywhere. The row condition implies distance from $g(n)$ to an integer at most $2D/l$. On each residue class modulo $l$, $Rn\bmod1$ is fixed. The monotone drift of $g(x)-Rx$ has speed comparable to $|R\log R|/\log N$ with absolute comparison factors. The union of intervals where it is within $2D/l$ of the relevant integer translate has length $O(DN/l)+o(N)$ and $O_{\epsilon,R}(N/\log N+1)$ components. Counting an arithmetic progression of step $l$ in this union and summing over the $l$ classes proves the bound. The trivial bound suffices if $2D/l\ge1/2$.

Take $D=K+5$. Delete rows failing this separation for any two different target orders. Since $|\mathcal T|$ is bounded independently of $Q$, the leading loss $O_{r,\epsilon}(DN/Q)$ is at most $\epsilon N$ for a large enough $Q$. Distinct rows with the same order already have separation greater than $D\log N$ by $k\ge Q$.

**No bounded multiplicative relation.** Also delete the first $\epsilon N$ rows, and choose a translated phase $\phi(n)=\{\tau\log(n/N)+\beta\}$ by averaging so that $\phi(n)\le1-\epsilon$ except at another $\epsilon N$ rows. Choose a small constant $c_0>0$ so that $|kn-qm|\le c_0N$ at a core order $q$ and rows in $[\epsilon N,N]$ forces $k\le H$ and $|\tau\log(kn/qm)|<\lambda$. Take an equally spaced grid of levels up through $(4Q+1)N$ with spacing at most $c_0N/3$. Delete rows where some level $kn$, $k\le H$, lies within $w=N/\sqrt{\log N}$ of a grid point. This deletes $o(N)$ further rows because the number of grid points and orders is bounded independently of $N$.

Suppose $\prod_{n,j}(1+c_{n,j}/n!)^{e_{n,j}}=1$ is a nonzero bounded relation on the retained rows. Choose a supported row $m$ maximizing $\phi(m)$ and a core order $q$ with $A_{m,q}\ne0$. If a supported row $n$ had a nontarget level $kn$ within $c_0N$ of $qm$, its phase would exceed $\phi(m)$ by a number in $(\lambda,\epsilon)$ without wrapping. Thus the levels between the grid points $u,v$ bracketing $qm$, including a $w$-margin at each end, are all target levels, with gaps of width $w$ at the cutoffs. Expanding the logarithms and using the factorial denominator and exponential tail estimate above with these gaps makes the rational partial sums at $u,v$ exactly zero. Their difference consists only of terms
$$
 \frac{(-1)^{k+1} A_{n,k}}{k(n!)^k},\qquad k\in\mathcal T,
$$
and includes the nonzero term at $(m,q)$. Each nonzero numerator has magnitude at least one and is at most $N^{K+1}$ for large $N$. The nonzero term with least $\log((n!)^k)$ dominates all the others together by the $D\log N$ separation, a contradiction.

The total row deletion is at most $3\epsilon N+o(N)$. For any subset of labelled pairs the valuation-box argument above still works: there are at most $rN$ labels, a bounded multiple of the original count. If $s$ labels survive and there are $d<rN$ prime neighbours, we obtain $Ks\log N\le (K+1)d\log N+O(N)$. The deficiency is therefore at most $(3r\epsilon+r/(K+1)+o(1))N$. Take the limits in the same order as before and use Hall's theorem.

For a fixed menu of $r$ different shifts, the largest prime among the $r$ labels exceeds $a r n\log n$ on a set of lower density at least $1-a$ for each $0<a<1$. More generally the upper density of rows where at least $b$ labels have largest prime at most $ab\,n\log n$ is at most $a$: such rows use at least $b$ distinct primes per row under the matching, apart from $o(N)$ lost labels. In particular, for each $C>0$ at most $\lfloor C\rfloor$ nonzero constant shifts $c$ have
$$
\limsup_n P^+(n!+c)/(n\log n)\le C.
$$
Otherwise choose a menu of $r>C$ such shifts and $a\in(C/r,1)$ to get a contradiction.

For an arbitrary subpolynomial menu $0<|c|\le F(n)$, let $b_n$ count shifts whose largest prime is at most $C n\log n$. Choose up to $r$ bad labels at each row and apply the matching. It gives $\limsup_{N\to\infty} N^{-1}\sum_{n\le N}\min(b_n,r)\le C$. In particular the upper density of rows with at least $r$ such shifts is at most $C/r$. If $F(n)\to\infty$, the fraction of bad shifts tends to zero in natural density. All of these conclusions concern prime divisors with no restriction on their multiplicity.
