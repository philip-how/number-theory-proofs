# Most dyadic translates have many recurring prime-power divisors

*AI-assisted proof note. This is an unconditional quantitative result for the complementary eventually-squarefree question in a varying shift. It does not rule out every exceptional fixed shift, and does not address fixed-shift squarefree infinitude.*

There are constants \(\delta,c_1>0\) such that, in **any** interval of \(H\) consecutive integer shifts \(c\), outside
\[
 O\!\left(H^{3/4-\delta/2}\log H\right)
 \tag{1}
\]
exceptions, the sequence \(2^n+c\) has at least
\[
 c_1\,\frac{H^{1/4+\delta/2}}{\log H}
 \tag{2}
\]
distinct ordinary primes \(p\le\sqrt H\), each of which divides terms to every prescribed exact positive depth infinitely often. Here ordinary means base-2 non-Wieferich. In particular (1) bounds the number of shifts in the interval for which \(2^n+c\) is eventually squarefree, and the same estimate holds for either of the two sequences \(\{2^n+1\},\{2^n-1\}\) after shifting \(c\) by a constant. More generally the estimate bounds the number with at most any fixed \(K\) such primes for sufficiently large \(H\). It does not bound the union over unbounded \(K\) or exclude an infinite sparse exceptional set.

## The local residues and their mass

For an odd ordinary prime \(p\), put \(d_p=\operatorname{ord}_p(2)\) and \(A_p=-\langle2\bmod p\rangle\subset\mathbb F_p^\times\), so \(|A_p|=d_p\). If \(c\bmod p\in A_p\), ordinary lifting gives
\[
 \operatorname{ord}_{p^e}(2)=d_p p^{e-1}.
\]
The subgroup generated modulo \(p^e\) is exactly the inverse image of the subgroup modulo \(p\), by equality of their orders. Thus \(p^e\mid2^n+c\) is a nonempty single exponent class modulo \(d_p p^{e-1}\) for every \(e\ge1\). It contains \(p-1\) classes outside the one class for depth \(e+1\), proving the exact and recurring depth assertion.

