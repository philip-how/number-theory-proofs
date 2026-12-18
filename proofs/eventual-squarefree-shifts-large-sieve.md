# Most shifts of powers of two have a square witness in every long block

Let \(G(Y,H)\) count integers \(c\in[1,Y]\) for which **some** block of \(H\) consecutive positive exponents consists entirely of squarefree values of \(2^n+c\). Put \(X=\min(Y,H)\). Then unconditionally
\[
 G(Y,H)\ll Y X^{-0.255}\log X .
 \tag{A}
\]
A simpler estimate, using only the global ordinary-prime density and the multiplicative-order theorem, is the following bound for large \(X\):
\[
 G(Y,H)\ll
 \frac{Y\log X}{X^{1/4}}
 \exp\!\left(-\frac{\log X}{4\sqrt{\log\log X}}\right).
 \tag{1}
\]
In particular all but \(O(Y^{0.745}\log Y)\) of the shifts up to \(Y\) have a square divisor in every block of \(Y\) exponents. The witness can be taken to be an odd prime \(p\le\sqrt X\), depending on \(c\), which in fact recurs periodically. Consequently the same bound with \(X=Y\) applies to the count of eventually-squarefree shifts. The same estimates hold uniformly in any interval of \(Y\) consecutive integer shifts, because the large sieve is uniform in the initial point. This does **not** prove that there are no such shifts, or settle the different question of infinitely many squarefree values for a particular shift.

## Ordinary primes supply full congruence classes

For an odd prime \(p\), put \(d_p=\operatorname{ord}_p(2)\). Call \(p\) ordinary if \(p^2\nmid 2^{p-1}-1\). Then the order of \(2\bmod p^2\) is \(p d_p\): \(d_p\mid p-1\), and \(2^{d_p}\equiv1\bmod p\) but not modulo \(p^2\), so this follows immediately by expanding its powers. Hence every unit residue modulo \(p^2\) lying above the subgroup \(\langle2\bmod p\rangle\) is attained by \(2^n\). If \(c\bmod p\) belongs to \(-\langle2\bmod p\rangle\), one exponent class modulo \(p d_p\) gives \(p^2\mid 2^n+c\).

For \(p\le\sqrt X\) this period is at most \(H\), so the shifts counted by \(G(Y,H)\) must avoid \(d_p\) residue classes modulo each such ordinary prime. This works for blocks at any starting exponent, not just the initial block.

## A prime-modulus large sieve

