# Cofactor resonance for factorials and powers

*AI-assisted proof note.* These results concern square-divisor owners in specified windows. They do not show squarefreeness of any fixed shift.

## Exponentially wide exclusion windows for a shifted power

Fix \(q\ge2\), \(c\in\mathbb Z\) with \(\gcd(c,q)=1\), and put \(N=q^n\). Fix positive algebraic \(\lambda_i\), positive rational \(\theta_i\), positive integral \(e_i\), and real \(0\le\gamma_i<\theta_i\), for a finite list of indices. Set
\[
 \sigma=\sum_i e_i\theta_i,\qquad \eta=\min_i(\theta_i-\gamma_i).
\]
If \(0<1-\sigma<\eta\), then for all sufficiently large \(n\) there do not exist pairwise coprime positive integers \(x_i\) with
\[
 |x_i-\lambda_i N^{\theta_i}|\le N^{\gamma_i}
 \quad\text{for all }i,\qquad
 \prod_i x_i^{e_i}\mid N+c .
\]
No primality is required of the \(x_i\). The bound on “sufficiently large” is ineffective in general.

To prove this, suppose such a configuration exists and put \(K=(N+c)/\prod_i x_i^{e_i}\). Relative expansion gives
\[
 K=\Lambda N^{1-\sigma}(1+O(N^{-\eta})),
 \qquad \Lambda=\prod_i\lambda_i^{-e_i}.
\]
Here \(\eta<1\) because \(\sigma<1\), so the term \(c/N\) is harmless. Let \(D=q^{\lfloor(1-\sigma)n\rfloor}\). On each residue class of \(n\) modulo the denominator of \(1-\sigma\), the quotient \(K/D\) approximates the fixed positive algebraic number \(\alpha=\Lambda q^{\{(1-\sigma)n\}}\) with error \(O(N^{-\eta})\). The quotient is in lowest terms, because \(K\mid N+c\) and \(\gcd(q,c)=1\). All prime factors of \(D\) belong to the fixed set of primes dividing \(q\), and the error is at most \(D^{-1-\epsilon}\) for some \(\epsilon>0\) and sufficiently large \(n\), by the strict inequality in the hypothesis.

