# A sharper physical factorial owner-fibre constant at the root transition

_AI-assisted proof note. Independently checked within the research workflow; not external peer review._

Binomial packing and the divided-difference root cap combine more strongly than taking the minimum of the entropy and ordinary root-count bounds. This gives an explicit uniform interpolation with error O(log p/loglog p) at the actual transition \(X\asymp(\log p/\log\log p)^3\), without any sparse-bank hypothesis or abc. It is a constant improvement, not a new power exponent or an exclusion of singleton owners.

Fix e≥2, a nonempty finite menu C of distinct nonzero signed squarefree integers, and let R be the number of distinct rational ratios c'/c (c,c'∈C; thus R=2 for C={−1,1}). For p→∞ prime put u=log p,t=log u,g=u/t. Fix ξ in a compact interval of positive real numbers, put \(X=\lfloor\xi g^3\rfloor\), and let A(p,X) denote the number of physical incidences \((n,c)\) with \(1\le n\le X,\ n<p,\ c\in C,\ p^e\mid n!+c\). Finite bounded n or primes may be omitted throughout without effect on the stated error.

Define \(a=e/2,\ d=e/3\), and let \(b>a\) be the unique solution
$$
 \xi=R\int_a^b z(z-d)\,dz
 =R\left(\frac{b^3-a^3}{3}-d\frac{b^2-a^2}{2}\right).
$$
Then uniformly for ξ in the indicated compact interval,
$$
 \boxed{\ A(p,X)\le
 R\left(\frac{b^2-a^2}{2}-d(b-a)\right)g^2+O_{C,e}(g).\ }\tag{1}
$$
The error constant may also depend on the compact interval for ξ. For example e=2, C={−1,1}, ξ=1 gives b=1.591908874... and coefficient 0.744962032..., compared with the previous entropy bound coefficient 1 and pure physical root bound constant \(K_2=(9\cdot2/8)^{1/3}=1.31037...\) on this scale. Formula (1) improves the minimum of the two previous bounds for every fixed ξ>0.

## 1. Short gaps consume only O(g) incidences

For all sufficiently large p, there is at most one label at each n: two distinct labels would have p dividing their fixed nonzero difference. Order the physical contacts; discard bounded early rows if necessary so their factorial value is nonzero and \(P_h(n)>\max_{r=c'/c}|r|\) for every positive gap length h. A consecutive gap from \(n_i\) to \(n_{i+1}=n_i+h\) with labels c,c' satisfies
$$
 P_h(n_i)=\prod_{j=1}^h(n_i+j)\equiv c'/c\pmod {p^e}.
$$
The fixed denominators of ratios are coprime to p, as is h! since h<p. For a fixed gap length h and fixed ratio, the integer binomial values \(\binom{n_i+h}{h}=P_h(n_i)/h!\) are thus all congruent modulo p^e. They are strictly increasing in distinct start positions n_i and bounded by \(\binom Xh\).

At this transition we can use binomial packing up to the exact cutoff h≤ag. Indeed \(x=\log X=3t-3\log t+O(1)\) uniformly, and for all positive h≤ag the standard binomial bound and monotonicity of \(s\log(\mathrm e X/s)\) for 0<s<X give
$$
 \log\binom Xh\le h\log(\mathrm e X/h)
 \le ag\log(\mathrm e X/(ag))
 =a g(2t-2\log t+O(1))< e u
$$
for all sufficiently large p. Here \(\mathrm e\) is Euler's number, distinct from the exponent e. Thus each such h and ratio permits at most one start, by distinctness of the normalized binomial values and their common congruence. The total number of consecutive gaps of length h≤ag is at most \(R\lfloor ag\rfloor=O_{C,e}(g)\). This is the root-transition specialization of binomial packing in the earlier owner-bank capacity argument, and is stronger here than merely an o(g²) short-gap estimate.

## 2. Improved root capacity at a fixed gap length

For a fixed h and fixed ratio r=c'/c, let k denote the number of distinct physical starts x₁,...,x_k of such consecutive gaps. The polynomial \(F_h(T)=D_r(P_h(T)-r)\in\mathbb Z[T]\), with positive fixed denominator D_r, has degree h and nonzero leading coefficient modulo p. Thus k≤h. When k≥2, the divided difference of order k−1 of F_h at these integer nodes is a nonzero integer: integrality holds for any integer-coefficient polynomial, and positivity here follows from the divided-difference derivative mean-value formula on the interval of physical starts. Since node differences are p-units and F_h vanishes modulo p^e at each node, this divided difference is divisible by p^e. Its absolute value is at most
$$
 D_r\binom{h}{k-1}X^{h-k+1}.
$$
Indeed every factor \(T+j\) in the derivative products is positive and ≤X throughout the convex hull of the physical start nodes, and the normalized derivative is a sum of \(\binom h{k-1}\) such products. Consequently
$$
 eu\le (h-k+1)x+O_C(h+1).
$$
For k=1 the same inequality follows directly from the nonzero value of F_h at its single node. For every fixed bound B_max and \(ag<h\le B_{\max}g\), this gives uniformly
$$
 k\le h+1-eu/x+O_{C,e,B_{\max}}(g/t)\le h-dg
$$
for all sufficiently large p. The final inequality retains the favorable logarithmic correction to x: \(eu/x=dg+(d+o(1))g\log t/t\), so the correction dominates both the O(g/t) term and 1. Summing over the R ratios gives the exact cap \(R(h-dg)\) at each such length h for large p. This uses the actual p^e divisibility, not only the degree-h root count modulo p.

## 3. Filling the allowed gap capacities

Discard the O(g) short gaps of §1; let M be the number remaining, all having lengths h>ag. The total length of these disjoint gaps is at most X. For any B>a their total length is at least
$$
 BgM-\sum_{ag<h<Bg}(Bg-h)\,(\text{number of gaps of length }h).
$$
Choose B=b as in the theorem. Since ξ lies in a compact positive interval, b lies in a compact interval strictly above a; the bound B_max in §2 can be fixed uniformly. Using that section's cap, and Riemann summation with a uniform O(g²) error for the sum of this quadratic polynomial on a grid of step 1/g, we get
$$
 \begin{aligned}
 bgM&\le X+R\sum_{ag<h<bg}(bg-h)(h-dg)\\
 &\le \left[\xi+R\int_a^b (b-z)(z-d)\,dz\right]g^3+O_{C,e}(g^2).
 \end{aligned}
$$
Divide by bg and substitute \(\xi=R\int_a^b z(z-d)dz\). This proves
$$
 M\le Rg^2\int_a^b(z-d)\,dz+O_{C,e}(g).
$$
Restoring the O(g) short gaps and the final contact proves (1).

Since z>a on the filled interval except its lower endpoint, this coefficient is strictly less than ξ/a, the previous leading entropy cap. Also the filled density R(z−d) on [a,b] is strictly less than the unrestricted root capacity density Rz on [0,∞); for a given positive total number of gaps its minimal length integral is therefore strictly greater than the unrestricted minimal integral (which fills Rz from 0). Inverting shows that (1) is also strictly below \(K_R\xi^{2/3}\) with \(K_R=(9R/8)^{1/3}\), the previous leading physical root cap. This is a direct improvement only in the transition constant and its explicit error; it does not control a single isolated owner or improve the power \(2/3\) in a universal root bound.
