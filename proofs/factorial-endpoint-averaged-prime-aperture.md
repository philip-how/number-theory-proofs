# A wider prime-free endpoint band for shifted factorials

This is an unconditional local exclusion, not a squarefreeness theorem or a solution of Erdős #1102.

Fix a nonzero integer \(c\) and an integer \(e\ge1\). Use odd indices if \(c=1\), even indices if \(c=-1\), and either fixed parity if \(|c|\ge2\). Put
\[
F(S)=\tfrac14 S^2(\log S-\tfrac32),\qquad
F(G_*(x))=\tfrac x2(\log x-1),
\]
taking the large positive solution for sufficiently large \(x\). Set \(\rho=\min(1,2/e)\). For each fixed \(0\le\kappa<4\sqrt2/(5\pi\sqrt\rho)\), at least
\[
\left(\frac{2\sqrt2}{5\pi\sqrt\rho}-\frac{\kappa}{2}+o(1)\right)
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
where \(s\) is the smaller complement. This follows by comparing the same-parity Wilson markers and cancelling \(c\), which is nonzero modulo all the primes in question for large \(X\). The logarithm of this integer is at most \((1+o(1))v\log X\). Its prime divisors near \(X\) therefore number at most \((1+o(1))v\). Alternatively, if both contacts are chosen witnesses at depth \(e\), the ratio of the two physical factorials is a consecutive product at rows near \(X\). The product minus one is nonzero and divisible by \(p^e\), because \(p\nmid c\) and both factorials equal \(-c\) modulo \(p^e\). Its logarithm is at most \((2+o(1))v\log X\). Combining the estimates gives at most \((\rho+o(1))v\) common chosen primes per pair, uniformly.

### 3. Smoothing the incidence bound

Fix \(\delta>0\), let \(H=X^{1/4}\log X\), and for now consider blocks of \(B=\lfloor X^{1/4}\sqrt{\log X}\rfloor\) consecutive buckets within \([\delta H,t_0 H]\) for a fixed \(t_0\) specified below. Discard a terminal residual of length \(<B\). Write \(t=J/H\) for the largest index in a block divided by \(H\). Let \(M=M(Y)\) count all primes available up through bucket \(J\) by the aperture; its mean is at most \((2t+o(1))X^{3/4}\). Write \(x_p(j)\in\{0,1\}\) for actual chosen incidences in this block (zero outside), and \(I=\sum_{p,j}x_p(j)\).

Let \(w_\lambda\) be a lattice probability weight obtained by normalizing \(f_0(v/\lambda)\) over integers \(v\), where \(f_0(u)=\tfrac12\cos u\) on \([-\pi/2,\pi/2]\), zero elsewhere. We take \(\lambda=wX^{1/4}\) with \(w\) bounded above and away from zero. If \(K=w_\lambda*\widetilde w_\lambda\) is its autocorrelation, then
\[
K(0)=(a+o(1))/\lambda,\quad
\sum_v |v|K(v)=(b+o(1))\lambda,\quad
a=\pi/8,\quad b=\pi/4.
\]
These follow by Riemann sums: \(a=\int f_0^2\), and \(b=2\int F_0(1-F_0)\) with \(F_0=(1+\sin u)/2\) on the interval. Apply Cauchy–Schwarz to the convolution \(x_p*w_\lambda\) on \(M(B+O(\lambda))\) possible coordinates. Expanding its squared norm, the diagonal contributes \(K(0)I\); each nonzero shift \(v\) contributes at most \((\rho+o(1))B|v| K(v)\) by the pair estimate. Hence
\[
I^2\le M(B+O(\lambda))
\big((a+o(1))I/\lambda+(\rho b+o(1))B\lambda\big).
\]
For fixed positive \(u,v\), the nonnegative root of \(z^2\le M(uz+v)\) is a concave increasing function of \(M\), since it is \((uM+\sqrt{u^2M^2+4vM})/2\). We can therefore bound the mean incidence by substituting the bound on mean \(M\) into that root. Normalized by \(B\sqrt X\), the resulting bound is the positive root, up to \(o(1)\), of
\[
y^2=2t(ay/w+\rho bw).
\]
Choose \(y_t=(4t\sqrt{a\rho b})^{2/3}\), \(w=\sqrt{a y_t/(\rho b)}\); the root is \(y_t\). Take \(t_0=1/(4\sqrt{a\rho b})=\sqrt2/(\pi\sqrt\rho)\), so \(y_t=(t/t_0)^{2/3}\). All errors are uniform at fixed \(\delta>0\).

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
Use the cutoff \(G_{k,m}(n)+\kappa n^{1/4}\log n\) for cleanliness, and put \(d=2\sqrt2/(5\pi\sqrt\rho)\). Then for every fixed \(0\le\kappa<2d\,m^{5/4}/k^{3/4}\), the number of these rows up to \(X\) is at least
\[
\left(d\frac{m^{3/4}}{k^{1/4}}-\frac{\kappa}{2}\sqrt{\frac{k}{m}}+o(1)\right)
X^{3/4}\log X.
\]

For \(m=1\), a failed row contributes one prime witness to any failing shift; for \(m=k\), a failed row contributes one witness to each shift, for \(m\) total. In the upper buckets a prime cannot count twice in one bucket: that would put two distinct shifts at the same row and force \(p\mid c_i-c_j\). For a bucket pair at distance \(v\), sum the pair bound over the \(k^2\) possible ordered shift labels. The congruences are now \(p\mid c_j\prod_{\ell=1}^{2v}(s+\ell)-c_i\) at the complement end, and \(p^e\mid c_i\prod_{\ell=1}^{2v}(n+\ell)-c_j\) at the physical end with labels ordered by the corresponding indices. The integers are nonzero in the upper buckets for sufficiently large \(X\). The pair bound becomes \((k^2\rho+o(1))v\).

For clarity, the rescaled constants in the same proof are as follows. The implicit cutoff is asymptotic to \(2\sqrt{m/k}\sqrt X\) and its derivative to \(\sqrt{m/k}/\sqrt X\). With \(J=tH\) the prime mean is bounded by \((2t\sqrt{k/m}+o(1))X^{3/4}\). The normalized bucket capacity is \(\sqrt{km}\) in units \(\sqrt X\log X\); the normalized incidence bound is \(y_t=(4t k\sqrt{k/m}\sqrt{a\rho b})^{2/3}\), by the same quadratic optimization. The endpoint \(y_{t_0}=\sqrt{km}\) is \(t_0=(\sqrt2/(\pi\sqrt\rho))m^{5/4}/k^{3/4}\). The averaged charge saving has coefficient \(2\sqrt{km}\,t_0/5\), and the global capacity excess has coefficient \(\kappa\sqrt{km}/2\). Divide their difference by \(m\), since a failed row supplies \(m\) charges each of at least \(\log n\). This proves the stated bound. For example, two nonzero-marker shifts on the same parity admit a joint clean band with \(m=1,\ k=2\); with \(m=k\) the original implicit cutoff is retained at the cost of concluding only that some shift is clean.
