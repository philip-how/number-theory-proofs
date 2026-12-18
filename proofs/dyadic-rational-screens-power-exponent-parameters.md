# Rational square-divisor screens on power-indexed exponents

*AI-assisted proof note. The theorem is about the exact limiting density of a growing rational screen, not the squarefree density of the underlying sequence.*

Fix a sign, a power \(k\ge2\), and a depth \(e\ge2\). On integer or prime parameters \(X<r\le2X\), consider \(2^{r^k}\pm3\). A true witness \(p^e\mid2^{r^k}\pm3\) is screened if
\[
         br\equiv a\bmod p,\qquad |a|\le A,\quad 1\le b\le B,\quad p\nmid b .
\]
The screen is imposed on \(r\), **not** on \(r^k\). Suppose \(A,B\ge1\) depend on \(X\), \(\max(A,B)\to\infty\), and take any fixed positive \(\epsilon\) in the following ranges:
\[
 AB\le(\log X)^{2/(3k)-\epsilon}\quad\text{for integer }r,
 \qquad
 AB\le(\log X)^{2/3-\epsilon}\quad\text{for prime }r.
\]
Then the proportion of parameters avoiding all screened witnesses tends to the limit of the exact finite true prime sieves on that parameter set. The result includes common Wieferich primes and requires no GRH. It does not assert that the finite-sieve limit is positive.

## 1. Small and intermediate primes

