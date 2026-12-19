# A wider prime-free endpoint band for shifted factorials

This is an unconditional local exclusion, not a squarefreeness theorem or a solution of Erdős #1102.

Fix a nonzero integer \(c\) and an integer \(e\ge1\). Use odd indices if \(c=1\), even indices if \(c=-1\), and either fixed parity if \(|c|\ge2\). Put
\[
F(S)=\tfrac14 S^2(\log S-\tfrac32),\qquad
F(G_*(x))=\tfrac x2(\log x-1),
\]
taking the large positive solution for sufficiently large \(x\). For each fixed \(0\le\kappa<4\sqrt2/(5\pi)\), at least
\[
\left(\frac{2\sqrt2}{5\pi}-\frac{\kappa}{2}+o(1)\right)
X^{3/4}\log X
\]
integers \(n\le X\) of the chosen parity have **no** prime \(p\) with
\[
n<p\le n+G_*(n)+\kappa n^{1/4}\log n,\qquad p^e\mid n!+c .
\]
In particular \(e=1\) rules out all prime divisors in the stated band on those rows. Any fixed starting convention for the finitely many small rows is immaterial.

### 1. Complement budget

Write \(G(x)=G_*(x)+\kappa x^{1/4}\log x\). Differentiating the implicit equation gives \(G_*(x)\sim2\sqrt x\) and \(G'(x)\sim1/\sqrt x\). Choose one witness \(p\) for each bad row. Its complement \(s=p-1-n\) has the chosen parity, apart from irrelevant small primes. Wilson's theorem and \(n!\equiv-c\pmod p\) give \(p\mid A_s:=c\,s!-(-1)^s\). Our parity choices ensure \(A_s\ne0\). Each prime can be charged at most once to the same \(s\), as \(n=p-1-s\).

For an endpoint \(Y\), let \(S=S(Y)\) be the largest integer of that parity at most \(G(Y)-1\). The total logarithmic capacity \(C(Y)=\sum_{0\le s\le S,\;s\equiv S\bmod2}\log|A_s|\) is \(F(S)+O_c(S\log S)\) by Stirling and Riemann summation. The mass \(L(Y)=\sum_{n\le Y,\;n\equiv S\bmod2}\log n\) is \(\frac Y2(\log Y-1)+O(\log Y)\). Uniformly for \(Y\sim X\),
\[
C(Y)-L(Y)=(\kappa/2+o(1))X^{3/4}(\log X)^2.
\]
Indeed \(S=G(Y)+O(1)\) and \(F'(G_*(Y))\sim \frac12\sqrt X\log X\). If the actual charge falls \(D\) below capacity then the clean rows have total log mass at least \(D-[C(Y)-L(Y)]\), since each chosen prime is greater than its row.

### 2. Prime aperture and overlap

Average over real \(Y\) uniformly in \([X-X/(\log X)^2,X]\). Number buckets by \(j\) with \(s=S(Y)-2j\), so largest complements have small \(j\). A witness in some \(j\le J=O(X^{1/4}\log X)\) has \(G(n)\ge S-2J+1\). This first implies \(n\sim X\) uniformly, since \(S-2J\sim2\sqrt X\) and \(G(x)\sim2\sqrt x\). It then gives \(Y-n\le(2J+2)(1+o(1))\sqrt X\) by the mean-value theorem. Consequently the witness belongs to
\[
[f(Y)-U,\ f(Y)],\qquad f(Y)=Y+S(Y)+1,\quad
U=(2J+2)(1+o(1))\sqrt X,
\]
absorbing the additional shift \(2J\) in the uniform error. The function \(f\) increases at least as quickly as \(Y\), so a fixed prime can belong to this interval for endpoint measure at most \(U\). Over the averaging range the union lies in an interval of length \((1+o(1))X/(\log X)^2\) around \(X\), as \(U\) and the total variation of \(S\) are both smaller order than this length. The [classical error term in the prime number theorem](https://arxiv.org/abs/2105.05317) bounds the number of primes in the containing interval by \((1+o(1)) X/(\log X)^3\). Thus the mean number of available primes is at most \((1+o(1))U/\log X\).

For two such buckets at distance \(v>0\), a common prime divides the nonzero integer
\[
\prod_{\ell=1}^{2v}(s+\ell)-1
\]
where \(s\) is the smaller complement. This follows by comparing the same-parity Wilson markers and cancelling \(c\), which is nonzero modulo all the primes in question for large \(X\). The logarithm of this integer is at most \((1+o(1))v\log X\). Its prime divisors near \(X\) therefore number at most \((1+o(1))v\). At depth \(e\) there is also a within-prime spacing condition: if \(2v\le e\), a repeat is impossible since the physical consecutive product minus one is positive and less than \(p^{2v}\), while it would have to be divisible by \(p^e\). This spacing condition is not used in the leading constant. For larger gaps the physical consecutive product depends on \(p\), so it does not give an improved count across the common primes.

### 3. Smoothing the incidence bound

Fix \(\delta>0\), let \(H=X^{1/4}\log X\), and for now consider blocks of \(B=\lfloor X^{1/4}\sqrt{\log X}\rfloor\) consecutive buckets within \([\delta H,t_0 H]\) for a fixed \(t_0\) specified below. Discard a terminal residual of length \(<B\). Write \(t=J/H\) for the largest index in a block divided by \(H\). Let \(M=M(Y)\) count all primes available up through bucket \(J\) by the aperture; its mean is at most \((2t+o(1))X^{3/4}\). Write \(x_p(j)\in\{0,1\}\) for actual chosen incidences in this block (zero outside), and \(I=\sum_{p,j}x_p(j)\).

Let \(w_\lambda\) be a lattice probability weight obtained by normalizing \(f_0(v/\lambda)\) over integers \(v\), where \(f_0(u)=\tfrac12\cos u\) on \([-\pi/2,\pi/2]\), zero elsewhere. We take \(\lambda=wX^{1/4}\) with \(w\) bounded above and away from zero. If \(K=w_\lambda*\widetilde w_\lambda\) is its autocorrelation, then
\[
K(0)=(a+o(1))/\lambda,\quad
\sum_v |v|K(v)=(b+o(1))\lambda,\quad
a=\pi/8,\quad b=\pi/4.
\]
These follow by Riemann sums: \(a=\int f_0^2\), and \(b=2\int F_0(1-F_0)\) with \(F_0=(1+\sin u)/2\) on the interval. Apply Cauchy–Schwarz to the convolution \(x_p*w_\lambda\) on \(M(B+O(\lambda))\) possible coordinates. Expanding its squared norm, the diagonal contributes \(K(0)I\); each nonzero shift \(v\) contributes at most \((1+o(1))B|v| K(v)\) by the pair estimate. Hence
\[
I^2\le M(B+O(\lambda))
\big((a+o(1))I/\lambda+(b+o(1))B\lambda\big).
\]
For fixed positive \(u,v\), the nonnegative root of \(z^2\le M(uz+v)\) is a concave increasing function of \(M\), since it is \((uM+\sqrt{u^2M^2+4vM})/2\). We can therefore bound the mean incidence by substituting the bound on mean \(M\) into that root. Normalized by \(B\sqrt X\), the resulting bound is the positive root, up to \(o(1)\), of
\[
y^2=2t(ay/w+bw).
\]
Choose \(y_t=(4t\sqrt{ab})^{2/3}\), \(w=\sqrt{a y_t/(b)}\); the root is \(y_t\). Take \(t_0=1/(4\sqrt{ab})=\sqrt2/(\pi)\), so \(y_t=(t/t_0)^{2/3}\). All errors are uniform at fixed \(\delta>0\).

### 4. Recovering clean rows

Each bucket in the blocks has logarithmic capacity \((1+o(1))\sqrt X\log X\) uniformly, since \(s\sim2\sqrt X\). Each incidence there costs \((1+o(1))\log X\). Summing mean savings over blocks and using the trivial nonnegative saving on their complement, one endpoint has capacity deficit at least
\[
\left(\int_\delta^{t_0}[1-(t/t_0)^{2/3}]\,dt-o(1)\right)
X^{3/4}(\log X)^2.
\]
The integral tends to \(2t_0/5\) as \(\delta\downarrow0\). Subtract the global excess from section 1 and divide by \(\log X\), an upper bound for the mass of each clean row. The liminf bound follows by taking \(X\to\infty\) for each fixed \(\delta\), then \(\delta\downarrow0\), and counting all the resulting rows below \(X\).

The argument does not exclude primes above the new cutoff or imply fixed-shift squarefree infinitude.

### Finite-menu versions

Let \(c_1,\ldots,c_k\) be distinct fixed nonzero shifts and choose a parity on which none of their Wilson markers vanish. Let \(m=1\) for the claim that **all shifts are clean** on the resulting rows, or \(m=k\) for the claim that **at least one shift is clean** on each resulting row. Define \(G_{k,m}\) by
\[
k F(G_{k,m}(x))=\frac{mx}{2}(\log x-1).
\]
Use the cutoff \(G_{k,m}(n)+\kappa n^{1/4}\log n\) for cleanliness, and put \(d=2\sqrt2/(5\pi)\). Then for every fixed \(0\le\kappa<2d\,m^{5/4}/k^{3/4}\), the number of these rows up to \(X\) is at least
\[
\left(d\frac{m^{3/4}}{k^{1/4}}-\frac{\kappa}{2}\sqrt{\frac{k}{m}}+o(1)\right)
X^{3/4}\log X.
\]

For \(m=1\), a failed row contributes one prime witness to any failing shift; for \(m=k\), a failed row contributes one witness to each shift, for \(m\) total. In the upper buckets a prime cannot count twice in one bucket: that would put two distinct shifts at the same row and force \(p\mid c_i-c_j\). For a bucket pair at distance \(v\), sum the pair bound over the \(k^2\) possible ordered shift labels. The congruences are now \(p\mid c_j\prod_{\ell=1}^{2v}(s+\ell)-c_i\) at the complement end. The integer is nonzero in the upper buckets for sufficiently large \(X\). The pair bound becomes \((k^21+o(1))v\).

For clarity, the rescaled constants in the same proof are as follows. The implicit cutoff is asymptotic to \(2\sqrt{m/k}\sqrt X\) and its derivative to \(\sqrt{m/k}/\sqrt X\). With \(J=tH\) the prime mean is bounded by \((2t\sqrt{k/m}+o(1))X^{3/4}\). The normalized bucket capacity is \(\sqrt{km}\) in units \(\sqrt X\log X\); the normalized incidence bound is \(y_t=(4t k\sqrt{k/m}\sqrt{ab})^{2/3}\), by the same quadratic optimization. The endpoint \(y_{t_0}=\sqrt{km}\) is \(t_0=(\sqrt2/(\pi))m^{5/4}/k^{3/4}\). The averaged charge saving has coefficient \(2\sqrt{km}\,t_0/5\), and the global capacity excess has coefficient \(\kappa\sqrt{km}/2\). Divide their difference by \(m\), since a failed row supplies \(m\) charges each of at least \(\log n\). This proves the stated bound. For example, two nonzero-marker shifts on the same parity admit a joint clean band with \(m=1,\ k=2\); with \(m=k\) the original implicit cutoff is retained at the cost of concluding only that some shift is clean.

### Including a parity with a zero Wilson marker

The parity restriction is only needed to keep the uncorrected budget. The same band extension, with the same constant, holds on either parity after an explicit adjustment for the endpoint markers that vanish identically. This also applies to the finite-menu formulation above.

More precisely, keep \(k,m\) as in the menu statement and now choose either parity. A zero marker can only be \(s=0,c_i=1\) or \(s=1,c_i=-1\). Fix the depth \(e\). Let \(\Theta(x)\) sum \(\log p\) over all such shift–complement pairs of the chosen parity and all primes \(p\) with \(0\le n=p-1-s\le x\) for which \(p^e\mid n!+c_i\). Ignore finitely many primes if necessary. Smooth this monotone count from above by
\[
U(x)=x^{1/2},\qquad
\overline\Theta(x)=U(x)^{-1}\int_x^{x+U(x)}\Theta(t)\,dt .
\]
Define \(G_{k,m,\Theta}\) by the large-root equation
\[
 k F(G_{k,m,\Theta}(x))=\frac{mx}{2}(\log x-1)-\overline\Theta(x).
\tag{3}
\]
Then the same finite-menu clean-row bound holds with \(G_{k,m,\Theta}\) replacing \(G_{k,m}\), without requiring nonzero markers on the chosen parity. For a single shift use \(k=m=1\).

Indeed, \(\overline\Theta\) is \(O(x)\), since its prime sets are subsets of the primes with at most a fixed multiplicity. Brun–Titchmarsh bounds each increment \(\Theta(x+U)-\Theta(x)\) by \(O(U)\) after weighting by \(\log p\). The smoothing is locally absolutely continuous, and almost everywhere its derivative equals
\[
\frac{\Theta(x+U)-\Theta(x)}{U}
+\frac{U'}{U}(\Theta(x+U)-\overline\Theta(x))=O(1).
\]
It is nondecreasing. The right side of (3) is therefore eventually increasing, the solution is asymptotic to \(2\sqrt{m/k}\sqrt x\), and its derivative is \((1+o(1))\sqrt{m/k}/\sqrt x\) almost everywhere. This suffices for the aperture comparison via integration of the derivative, in place of the mean-value theorem. Assign any chosen witnesses from zero markers to the separate budget \(\Theta(Y)\); all nonzero markers have total capacity \(kF(S(Y))+O(\sqrt X\log X)\). Since \(\Theta(Y)\le\overline\Theta(Y)\), the excess of these budgets together over the required row mass is at most \((\kappa\sqrt{km}/2+o(1))X^{3/4}(\log X)^2\), by (3). In the top blocks the complements grow, so none of their markers is zero; the overlap and smoothing savings are entirely unchanged. This gives the asserted lower bound.

For \(e=1\), if \(b\) denotes the number of zero markers from the chosen menu and parity, then \(\overline\Theta(x)=(b+o(1))x\) by the prime number theorem and Wilson. Thus the adjusted baseline has the expansion
\[
G_{k,m,\Theta}(x)=2\sqrt{m/k}\sqrt x+
2\sqrt{m/k}\left(1-\log(2\sqrt{m/k})-\frac bm\right)
\frac{\sqrt x}{\log x}
+o(\sqrt x/\log x).
\]
This expansion describes the correction's scale; it cannot replace the implicit cutoff in (3) at the finer \(x^{1/4}\log x\) scale without a stronger error bound. For \(e\ge2\) the zero-marker count can be a proper subset; the formula (3) requires no claim about its frequency.
