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


## 4. A negative logarithmic correction to the transition constant

A slightly shifted normalization preserves the favorable Stirling logarithm and gives a stronger asymptotic than (1). Write \(F(\xi)=R\int_a^{b(\xi)}(z-d)\,dz\) for its coefficient, and put s₀=t−log t. Then uniformly on the same compact interval,
$$
 \boxed{\ A(p,X)\le g^2\left[F(\xi)
 -\frac{Ra(b(\xi)-a)}{3}\frac{\log t}{t}
 +O_{C,e}(1/t)\right].\ }\tag{3}
$$
As usual constants may depend on the compact interval. The negative coefficient is strictly positive in magnitude for every ξ>0.

For the proof choose a sufficiently large fixed M>0, and replace g by \(g_*=u/(s_0+M)\) in the binomial and divided-difference cutoffs, while retaining \(X=\lfloor\xi g^3\rfloor\). Here \(x=\log X=3s_0+\log\xi+o(1)\), and \(\log g_*=s_0+o(1)\). Consequently, for h≤a g_*,
$$
 \log\binom Xh\le a g_*\log(\mathrm e X/(a g_*))
 =a g_*(2s_0+\log\xi-\log a+1+o(1))<eu
$$
provided \(2M\) exceeds the indicated bounded constant by a fixed margin, since \(eu=2ag_*(s_0+M)\). This again gives only O(g_*) short gaps.

For \(a g_*<h\le B_{\max} g_*\), the same divided-difference proof gives
$$
 k\le h+1-eu/x+(h\log 2+O_C(1))/x\le h-dg_*
$$
for large p if M is chosen sufficiently large. Indeed
$$
 eu/x-dg_* =d g_*\frac{3M-\log\xi+o(1)}{x},
$$
which dominates the preceding error uniformly for fixed B_max once M is sufficiently large. A fixed admissible B_max can be chosen first using a slightly enlarged compact interval of scales, because \(\xi_*=X/g_*^3=\xi+o(1)\) independently of any fixed M. The same filling argument now proves \(A(p,X)\le g_*^2 F(\xi_*)+O(g_*)\).

Write \(\theta=g_*/g-1=(\log t)/t+O(1/t)\); then \(\xi_*=\xi(1-3\theta+O(\theta^2))+O(g^{-3})\). The coefficient function F is smooth on the compact interval, with \(F'(\xi)=1/b(\xi)\) by differentiating the defining integrals. Taylor expansion yields
$$
 g_*^2F(\xi_*)=g^2\left[F(\xi)+\theta(2F(\xi)-3\xi/b)+O(\theta^2+g^{-3})\right].
$$
Using \(d=2a/3\) directly in the defining integrals gives the exact identity
$$
 3\xi/b-2F(\xi)=Ra(b-a)/3.
$$
Finally \(\theta^2=o(1/t)\) and the O(g_*) filling error divided by g² is O(1/g)=o(1/t). This proves (3). It is still only a root-transition fibre bound; neither an arbitrary singleton exclusion nor a new universal fibre exponent follows.


## 5. A stronger signed two-target constant using exact factor reflection

For the two shifts C={−1,1}, the physical root capacity improves further by exploiting the centered reflection of each transfer polynomial. Keep \(a=e/2,d=e/3\), and set \(d_*=3d/4=e/4=a/2\). Define \(b_*>a\) by
$$
 \xi=\int_a^{b_*}z(z-d_*)\,dz,
 \qquad F_*(\xi)=\int_a^{b_*}(z-d_*)\,dz.
$$
Then the stronger two-target bound is
$$
 \boxed{\ A(p,X)\le g^2\left[
 F_*(\xi)-\frac{a(b_*^2-a^2)}{4b_*}\frac{\log t}{t}
 +O_e(1/t)\right].\ }\tag{4}
$$
In particular at e=2, ξ=1 we now obtain \(b_*=1.778029346...\) and \(F_*(1)=0.691679504...\), instead of the preceding 0.744962032... and the old leading min bound 1.

Here is the exact reason. Use the shifted normalization \(g_*=u/(s_0+M)\) from §4 with M sufficiently large, so short gaps h≤ag_* still contribute only O(g_*). For any fixed remaining length h, write \(y=2n+h+1,\ z=y^2\) for the physical starts. These z are distinct modulo p: for large p, the positive y-values are distinct integers less than 2X+1, and their sums and nonzero differences have absolute values strictly less than p. All the z are bounded by \((2X+1)^2\), and exceed the squares of the offsets in the product formulas below. In particular normalized derivatives of these products are positive on the start-node intervals.

If h is even, the exact product identity is
$$
 2^hP_h(n)=\prod_{j=1}^{h/2}\left(z-(2j-1)^2\right).
$$
For each fixed ratio r=±1, the degree-h/2 polynomial on the right minus \(2^h r\) vanishes modulo p^e at all z corresponding to that ratio. Apply the same divided-difference argument as §2, now in z. The logarithmic coordinate bound is \(x_z=\log((2X+1)^2)=2x+O(1)\); the derivative upper bound for k roots is \(\binom{h/2}{k-1}((2X+1)^2)^{h/2-k+1}\). For k=1 the polynomial value is nonzero and obeys the analogous bound with an additive O(h) term in its logarithm. Therefore, for bounded h/g_* and large p, the count k for each ratio satisfies
$$
 k\le h/2+1-eu/x_z+O(h/x_z)\le (h-dg_*)/2.
$$
The last inequality is the favorable shifted cutoff from §4 with the degree halved and coordinate log doubled; increasing fixed M if necessary dominates the O(h/x_z) error. Thus the total two-ratio capacity at even h is \(h-dg_*\).

If h is odd, square the exact identity to collapse the two signs:
$$
 4^hP_h(n)^2=z\prod_{j=1}^{(h-1)/2}\left(z-(2j)^2\right)^2.
$$
At starts for either ratio ±1, the degree-h polynomial on the right minus \(4^h\) vanishes modulo p^e. The same divided-difference bound, now counting the combined distinct z, gives total k≤h+1−eu/x_z+O(h/x_z)≤h−dg_*/2 for bounded h/g_*. In these bounds we use first the ordinary degree root bound modulo p to ensure that the divided difference order is at most the degree; integrality and divisibility by p^e then follow exactly as in §2. The actual p^e divisibility, not just modulo-p reflection, is important to the improvement.

In the filling inequality from §3, use weight capacity h−dg_* at even h and h−dg_*/2 at odd h. By Riemann summation on the two parity subgrids (each of spacing 2/g_*), the effective density in the normalized variable z=h/g_* is their average \(z-3d/4=z-d_*\); the combined error in the length inequality remains O(g_*²), giving O(g_*) in the final count. It follows that \(A(p,X)\le g_*^2F_*(X/g_*^3)+O_e(g_*)\). The same Taylor calculation as §4 has \(F_*'(\xi)=1/b_*\). With \(d_*=a/2\), the identity replacing that of §4 is
$$
 3\xi/b_*-2F_*(\xi)=\frac{a(b_*^2-a^2)}{4b_*}.
$$
Thus the shifted normalization yields (4) with the stated negative correction. No bank assumption or abc is used in this signed improvement, and it still concerns only the actual physical fibre capacity near the root transition, not generic individual square owners.
