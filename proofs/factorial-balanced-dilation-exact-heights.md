# Exact entropy-scale heights of balanced factorial ratios and common exterior prime powers

AI-assisted proof note, 22 December 2026. The general common-divisor bounds from [Lai's factorial-ratio method](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/on-the-largest-prime-divisor-of-n-1/2919EE40454E1FFF2D9C4C18CA028EA0) and the [earlier many-row support theorem](factorial-many-row-shared-factors.md) control arbitrary comparable indices. Here we calculate the exact leading numerator and denominator heights for fixed balanced dilation patterns, including offsets at the critical scale \(N/\log N\). The resulting common-prime restrictions remain about multiple actual contacts, not a single exterior square divisor.

## 1. Exact height asymptotic with offsets

Fix distinct positive real scales \(\lambda_1,\ldots,\lambda_h\), fixed real offsets \(\mu_1,\ldots,\mu_h\), and fixed integers \(a_1,\ldots,a_h\), not all zero, satisfying
\[
 \sum_i a_i\lambda_i=0.
\]
Let the positive integer row indices vary with \(N\to\infty\) according to
\[
 n_i=\lambda_i N+\frac{\mu_i N}{\log N}+o(N/\log N),              \tag{1}
\]
with a separate little-oh error allowed at each of the finitely many indices. Write the reduced positive rational
\[
 \prod_i(n_i!)^{a_i}=\frac{A_N}{B_N},\qquad \gcd(A_N,B_N)=1,
 \qquad \delta=\sum_i a_i\mu_i .
\]
Define \(x_+=\max(x,0)\), \(x_-=\max(-x,0)\), and
\[
 f(x)=\sum_i a_i\lfloor \lambda_i/x\rfloor \quad(x>0),\qquad
 I_\pm=\int_0^\infty f(x)_\pm\,dx .
\]
The two integrals are finite: the balance condition gives \(|f(x)|\le\sum_i|a_i|\), and \(f(x)=0\) beyond the largest scale. Then
\[
 \boxed{\quad
 \log A_N=N(I_++\delta_+)+o(N),\qquad
 \log B_N=N(I_-+\delta_-)+o(N).
 \quad}                                                        \tag{2}
\]
Thus the exact logarithmic height is \(N\,H(a)+o(N)\), where
\[
 H(a)=\max(I_++\delta_+,I_-+\delta_-).
\]
Also
\[
 I_+-I_-=\sum_i a_i\lambda_i\log\lambda_i.                       \tag{3}
\]
In particular the integral difference need not vanish even though the leading factorial logarithms cancel.

### Proof of (2)

Put \(\ell=\sum_i a_i n_i=\delta N/\log N+o(N/\log N)\). At a prime \(q\) the valuation of the ratio is
\[
 V_q=\sum_i a_i\,v_q(n_i!).
\]
By reduction of the fraction,
\(\log A_N=\sum_q(V_q)_+\log q\) and
\(\log B_N=\sum_q(V_q)_-\log q\).

For any fixed \(0<\epsilon<1\), first consider primes \(q\le\epsilon N\). Legendre's factorial formula gives
\[
 v_q(n_i!)=\frac{n_i}{q-1}
       +O_{\lambda_i,\mu_i}(1+\log N/\log q).
\]
The bound is valid also when \(q>n_i\); equivalently truncate the geometric sum at the last nonzero floor and bound the tail. Hence
\[
 V_q=\frac{\ell}{q-1}
       +O_{\lambda,\mu,a}(1+\log N/\log q).
\]
Taking positive or negative parts changes either side by at most the absolute error. The sum of the weighted errors over \(q\le\epsilon N\) is
\(O_{\lambda,\mu,a}(\pi(\epsilon N)\log N)=O_{\lambda,\mu,a}(\epsilon N)\)
for fixed \(\epsilon\) and large \(N\), by the standard prime count. The prime number theorem gives
\[
 \sum_{q\le\epsilon N}\frac{\log q}{q-1}=(1+o(1))\log N
\]
for each fixed \(\epsilon\). Therefore the small-prime contributions to the numerator and denominator logarithmic heights are, respectively,
\[
 \delta_+N+O_{\lambda,\mu,a}(\epsilon N)+o_\epsilon(N),\qquad
 \delta_-N+O_{\lambda,\mu,a}(\epsilon N)+o_\epsilon(N).           \tag{4}
\]

For \(q>\epsilon N\), all prime-square and higher terms in Legendre's formula vanish for large \(N\). Thus
\[
 V_q=\sum_i a_i\lfloor n_i/q\rfloor .
\]
On the scaled compact interval \([\epsilon,\max_i\lambda_i+1]\), this expression agrees with \(f(q/N)\) except in shrinking neighborhoods of the finitely many discontinuities \(\lambda_i/j\) (where \(j\) ranges over positive integers at most \((\max_i\lambda_i+1)/\epsilon\)). More explicitly, remove fixed neighborhoods of radius \(\eta>0\) around these discontinuities. On the remainder (1) ensures that the floors agree for all sufficiently large \(N\); in the neighborhoods the integer sums have uniformly bounded absolute value for fixed \(\epsilon\). The prime number theorem on fixed scaled intervals now gives convergence, followed by \(\eta\to0\):
\[
 \frac1N\sum_{q>\epsilon N}(V_q)_\pm\log q
       \longrightarrow \int_\epsilon^\infty f(x)_\pm\,dx .
\]
Combining this with (4) and then letting \(\epsilon\to0\) proves (2). The integral below \(\epsilon\) is at most \(\epsilon\sum_i|a_i|\), so no interchange at its singular endpoint is needed.

Finally Stirling's formula and (1), together with the balance condition, give
\[
 \frac1N\sum_i a_i\log(n_i!)
   =\delta+\sum_i a_i\lambda_i\log\lambda_i+o(1).
\]
Subtract the two limits in (2), noting \(\delta_+-\delta_-=\delta\), to obtain (3).

## 2. Actual common exterior prime-power restriction

Let \(c_i=c_i(N)\) be nonzero signed integers satisfying \(\log |c_i|=o(N)\) for each fixed label. In particular they may be fixed shifts, including opposite signs, or polynomially bounded shifts. Take the part \(G_N\) of the common gcd of all \(n_i!+c_i\) supported on primes exceeding \(\max_i n_i\). If \(a\) is any fixed nonzero balanced integer vector, then
\[
                 \log G_N\le N H(a)+o(N).                      \tag{5}
\]
In particular a prime \(p>\max_i n_i\) with \(p^e\mid n_i!+c_i\) for every label satisfies \(e\log p\le N H(a)+o(N)\). The same bound applies to a product of simultaneous exterior prime powers.

Indeed at every exterior common prime the factorials and corresponding shifts are units. Thus for the reduced rational ratio in §1,
\[
 A_N/B_N\equiv C_N:=\prod_i(-c_i)^{a_i}\pmod{G_N}.
\]
Write \(C_N=C_1/C_2\) in lowest terms with \(C_2>0\). Then \(G_N\) divides the integer \(C_2 A_N-C_1 B_N\). This integer is nonzero for sufficiently large \(N\): among the indices with nonzero coefficient choose the largest scale \(\lambda_j\), and choose a prime \(q\) in a fixed scaled subinterval of
\[
 \big(\max(\max_{i\ne j,\,a_i\ne0}\lambda_i,\lambda_j/2)N,\ \lambda_j N\big).
\]
If the inner maximum has no labels it can be replaced by zero. Such a subinterval exists because the scales are distinct. The prime number theorem supplies \(\gg N/\log N\) such primes; the shifts, having total log height \(o(N)\), exclude only \(o(N/\log N)\) of them. At this prime \(q\) the only supported factorial divisible by \(q\) is the largest one, with valuation one, and \(q\) divides none of the shifts. Consequently the two rationals have unequal \(q\)-valuations, so the marker is nonzero. The marker has logarithmic size at most
\(\max(\log A_N,\log B_N)+o(N)\), proving (5) via (2).

For rational scales the balanced integer vectors form a lattice of rank \(h-1\). For fixed distinct scales \(H\) is a norm on the real balanced space: homogeneity, symmetry and the triangle inequality follow from the positive and negative parts, and any nonzero coefficient at the largest supported scale gives a nonzero floor sum on a positive-length interval. The offsets enter linearly through \(\delta\). Thus the best leading constraint within this entire class of fixed balanced markers is obtained by a shortest nonzero balanced integer vector. This does not assert that this marker class is optimal among all methods for bounding the actual common gcd.

## 3. Explicit constants for rational dilations

Suppose \(\lambda_i=L_i/D\) with positive integers \(L_i,D\). Substituting \(x=1/t\) and then \(t=Dv\) gives
\[
 I_\pm=\frac1D\int_0^\infty
       \left(\sum_i a_i\lfloor L_i v\rfloor\right)_\pm\frac{dv}{v^2}.
\]
The inner step function is periodic of period one by balance. Let \(0=r_0<\cdots<r_k=1\) be its finite list of breakpoints on one period (one may use all fractions with denominators among the \(L_i\)). Write \(b_j\) for its constant value on \((r_j,r_{j+1})\). It is zero on the first such interval starting at zero. Then
\[
 I_\pm=\frac1D\sum_{\substack{j\\r_j>0}}(b_j)_\pm
              \big[\psi(r_{j+1})-\psi(r_j)\big],                \tag{6}
\]
where \(\psi(y)-\psi(x)=\sum_{m\ge0}(1/(m+x)-1/(m+y))\) for \(0<x<y\). This follows by integrating on each interval shifted by \(m\ge0\) and summing the convergent positive integrals. Formula (6) is an exact finite expression, or equivalently an absolutely convergent elementary series with effective tail bounds.

For example, for rows \(n,\ k n\), where \(k\ge2\) is fixed, use coefficients \((-k,1)\). The ratio is the multinomial \((kn)!/(n!)^k\), which is an integer, and (2) gives \(I_+=k\log k,\ I_-=0\). Thus a shared square owner satisfies \(\log p\le(k\log k/2)n+o(n)\). This matches the leading term obtained directly from Stirling's multinomial estimate.

## 4. Sharp balanced-marker optimum on three and four dilations

Take the actual rows \(n,2n,3n\), so \(N=n\), offsets zero, \(\lambda=(1,2,3)\). The balanced vector \((1,-2,1)\) has periodic floor sum \(+1\) on \((1/3,1/2)\), \(-1\) on \((1/2,2/3)\), and zero elsewhere in a period. Hence
\[
 T_3:=I_+=\psi(1/2)-\psi(1/3)
 =\frac{\pi}{2\sqrt3}+\frac32\log3-2\log2
 =1.16852375399\ldots ,
\]
and
\[
 I_-=\psi(2/3)-\psi(1/2)=0.64527561023\ldots .
\]
The displayed special-value identity follows from the ordinary digamma reflection, duplication and triplication identities; alternatively use the convergent series in (6). The strict comparison \(I_-<I_+\) is termwise, since the two intervals have equal width and the latter starts earlier.

No other balanced integer vector gives a smaller height coefficient. Indeed if its last coefficient \(a_3\) is nonzero, on the first interval \((1/3,1/2)\) the floor sum equals \(a_3\), so \(H(a)\ge |a_3| T_3\ge T_3\). If \(a_3=0\), then \(a_2\ne0\), and on \((1/2,1)\) the floor sum equals \(a_2\), so
\(H(a)\ge |a_2|[\psi(1)-\psi(1/2)]\ge2\log2>T_3\).
The last comparison follows termwise from (6): for \(m=0\) the two reciprocal differences agree, and for \(m>0\) the difference on \((1/2,1)\) is larger. Thus the minimum is attained by the given triple vector. In fact it is unique up to sign: take \(a_3=1\); to avoid further positive mass beyond the first interval requires \(a_2+1\le0,\ a_2+2\le0\), thus \(a_2\le-2\). If \(a_2\le-3\) the negative mass on \((1/2,1)\) alone exceeds \(2\log2\); hence \(a_2=-2,a_1=1\).

Consequently a prime square common to three fixed signed shifted factorials at these actual dilated rows, with the prime above \(3n\), must satisfy
\[
             \log p\le(0.58426187699\ldots+o(1))n .
\]

Now take rows \(n,2n,3n,4n\). The balanced vector \((1,-1,-1,1)\) has floor sum \(+1\) on \((1/4,1/3)\), \(-1\) on \((2/3,3/4)\), and zero elsewhere. Its positive height coefficient is
\[
 T_4=\psi(1/3)-\psi(1/4)
 =\frac\pi2-\frac{\pi}{2\sqrt3}+3\log2-\frac32\log3
 =1.09541975335\ldots.
\]
Its negative coefficient \(\psi(3/4)-\psi(2/3)\) is smaller by termwise comparison of the equal-width intervals. Any nonzero last coefficient \(a_4\) forces \(H(a)\ge |a_4|T_4\) on the first interval; if \(a_4=0\), the triple optimum is \(T_3>T_4\) (again termwise, comparing the reciprocal differences of their defining intervals). Thus \(T_4\) is the exact optimum among all fixed balanced integer markers on these four dilations. A shared exterior square at all four rows therefore has
\[
             \log p\le(0.54770987667\ldots+o(1))n.
\]

As one useful limit on this method, for any finite integer dilation bank contained in \(1,2,\ldots,k\), a nonzero balanced relation has largest supported multiplier \(j\ge2\). Its floor sum on \((1/j,1/(j-1))\) is exactly the nonzero last coefficient. The weight of this interval in (6) is \(\psi(1/(j-1))-\psi(1/j)>1\): the \(m=0\) term is exactly one and all others are positive. Thus the leading height coefficient of a fixed nonzero balanced marker on such a bank always exceeds one, even if arbitrary many fixed row multipliers are permitted. This is a barrier for this particular relation-height method, not a lower bound on the true largest common owner. In all cases the displayed estimates exclude only sufficiently high **shared** exterior owners, and leave isolated fixed-shift squares open.