By the [positive lower relative density of ordinary primes](non-wieferich-density-asymmetric.md), based on [Bachmann's determinant](https://arxiv.org/abs/2612.09531), there exists a fixed \(\eta>0\) such that \([\eta Y,Y]\) contains \(\gg Y/\log Y\) ordinary primes for all sufficiently large \(Y\). Choose \(\eta\) small compared with that lower density and subtract all primes below \(\eta Y\). We may also require \(d_p\ge p^{1/2+\delta}\) for some fixed \(\delta>0\), preserving \(\gg Y/\log Y\) ordinary primes. To see this, fix a sufficiently small \(\delta>0\). The primes in the band with \(d_p\le Y^{1/2-\delta}\) divide the product of the integers \(2^d-1\) for \(d\le Y^{1/2-\delta}\), giving \(O(Y^{1-2\delta}/\log Y)\) such primes. If \(Y^{1/2-\delta}<d_p\le p^{1/2+\delta}\), then \(p-1\) has a divisor between \(Y^{1/2-\delta}\) and \(Y^{1/2+\delta}\). [Ford, Theorems 1(v) and 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf) bound the number of such shifted primes by
\[
 \ll \delta^\kappa(\log(2/\delta))^{-3/2}\frac{Y}{\log Y},
 \qquad \kappa=1-\frac{1+\log\log 2}{\log 2}>0,
\]
with absolute implied constant (the shift is \(-1\)). Here the log-ratio parameter of the divisor window is \(2\delta/(1/2-\delta)\), within the \(2y\le z\le y^2\) range for fixed small \(\delta\) and large \(Y\). Choose \(\delta\) small enough that this upper bound removes less than half the ordinary primes in the band. No claim that almost all primes have order above a fixed power \(p^{1/2+\delta}\) is needed.

Let \(\mathcal P_Y\) be the selected ordinary primes and set
\[
 \mu_Y=\sum_{p\in\mathcal P_Y}\frac{d_p}{p}
 \gg \frac{Y^{1/2+\delta}}{\log Y}.
\]

## Dual large sieve

Let \(f_p(c)=\mathbf1_{A_p}(c\bmod p)-d_p/p\). Its Fourier series has only nonzero frequencies \(a/p\), and its coefficients have total squared absolute value \((d_p/p)(1-d_p/p)\le d_p/p\) by Parseval. These nonzero frequencies, across all the selected primes, are distinct and separated modulo \(1\) by at least \(Y^{-2}\). The dual additive large sieve therefore gives, on any interval \(I\) of length \(H\),
\[
 \sum_{c\in I}\left|\sum_{p\in\mathcal P_Y} f_p(c)\right|^2
 \ll (H+Y^2)\mu_Y.
\]
For all but \(O((H+Y^2)/\mu_Y)\) shifts, the number of ordinary witnesses in the band is at least \(\mu_Y/2\). Taking \(Y=\sqrt H\) proves (1)–(2), lowering \(c_1\) if necessary. Taking \(Y=H^{2/3}\) instead yields \(\gg H^{1/3+2\delta/3}/\log H\) distinct witnesses up to \(H^{2/3}\) for all but \(O(H^{1-2\delta/3}\log H)\) shifts.

The same proof holds for a fixed arithmetic progression of shifts, with \(H\) the number of consecutive parameters: discard primes dividing the step, then multiplying the nonzero frequencies by that step permutes them at each remaining prime and preserves the spacing estimate. The use of the dual inequality here is important: direct counting of CRT boundary errors over pairs of primes would limit the shorter interval range. No independence of the residue indicators for actual integer shifts is assumed.


## Sparse polynomial families of shifts

The same bounds hold with \(c=F(t)\), for \(t\) in any interval of \(H\) consecutive integer parameters, provided that \(F\in\mathbb Z[T]\) is nonconstant and the greatest common divisor of its root multiplicities over \(\overline{\mathbb Q}\) is one. In particular, any fixed polynomial with a simple root qualifies. For all but finitely many primes the multiplicity pattern persists modulo \(p\). Expand the indicator of \(-F(t)\in\langle 2\bmod p\rangle\) in the multiplicative characters trivial on that subgroup, with characters extended by zero at 0. The principal term contributes \(d_p+O_F(1)\) to the count of parameter residues; each nonprincipal complete sum is \(O_F(\sqrt p)\) by the [Weil character-sum bound](https://doi.org/10.1073/pnas.34.5.204), since \(F\) cannot be an \(m\)-th power up to scalar for any character order \(m>1\). Averaging the subgroup expansion therefore gives \(d_p+O_F(\sqrt p)\) permissible parameter classes, at least \(d_p/2\) on the selected primes for large \(p\). Center the parameter indicator by its own mean and apply the same dual large sieve. Thus the result concerns even sparse families of positive shifts, though it still says nothing about a specified exceptional integer.


## A certified finite range for every shift

If \(p\) is ordinary and 2 has order \(p-1\), then every shift not divisible by \(p\) has a recurring prime-power divisor at \(p\). For the set of such primes \(p\le100000\), the exact product has 16,260 decimal digits. Therefore **every** positive \(c<10^{16259}\) has at least one recurring prime-power prime \(p\le100000\), unconditionally. This is a finite statement, not an appeal to the infinitude of primitive-root primes. Here is a reproducible check (all arithmetic is integral).

~~~python
from math import isqrt, prod

B = 100_000
spf = list(range(B + 1))
for p in range(2, isqrt(B) + 1):
    if spf[p] == p:
        for k in range(p*p, B + 1, p):
            if spf[k] == k:
                spf[k] = p

def prime_divisors(n):
    while n > 1:
        q = spf[n]
        yield q
        while n % q == 0:
            n //= q

S = [p for p in range(3, B + 1)
     if spf[p] == p
     and all(pow(2, (p-1)//q, p) != 1 for q in prime_divisors(p-1))
     and pow(2, p-1, p*p) != 1]
assert len(S) == 3603 and S[-1] == 99989
assert prod(S) >= 10**16259
~~~


## Recurrence even on prime exponents

The conclusion can be required along prime exponents \(n\), with one extra factor \(\log\log H\) in the exceptional-set bound (and its reciprocal in the witness count). At an ordinary prime \(p\), replace the tame set \(A_p\) by the \(\varphi(d_p)\) residues \(-2^a\bmod p\) with \((a,d_p)=1\). The dual sieve is unchanged, with total mean
\[
 \mu'_Y=\sum_{p\in\mathcal P_Y}\frac{\varphi(d_p)}p
 \gg \frac{Y^{1/2+\delta}}{\log Y\,\log\log Y}.
\]
The tame condition makes the exponent class reduced modulo \(d_p\). For each such residue of \(c\bmod p\), there is exactly one lift \(c\bmod p^2\) for which its unique exponent class modulo \(pd_p\) is \(0\bmod p\): the \(p\) shifts by \(d_p\) give all \(p\) residues modulo \(p\), and 2 maps them bijectively to the \(p\) target lifts. Thus the total number of occurrences of bad lifts, over \(c\) in the interval and \(p\in\mathcal P_Y\), is at most
\[
 \sum_{\eta Y\le p\le Y}\varphi(d_p)\left(\frac{H}{p^2}+1\right)
 \ll \frac{H+Y^2}{\log Y}.
\]
With \(Y=\sqrt H\), the dual sieve and Markov's inequality now show that all but \(O(H/\mu'_Y)\) shifts retain at least a fixed fraction of \(\mu'_Y\) good primes. At a good prime the class modulo \(pd_p\) is reduced. Every lift of that class to a higher period remains reduced, so Dirichlet's theorem gives infinitely many prime rows at each prescribed depth \(e\ge2\), after omitting its one deeper class. At depth one, choose a reduced lift modulo \(pd_p\) different from the unique depth-two class; at least \(p-2>0\) choices remain. This proves the prime-exponent version, without any distribution assumption on the actual lift digit of a fixed shift.


## A Gaussian count on a shorter prime range

Let \(Y=Y(H)\to\infty\) with \(\log Y=o(\log H)\). For \(c\) uniform on any interval of \(H\) integers, let \(R_Y(c)\) count the ordinary primes \(p\le Y\) giving recurring exact depths. One may count recurrence on all integer exponents or require prime exponents. In the former version put \(\theta_p=d_p/p\); in the latter put \(\theta_p=(p-1)\varphi(d_p)/p^2\), by the tame and lifted residue calculation above. For either version, with
\[
 m_Y=\sum_{p\le Y,\;p\ {\rm ordinary}}\theta_p,\qquad
 v_Y=\sum_{p\le Y,\;p\ {\rm ordinary}}\theta_p(1-\theta_p),
\]
the normalized variable \((R_Y(c)-m_Y)/\sqrt{v_Y}\) converges in distribution, and in every fixed moment, to a standard normal.

Here \(v_Y\to\infty\). In the integer-exponent case \(\theta_p\in[1/p,1-1/p]\), so its variance contribution is \(\gg1/p\). In the prime-exponent case \(\theta_p\ge(p-1)/p^2\) and \(\theta_p\le1/2\): if \(d_p<p-1\) then \(d_p\le(p-1)/2\), and otherwise \(p-1\) is even and \(\varphi(d_p)\le(p-1)/2\). Thus positive lower relative density of ordinary primes and partial summation give the claimed divergence.

The moment comparison with independent Bernoulli variables of means \(\theta_p\) is exact up to a negligible error. In a fixed moment of order \(k\), a tuple of at most \(k\) distinct primes uses a modulus at most \(Y^{2k}\); for uniform residues it factors by CRT, even if some local factors repeat. Averaging over the length-\(H\) interval changes its value by \(O(Y^{2k}/H)\). The sum over all tuples is \(O(Y^{3k}/H)=o(1)\) before normalization, uniformly in the interval location. For the independent variables the cumulants of fixed order \(j\ge2\) of a Bernoulli variable are polynomials in its mean that vanish at both 0 and 1, and therefore are \(O_j(\theta_p(1-\theta_p))\). After centering and normalizing, the second cumulant is 1 and every higher fixed cumulant tends to zero. This gives Gaussian moments and convergence in law by moment determinacy. The result is for varying shifts, not a randomness assumption on a fixed \(c\).