If \(\alpha\) is irrational, [Ridout's theorem](https://doi.org/10.1112/S0025579300001182) gives only finitely many such reduced fractions with denominators on that fixed support. If \(\alpha=u/v\) is rational, nonzero error is at least \(1/(vD)\), and exact equality cannot recur as the reduced denominators grow. In particular the rational case is effective.

For a single square divisor owner, take \(\theta\) to be any fixed rational in \((1/3,1/2)\) and \(e=2\). For every fixed positive algebraic \(\lambda\) and every \(0<\epsilon<3\theta-1\), the interval
\[
 |x-\lambda N^\theta|\le N^{3\theta-1-\epsilon}
\]
contains no integer \(x\) with \(x^2\mid N+c\), for sufficiently large \(n\). For example \(\theta=2/5\) gives absolute radius \(N^{1/5-\epsilon}\). As a two-owner example, one square owner at cubic-root scale and another at seventh-root scale cannot coexist if the absolute width exponents are strictly below \(2/7\) and \(2/21\), respectively. A finite choice of fixed algebraic multipliers can be treated by taking the maximum of the finitely many thresholds.

## Exact resonance for factorials

Now put \(N=n!\) and fix the shift \(c\). Keep fixed positive rational \(\theta_i\) and fixed positive integral \(e_i\), with \(\sum_i e_i\theta_i=1\). Allow moving scales \(\lambda_i=(a_i/b_i)^{1/m_i}\), where the positive integers \(a_i,b_i\) are polynomially bounded in \(n\) and \(m_i>0\) are fixed integers. Allow absolute errors \(|x_i-\lambda_i N^{\theta_i}|\le n^H\) for fixed \(H\). If pairwise coprime \(x_i\) satisfy \(\prod_i x_i^{e_i}\mid N+c\), then for all sufficiently large \(n\) the exact image is forced:
\[
 \frac{N+c}{\prod_i x_i^{e_i}}=\prod_i \lambda_i^{-e_i}\quad\text{and this is an integer}.
\]
Indeed the integer on the left differs from the right by at most \(n^{O(1)}N^{-\min_i\theta_i}\). A fixed power \(L\) of the right side is rational of polynomial height, as is the same power of the left side. If the two are unequal, separation of distinct rationals gives a polynomial lower bound on their difference; the mean-value theorem for the \(L\)-th power gives a polynomial lower bound before taking powers as well. The factorial error is smaller than every polynomial lower bound. This contradiction proves exact equality.

For example, fix \(a>0\) and \(c\ne0\), and take prime denominators \(b\le n^H\) all coprime to \(ac\) in quartic centres \((a n!/b)^{1/4}\). Across the union of their polynomial-width windows, there is at most one distinct prime \(p\) with \(p^2\mid n!+c\), provided the permitted denominators also satisfy \(b\le n\). In fact two distinct primes near centres with denominators \(b_1,b_2\) require the integer \(\sqrt{b_1b_2}/a\). This is impossible if the denominators differ, and if they coincide then \(b_1/a\) is an integer only for \(a=1\). Exact resonance would give \(b_1\mid n!+c\), contrary to \(b_1\le n\) and \(b_1\nmid c\). There is no prescribed quotient digit in this conclusion. For polynomially bounded denominators above \(n\), the different-denominator exclusion still holds. The same exact balancing rule applies, for instance, to one square owner in a cubic-root window and another in a sixth-root window.

## Effective windows at rational centres, including the cube-root boundary

Fix \(q\ge2\), \(c\ne0\), integers \(d,u,e\) with \(u\ge1,\ e\ge2,\ d\ge eu\), and a positive rational \(\lambda\). Write \(n=dj+n_0\), \(0\le n_0<d\), and \(y=q^j\). Set
\[
 h=\left\lfloor d/u\right\rfloor-e,\qquad
 \beta=\frac{(h+e+1)u-d}{h+1}>0.
\]
There is a sufficiently small effective constant \(\epsilon>0\) such that no integer \(x\) with \(|x-\lambda y^u|\le\epsilon y^\beta\) has \(x^e\mid q^n+c\), for all sufficiently large \(j\). This version does not need \(\gcd(c,q)=1\). For example, with \(d=3,u=1,e=2,\lambda=1\), the excluded radius is a constant times \(y^{1/2}\), of order \(q^{n/6}\), at the phase-specific cube-root centre \(q^{\lfloor n/3\rfloor}\). If \(3\mid n\) this centre is exactly \((q^n)^{1/3}\).

Put \(w=x-\lambda y^u\). Truncating the binomial expansion of \((1+w/(\lambda y^u))^{-e}\) at degree \(h\) gives the rational polynomial part
\[
 T(y,w)=\frac{q^{n_0}}{\lambda^e}
 \sum_{i=0}^h(-1)^i\binom{e+i-1}{i}
 \left(\frac{w}{\lambda}\right)^i y^{d-(e+i)u}.
\]
All exponents of \(y\) are nonnegative, and \(w\) has denominator dividing the fixed denominator of \(\lambda\). Thus the values of \(T\) have bounded denominator. The difference \((q^n+c)/x^e-T(y,w)\) consists of the Taylor remainder plus \(c/x^e\). For \(|w|\le\epsilon y^\beta\) its absolute value is at most a constant times \(\epsilon^{h+1}+o(1)\); this follows from the definition of \(\beta\) and a uniform Taylor bound on \(|w/(\lambda y^u)|\le1/4\). Choose \(\epsilon\) so that this is smaller than the reciprocal of the fixed common denominator.

The difference is never zero for large \(j\). If \(w=0\) this follows from \(c\ne0\). Otherwise the Taylor remainder has magnitude \(\asymp |w|^{h+1}y^{d-(h+e+1)u}\), by the real Lagrange remainder with derivative bounded away from zero in the fixed Taylor interval. Since nonzero \(|w|\) is bounded below, this dominates \(c/x^e=O(y^{-eu})\), as \(d-(h+1)u\ge u\). A nonzero difference that small prevents the quotient from being an integer. This proves the effective exclusion, without using Ridout.