Put \(\xi=\mp3\), \(d_p=\operatorname{ord}_p(2)\), and say \(p\) is supporting if \(\xi\) lies in the tame subgroup. The order at depth \(e\) either remains \(d_p\) (stable), or is a multiple of \(p d_p\) (moving). A stable screened witness imposes one tame equation \(r^k\equiv \lambda\bmod d_p\) along with \(O(AB)\) possible residues modulo \(p\). A moving true witness, even without the rational restriction, imposes one equation \(r^k\equiv\lambda'\bmod p d_p\); its residue modulo \(p\) has at most \(k\) roots. The two moduli \(p,d_p\) are coprime.

For the tame equation modulo \(d\), an elementary root bound on all residues is
\[
 \rho_k(d,\lambda)\ll_k k^{\omega(d)} d^{1-1/k},
\]
and a bound on reduced residues is \(O_k(k^{\omega(d)})\). Indeed on \(q^a\) the zero target has \(q^{a-\lceil a/k\rceil}\) roots. A nonzero target of valuation \(kt<a\) reduces to the unit equation, with its unit kernel bound times \(q^{(k-1)t}\) lifts; a valuation not divisible by \(k\) gives no roots. The reduced-residue bound follows from the unit group (with a fixed additional factor for powers of 2). Another bound on all residues, useful only for endpoint errors, is \(\rho_k(d,\lambda)\le k^{\omega(d)}d/\operatorname{rad}(d)\), obtained by counting roots modulo each first prime power and allowing all later lifts.

For primes \(p\asymp P\) with \(d_p\le D\) the supporting count is \(O(\min(D^{3/2},P)/\log P)\) by the two-base relation argument in [the dyadic rational-screen note](shifted-powers-growing-rational-wild-screens.md). For integer parameters, summing root counts over dyadic order bands below and above \(D=P^{2/3}\) gives a \(P^{-2/(3k)+o(1)}\) bound for the sum of \(\rho_k(d_p,\lambda)/(p d_p)\) over supporting primes \(p\asymp P\), uniform in the labels. For prime parameters use reduced roots and the weights \(w_p=k^{\omega(p-1)}(p-1)/\varphi(p-1)\). The fourth moment over \(p\asymp P\) is \(O_k(P(\log P)^{O_k(1)})\): expand the multiplicative weight over squarefree divisors of \(p-1\), bound by counts of all integers, and use the Euler product with a bounded factor times \(1/q\) at each prime \(q\). Hölder bounds the weighted sum up to order \(D\) by \(P^{1/4}\min(D^{3/2},P)^{3/4}(\log P)^{O_k(1)}\). Divide by \(P D\) and sum over the order bands to obtain a \(P^{-2/3}(\log P)^{O_k(1)}\) bound for the reduced-root sum with denominator \(\varphi(p d_p)\). Below the split, the power of \(D\) in this calculation is \(9/8-1>0\); above it the bound decreases.

For small \(p\le X^{\delta_1}\) with fixed \(\delta_1<1/4\), the interval count or Brun–Titchmarsh uses these reciprocal tails. Above any fixed \(U\) the moving-period contribution becomes arbitrarily small as \(U\) grows. Above \(Z=c\log X\) the stable contribution with the extra factor \(O(AB)\) is negligible by the displayed ranges. Nonreduced classes for the prime parameter do not contain prime \(r>X\) at these moduli.

For intermediate primes up to \(P_0=X^{1-\delta_0}\), with fixed \(0<\delta_0<1/(k+2)\), the same length terms are power-saving. For endpoints, bound the total number of classes by
\[
 O_k\!\left(AB\sum_{p\le P_0} k^{\omega(p-1)}\frac{p-1}{\operatorname{rad}(p-1)}\right)
          \ll_{k,\gamma} AB\,P_0^{1+\gamma}
\]
for every \(\gamma>0\). The inequality follows by comparison with all integers \(m\le P_0\); the Dirichlet series of \(k^{\omega(m)}m/\operatorname{rad}(m)\) converges absolutely at \(1+\gamma\) by its Euler factors. Take \(\gamma\) small enough that this is power-saving in \(X\). This bound also applies to the moving-period class.

## 2. High primes: use the unsquared parameter

For \(p>P_0\) write \(br=a+jp\), \(z=a+j\). Then \(|z|\ll A+BX/P_0=:V\) and
\[
        p\mid \operatorname{num}\!\left(2^{z^k}-\xi^{b^k}\right),
        \qquad br=z+j(p-1).
\]
In the first congruence use \((br)^k\equiv z^k\bmod p-1\) and the actual tame equation; clear powers of 2 if needed. The marker is nonzero by multiplicative independence. There are \(O(BV)\) markers of log-height \(O_k((V+B)^k)\). For fixed \(p,b,z\) the second equation bounds the number of parameters by \(O(1+BX/p)\), even ignoring integrality and congruence savings beyond the interval length. Multiplying the marker counts, prime-divisor budgets and row counts shows that the entire high range has at most \(X^{(k+2)\delta_0+o(1)}\) incidences, hence negligible even on the prime rows. This is why the screen must involve \(r\) rather than only \(r^k\).

## 3. The exact finite-sieve limit

Let \(f_U\) avoid all true witnesses up to fixed \(U\), and add all stable true tests up to \(Z=c\log X\) to obtain \(h_{U,Z}\). The stable periods in the parameter divide \(d_p\), since the exponent is a polynomial in that parameter. Thus the initial common period is at most \(X^\theta\) for some \(\theta<1\) when \(c\) is small. Both the uniform integer-class and reduced-class means of \(f_U-h_{U,Z}\) are at most the difference between the true finite sieve means at \(U\) and \(Z\). For prime parameters this *nonnegative* difference can be bounded with Brun–Titchmarsh, while the mean of \(f_U\) uses only fixed-modulus prime asymptotics. For integer parameters just use complete periods. This is the same monotone comparison as in [the underlying screen theorem](shifted-powers-growing-rational-wild-screens.md#unconditional-logarithmic-improvement-at-every-fixed-depth).

The full rational avoidance indicator is eventually no larger than \(f_U\), because the growing menu admits every residue at each fixed prime. It is no smaller than \(h_{U,Z}\) except for the moving tail above \(U\) or stable screened tail above \(Z\), both controlled in sections 1–2. Taking \(X\to\infty\), then \(U\to\infty\), proves the assertion. The proof gives no information about the unscreened digit at a genuine isolated witness.


## Polynomial exponents beyond a pure power

Let \(P(T)\in\mathbb Z[T]\) have fixed degree \(k\ge2\) and be positive for all sufficiently large positive \(T\). The same limit holds for \(2^{P(r)}\pm3\) for integer parameters, or prime parameters, with the weaker displayed range \(AB\le(\log X)^{2/(3k)-\epsilon}\). The stronger prime-parameter range also holds for a fixed \(P(T)=cT^k+c_0\), \(c>0\), \(c_0\in\mathbb Z\).

For the high-prime branch, replace the exponent \(z^k\) of the marker by the homogenized value \(b^kP(z/b)\), which is an integer and is congruent to \(b^kP(r)\bmod p-1\). Its log-height bound is unchanged. In place of the pure-power root estimate, use
\[
 \#\{x\bmod q^a:P(x)=\lambda\bmod q^a\}
    \le k q^{a(1-1/k)+v_q(c_k)/k}
\]
when \(a>v_q(c_k)\), where \(c_k\ne0\) is the leading coefficient. Indeed, write \(s=\lceil(a-v_q(c_k))/k\rceil\). If there were \(k+1\) root classes distinct modulo \(q^s\), Lagrange interpolation at representatives \(x_i\) would give
\[
 c_k=\sum_i\frac{P(x_i)-\lambda}{\prod_{j\ne i}(x_i-x_j)}
\]
with every summand of valuation at least \(a-k(s-1)>v_q(c_k)\), a contradiction. Hence at most \(k\) such classes occur. If \(a\le v_q(c_k)\) the same bound is trivial. The extra factors at primes dividing \(c_k\) have bounded product; for endpoints the first-prime root estimate similarly loses only a bounded factor at such primes. On prime parameters the same weaker tail bound works after including the factor \(d/\varphi(d)=d^{o(1)}\). For \(cT^k+c_0\), reduce each local equation to a unit \(k\)-th-power equation after removing \(v_q(c)\) digits; this costs only a bounded product and restores the stronger prime-parameter range. No density of the unrestricted square divisors is claimed.