Put \(Q=\lfloor\sqrt X\rfloor\). The prime-modulus part of the [Montgomery–Selberg large sieve](https://people.math.ethz.ch/~kowalski/principle-large-sieve.pdf) gives
\[
 G(Y,H)\le \frac{Y+Q^2}{\displaystyle\sum_{\substack{p\le Q\\p\ {\rm ordinary}}} d_p/(p-d_p)} .
\]
For instance, this version follows by applying Cauchy–Schwarz to the counts of allowable residue classes at each \(p\) and then the additive large sieve for the reduced fractions with prime denominators.

The [base-2 ordinary-prime density bound](non-wieferich-density-optimized-fourth-digit.md) gives lower relative density at least \(0.3359221\), so \(\gg Q/\log Q\) ordinary primes lie in \((Q/4,Q]\) by the prime number theorem. By [Erdős–Murty, as stated with the variable exponent by Agrawal–Pollack, equation (1)](https://arxiv.org/pdf/2006.15200#page=2), all but \(o(Q/\log Q)\) primes up to \(Q\) satisfy \(d_p>p^{1/2+1/\sqrt{\log\log p}}\). The two properties therefore hold together at \(\gg Q/\log Q\) primes in this wide interval. Summing \(d_p/p\) there gives a denominator
\[
 \gg \frac{Q^{1/2}}{\log Q}
      \exp\!\left(\frac{\log Q}{2\sqrt{\log\log Q}}\right)
\]
for large \(Q\). Since \(Q^2\le X\le Y\), this gives (1) after weakening the exponential constant. The fixed square-root form of the order theorem alone would give \(O(Y X^{-1/4}\log X)\).


## The stronger unconditional exponent

Here we use the weighted ordinary-prime inequality from [the optimized fourth-digit determinant](non-wieferich-density-optimized-fourth-digit.md), not an assertion about independence between the ordinary condition and the order. In its normalized scale \(T\) the weight \(v(p/T)\) is nonnegative, supported on \([1/11,1]\), and
\[
\sum_{p\ {\rm ordinary}}v(p/T)\log p
 \ge (\delta_0+o(1))T\int_0^1v(t)\,dt,
 \qquad \delta_0=0.4745595 .
\]
Integrate over \(T\in[Q/R,Q]\) against \(dT/T^2\), with \(R>1\) fixed and large. A prime contributes at most \((\log p)/p\int v\). Hence on \([Q/(11R),Q]\), weighted by \((\log p)/p\), the ordinary proportion is at least
\(\delta_0\log R/\log(11R)-o(1)\). The weight denominator is \(\log(11R)+o(1)\) by the prime number theorem. We will show that the same weighted interval has proportion \(>1-\delta_0\), with a fixed margin as \(R\to\infty\), of primes whose predecessor has a prime factor greater than \(p^{0.510}\).

Write \(a(p)=\log P^+(p-1)/\log p\), let \(\beta=0.510\), and denote \(B_\beta=\{a(p)>\beta\}\). The weighted mean of \(a(p)\mathbf1_{a(p)>1/2}\) is \(1/2+o(1)\). This holds even in each fixed-ratio box: the total logarithmic mass is \(1+o(1)\), the mean below the square-root cutoff is \(1/2+o(1)\) by Bombieri–Vinogradov up to \(p^{1/2-\varepsilon}\) and ordinary Brun–Titchmarsh in the remaining thin strip, and prime powers beyond the cutoff have negligible mean. For the last assertion, prime powers \(q^k>\sqrt{x}/O(1)\) with \(k\ge2\) have negligible reciprocal sum and only \(O(\sqrt{x}\log x)\) possible moduli below \(x\). Alternatively their truncated mean below the cutoff follows directly from the convergent sum of \(\log q/\varphi(q^k)\) for \(k\ge2\).

We bound the cumulative logarithmic mass in the strip from \(1/2\) to \(\beta\) by \((J+o(1))x\) for \(p\le x\), where \(J<0.01987\). This uses [Xi, Lemma 3.2](https://www.impan.pl/shop/en/publication/transaction/download/product/92216), in the form
\[
 \pi(x;q,1)\le (C(t)+o(1))\,\frac{x}{\varphi(q)\log x},
 \qquad t=\frac{\log q}{\log x},
\]
apart from a negligible average exceptional set for \(x^{1/2}\le q\le x^\beta\). In the displayed formula of that lemma a convenient bound on \(C(t)\), for \(1/2\le t\le0.510\), is
\[
 U(t)=1+\operatorname{logit}(7/16)-\operatorname{logit}(3(1-t)/5)
             +\operatorname{logit}(t)
     +\frac{(B_t/A_t-1)^3}{6B_t},
\quad A_t=(5-8t)/6,\quad B_t=3(1-t)/5,\quad \operatorname{logit}(z)=\log(z/(1-z)).
\]
For the first two integrals use Buchstab's \(w\le1\). On the support of the triple integral, \(1-t_1-t_2-t_3\ge t_3\); with \(A=A_t\), \(B=B_t\), bound its integrand by \(B^2/(t_1t_2t_3)^2\) and integrate on the ordered part of \([A,B]^3\). This gives the final term in \(U\). The increasing function \(U\) has upper right Riemann sum with mesh \(10^{-4}\) less than \(0.01987\) over \([1/2,0.510]\); equivalently the finite inequality is \(10^{-4}\sum_{i=1}^{100}U(1/2+i10^{-4})<0.01987\), verifiable by logarithm series with geometric tails. For \(q\ge\sqrt{x}\) summing Xi's estimate against \(\log q\) gives this integral by the prime number theorem. The portion \(\sqrt p<q<\sqrt{x}\) contributes \(o(x)\): on \(p\in(y/2,y]\), \(y\ge\sqrt x\), the \(\log q/q\) sum is \(O(1+\log(x/y))\), and ordinary Brun–Titchmarsh gives \(O(y(1+\log(x/y))/\log y)\); sum dyadically and discard \(p<\sqrt x\). Thus partial summation on \([Q/(11R),Q]\) bounds the strip's weighted mean by \(J(1+1/\log(11R))+o(1)\).

For the key improvement over subtracting an unweighted strip count, use a covariance bound. In a fixed-ratio box at \(x\), let
\[
 Z_p=\sum_{\substack{q\mid p-1,\ q\ \mathrm{prime}\\q\le x^\theta}}
                   \min(\log q/\log x,c_0),\qquad
 \theta=0.266,\quad c_0=0.163 .
\]
Its mean is \(\mu=c_0(1+\log(\theta/c_0))\). Its variance is at most \(V+o(1)\), where
\[
 V=c_0^2(1/2+\log(\theta/c_0))
   +\left(\frac{2}{1-2\theta}-1\right)
    \left(\frac{c_0}{1/2-\theta}\right)^2
    \frac{(2\theta-1/2)^2}{2}.
\]
The diagonal term is the integral of the squared clipping weight against \(dt/t\). For distinct \(q,q'\), Bombieri–Vinogradov supplies the independent main term up to \(qq'\le x^{1/2}/(\log x)^B\). Over the remaining triangle \(t+t'>1/2\) use individual Brun–Titchmarsh, of relative factor at most \(2/(1-2\theta)+o(1)\); both coordinates there are at least \(1/2-\theta\). The logarithmic boundary strip costs \(o(1)\). These same mean and variance bounds transfer to the weight \((\log p)/p\) on any fixed-ratio box, by subdivision into finer fixed-ratio boxes and partial summation; the parameters based on \(x\) can equivalently be based on \(p\), at cost \(o(1)\).

On \(B_\beta\), \(Z_p\le1-a(p)+o(1)\) since no included factor can be the largest one. For its weighted fraction \(b\), Cauchy–Schwarz therefore gives
\[
 \frac12-J(1+1/\log(11R))-o(1)
   \le (1-\mu)b+\sqrt{Vb(1-b)}.
\]
The right-hand side increases on \(0\le b\le1-\delta_0\). At \(b=1-\delta_0\), its gap below \(1/2\) is greater than \(0.01993\) (here \(\mu=0.2428286156\ldots\), \(V=0.0271098186\ldots\)). Since \(J<0.01987\), choose \(R\) sufficiently large and fixed. This forces a fixed positive excess over \(1-\delta_0\), more than the loss in the ordinary proportion \(\delta_0\log R/\log(11R)\).

Finally, except at \(o(Q/\log Q)\) primes in the interval, the large prime \(q>p^\beta\) of \(p-1\) at a prime of \(B_\beta\) divides \(d_p\). If it does not, then \(d_p\le (p-1)/q=O(Q^{1-\beta})\), and the exceptional primes divide \(\prod_{d\le C Q^{1-\beta}}(2^d-1)\) of logarithm \(O(Q^{2-2\beta})\). Thus at least \(\gg Q/\log Q\) primes in this interval are both ordinary and have \(d_p\gg Q^\beta\). In the prime-modulus large sieve above, their contribution to the denominator is \(\gg Q^\beta/\log Q\), proving (A).

## Many distinct witnesses at the same exceptional-set cost

In fact, except for \(O(Y X^{-0.255}\log X)\) shifts, there are \(\gg X^{0.255}/\log X\) distinct ordinary primes \(p\) comparable to \(\sqrt X\), each of which witnesses a square in **every** block of length \(H\). Different primes may hit different exponents in the block. Use just the primes in the last paragraph of the proof of (A), let \(f_p(c)=\mathbf1_{c\bmod p\in-\langle2\rangle}-d_p/p\), and set \(\mu=\sum_p d_p/p\gg Q^{0.510}/\log Q\). The zero constant Fourier coefficient of \(f_p\) and Parseval give
\[
 \sum_{h=1}^{p-1}|\widehat f_p(h)|^2
    =(d_p/p)(1-d_p/p)\le d_p/p .
\]
The frequencies \(h/p\) across these primes are all distinct and separated modulo 1 by at least \(1/Q^2\). Thus the dual additive large sieve bounds the sum over \(c\) in an interval of length \(Y\) of \(\lvert\sum_p f_p(c)\rvert^2\) by \(O((Y+Q^2)\mu)\). At most \(O(Y/\mu)\) shifts have fewer than \(\mu/2\) witnesses, as asserted.

For a fixed progression \(n=n_0+Rt\), the same proof applies with \(d_p'=\operatorname{ord}_p(2^R)=d_p/\gcd(d_p,R)\) and the allowable witnessing residue coset \(-2^{n_0}\langle 2^R\rangle\bmod p\). For \(p\nmid R\) the order modulo \(p^2\) is \(pd_p'\) and every lift of that coset is hit. For fixed \(R\), uniformly over \(n_0\), this gives the same powers of \(X\) for blocks of \(H\) consecutive progression indices, with constants allowed to depend on \(R\). For all residue classes \(n_0\bmod R\) simultaneously use the union bound.

## Longer shift intervals: higher moments and an exponential estimate

The dual large sieve is convenient when the interval length \(Y\) and block length \(H\) are comparable. For a much longer shift interval, CRT yields a stronger bound. Let \(Q\le\sqrt H\) be large and take the same ordinary prime set comparable to \(Q\), with \(\mu=\sum_p d_p/p\gg Q^{0.510}/\log Q\). For every fixed integer \(k\ge1\) the proportion of shifts for which fewer than \(\mu/2\) of these primes witness a square in every \(H\)-block is
\[
 \ll_k \mu^{-k}+Q^{2k}/Y.
\]
To prove this, expand the \(2k\)-th power of the centered witness count \(\sum_p f_p(c)\). In one term the distinct prime moduli have product \(P\le Q^{2k}\). The average over a full period is the product of its one-prime averages. Since the absolute average of each individual factor \(f_p^j\) is at most \(2d_p/p\), the average over an arbitrary interval of length \(Y\) differs from the product average by at most
\(2(P/Y)\prod_{p\ {\rm distinct}}(2d_p/p)\): tile by full periods and bound the leftover by the absolute sum over a period. Summing the errors gives \(O_k((Q^{2k}/Y)(1+\mu)^{2k})\). The full-period contribution to the moment is that of independent centered Bernoulli variables; only terms in which every prime appears at least twice survive, giving \(O_k((1+\mu)^k)\). Markov proves the assertion. For \(Q=\lfloor\sqrt H\rfloor\) and, for example, \(Y\ge H^{(1+0.255)k}\), the resulting exceptional proportion is \(O_k(H^{-0.255k}(\log H)^k)\).

If \(Y\ge\exp(2Q)\), the full product of the prime moduli is at most \(Y\) by the prime number theorem. On a full period the witness indicators are exactly independent, and the Bernoulli Chernoff lower-tail bound is \(\exp(-\mu/8)\) for fewer than \(\mu/2\). An arbitrary interval of length \(Y\) can contain at most one extra period's worth of such residue classes beyond its complete periods. Thus its exceptional proportion is at most \(2\exp(-\mu/8)\). Again this is a moving-shift statement, not a criterion deciding a given fixed shift.

## Rational numerical certificate

Here is a certificate for both strict numerical inequalities used in (A). The function \(U\) increases on the short strip: \(-\operatorname{logit} B_t\), \(\operatorname{logit}t\), \(B_t/A_t\), and \(1/B_t\) all increase, with \(B_t/A_t>1\). Thus the right sum bounds its integral. The log series below uses \(2\operatorname{arctanh}(z)\) and bounds the absolute tail by its first omitted numerator over the smallest remaining denominator, times the geometric factor.

~~~python
from fractions import Fraction as F
from math import ceil

def log_bounds(z):
    s = 2 * sum(z**(2*k+1) / (2*k+1) for k in range(20))
    error = 2*abs(z)**41 / (41*(1-z*z))
    return s-error, s+error

def upper_logit(x):
    return log_bounds(2*x-1)[1]

scale = 10**12
total = 0
for i in range(1, 101):
    t = F(5000+i, 10000)
    A, B = (5-8*t)/6, F(3,5)*(1-t)
    upper = (1 + upper_logit(F(7,16)) + upper_logit(1-B)
             + upper_logit(t) + (B/A-1)**3/(6*B))
    total += ceil(scale*upper)
assert total == 198664123526601
assert F(total, 10000*scale) < F(1987, 100000)

theta, c0, b = F(266,1000), F(163,1000), F(5254405,10**7)
low, high = log_bounds((theta-c0)/(theta+c0))
mu_low = c0*(1+low)
V_upper = (c0*c0*(F(1,2)+high)
           + (2/(1-2*theta)-1)*(c0/(F(1,2)-theta))**2
             * (2*theta-F(1,2))**2/2)
margin = F(1,2) - F(1993,100000) - (1-mu_low)*b
assert margin > 0 and margin**2 > V_upper*b*(1-b)
~~~

## An optional exponent improvement using the prime-predecessor law

If one uses the claimed [Poisson–Dirichlet law for prime predecessors, Theorem 1.1](https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026) as an additional input, then for every fixed
\[
 \tfrac12<\beta<\exp(-(1-\delta_0))
\]
one obtains \(G(Y,H)\ll_\beta Y X^{-\beta/2}\log X\). Indeed the law gives relative density \(-\log\beta\) to the primes whose predecessor has a prime factor \(q>p^\beta\): above \(\beta>1/2\) there is at most one such factor and the Poisson–Dirichlet intensity is \(dt/t\). By partial summation this is also their limiting \((\log p)/p\)-weighted proportion on each fixed wide interval \([Q/(11R),Q]\). Choose \(R\) large enough that this fraction and the weighted ordinary-prime lower bound \(\delta_0\log R/\log(11R)\) sum to more than 1. On the intersection, discard the \(o(Q/\log Q)\) primes at which \(q\) does not divide \(d_p\), using the divisor-product argument above. The same large sieve proves the improvement (also in the many-witness conclusion). Neither (A) nor (1) uses this preprint.
