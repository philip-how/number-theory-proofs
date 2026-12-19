# Secondary factorial prime mass excludes balanced prime-power cofactors

*AI-assisted partial proof, 19 December 2026. This excludes particular forms of a possible cofactor of \(n!\pm1\), not arbitrary square divisors.*

Let \(D\ne1\) be a signed squarefree integer, \(\Delta\) the field discriminant of \(\mathbb Q(\sqrt D)\), and \(\chi_D\) its primitive quadratic character. Put
\[
 \begin{split}
 R_D&=\sum_{q\mid\Delta}\frac{\log q}{q-1},\\
 C_D&=-\frac{L'}{L}(1,\chi_D)
                  -2\sum_{\chi_D(q)=-1}\frac{\log q}{q^2-1},\\
 \lambda_D&=\frac{R_D-C_D}{2},
 \end{split}
\]
where \(q\) runs over rational primes. If integers \(r,d\ge1,\ p\ge2\) and even \(k\ge2\) satisfy
\[
                  n! = \big((rp)^k-1\big)\,
                                 \big|D(dp)^k-1\big|,
 \tag{1}
\]
then
\[
 \frac k2\log(r/d)-\frac12\log|D|
       \ \ge\ n\lambda_D+
             \sum_{\substack{q\mid d\\\chi_D(q)=1}}
                     v_q(n!)\log q+o(n).
 \tag{2}
\]
The error is uniform in \(r,d,p,k\) for any fixed \(D\). Thus (2) is not merely an eventual exclusion for a fixed polynomial in \(p\). It constrains the relative sizes of two completely moving factors. When \(p>n\) is prime, (1) is the particular prospective cofactor
\[
 n!-\operatorname{sgn}(D)
   =p^k\left(|D|r^k d^k p^k-\operatorname{sgn}(D)r^k-|D|d^k\right).
 \tag{3}
\]

Explicitly, \(\lambda_5>1.02\) and \(\lambda_{-1}>0.59\) (here the latter character has discriminant \(-4\)). For square depth, (3) with \(D=5\) is impossible eventually whenever \(\log(r/d)\le1.02n\), and (3) with \(D=-1\) is impossible eventually whenever \(\log(r/d)\le0.59n\). Both statements allow moving coefficients, and the latter includes but does not claim priority for the classical case \(x^4-1=n!\). The [Berend–Harmse factorial factor criterion](https://doi.org/10.1090/S0002-9947-05-03780-3) uses a strict leading-density comparison; (2) uses the secondary mass in the equal-leading-size case.

## 1. The secondary term in factorial mass

Legendre's formula and the prime number theorem for the fixed character give
\[
 \sum_{q\le n}\chi_D(q)v_q(n!)\log q=n C_D+o(n),\qquad
 \sum_{q\mid\Delta}v_q(n!)\log q=nR_D+o(n).
 \tag{4}
\]
For the first formula, the floor errors from prime powers \(q^j\) with \(j\ge2\) contribute \(O(\sqrt n\log n)\). The omitted geometric-series tails there also cost \(O(\sqrt n\log n)\), by splitting the base primes at \(\sqrt n\). For the \(j=1\) floor errors, first discard \(q\le n/T\) at cost \(O(n/T)\). Above \(n/T\), group the integer floors on the \(T\) intervals on which they are constant and use the twisted prime number theorem, including by partial summation for the subtracted term \(n/q\). For fixed \(T\) that gives \(o(n)\), and \(T\) can then tend to infinity. The main prime sum tends to
\[
 \sum_q\frac{\chi_D(q)\log q}{q-1}
  =-\frac{L'}{L}(1,\chi_D)
       -2\sum_{\chi_D(q)=-1}\frac{\log q}{q^2-1}.
\]
This is the Euler logarithmic derivative, with the denominator \(q-\chi_D(q)\) replaced by \(q-1\); the added series is absolutely convergent. The ramified formula follows directly from Legendre.

In particular, the combined mass of the inert and ramified prime powers in \(n!\) is
\[
                      \tfrac12\log n!+n\lambda_D+o(n).
 \tag{5}
\]
The second factor in (1) cannot be divisible by any inert prime: \(D(dp)^k\equiv1\) would make \(D\) a square at that prime. No odd prime dividing \(D\) can divide it either. The only possible extra ramification issue is \(q=2\) when \(D\) is odd and \(D\equiv3\bmod4\); in this case the second factor has 2-adic valuation at most one. Every prime \(q\mid d\) is also absent from the second factor, giving the additional split sum in (2), disjoint from (5). Therefore the log of the first factor is at least (5) plus this split sum, up to an absolute bounded loss. But (1) gives
\[
              \log((rp)^k-1)-\tfrac12\log n!
                =\tfrac k2\log(r/d)-\tfrac12\log|D|+O(1),
\]
uniformly, since both factors are within bounded relative errors of their leading powers. This proves (2).

## 2. Explicit constants and a growing family

For \(D=5\), write \(f(t)=\log(t)/t\). In the blocks with character pattern \(+,-,-,+\), the initial contribution to \(L'(1,\chi_5)\) is \(\log3/3\). Since \(f\) is decreasing and convex from 6 onwards, the absolute sum of the later negative contributions is at most \(-f'(6)=(\log6-1)/36\), by integrating \(f''\) across the disjoint block intervals. In the same way with \(1/t\), the initial block of \(L(1,\chi_5)\) is \(5/12\) and the later blocks add at most \(1/36\). Thus \(L'/L(1,\chi_5)>0.7744\). Using only the inert primes \(2,3,7,13,17,23\) in the convergent series for \(\lambda_5\) gives \(\lambda_5>1.0283\). For \(D=-1\), the elementary alternating series gives \(L'(1,\chi_{-1})\ge \log3/3-\log5/5\) and \(L(1,\chi_{-1})=\pi/4\). Using inert primes \(3,7,11,19,23,31,43,47,59,67\) gives \(\lambda_{-1}>0.5962\).

There is a uniform moving-discriminant form. Fix \(0<\beta<1\) and let \(Q=\exp((\log n)^\beta)\). Formula (4), hence (2), is uniform over \(1<|\Delta|\le Q\) after omitting at most one exceptional real character. In fact the classical Dirichlet zero-free region and Landau–Page theorem, applied to conductors \(\le Q\), give for all remaining characters the estimate
\[
 \sum_{q\le x}\chi_D(q)\log q
   \ll x\,(\log(Qx))^{O(1)}
            \exp\big[-c\min(\sqrt{\log x},\log x/\log Q)\big]
 \quad(x\ge n/\log n).
\]
Use the explicit formula at height \(\exp(\sqrt{\log x})\); the omitted real zero, if present, is the only one that can violate the required region in this range. For the \(j=1\) floor errors choose \(T=\log n\): the small-prime cost is \(O(n/\log n)\), and the at most \(T\) large-prime floor intervals have total \(o(n)\) by the displayed estimate. The tail of the signed prime sum from \(n\) to infinity is \(o(1)\) by partial summation with the same estimate. The ramified floor errors are \(O(\omega(\Delta)\log n)=o(n)\). This proves the uniform form without requiring a uniform constant for a potentially exceptional character.

By [Lamzouri's distribution theorem for quadratic Euler–Kronecker constants](https://arxiv.org/abs/1410.1603), for any fixed \(0<\theta<1\) there are \(Q^{1-o(1)}\) signed discriminants \(|\Delta|\le Q\) with
\[
           L'/L(1,\chi_D)\ge(\theta\beta+o(1))\log\log n.
\]
Indeed use the positive tail at level \(\theta\log\log Q\) and \(\gamma_K=\gamma+L'/L(1,\chi_D)\). Discarding the one possible exception does not change that abundance. Since the other terms in \(\lambda_D\) after \(L'/2L\) are nonnegative, for every such member of this growing family and each fixed even depth \(k\), (3) is excluded eventually whenever
\[
             \log(r/d)\le(\theta\beta/k-\epsilon)n\log\log n
\]
with fixed \(\epsilon>0\). The cited discriminant theorem combines both field signs, so this statement does not claim the same lower count for each sign separately. These constraints concern only the displayed factorable cofactors and do not settle the general isolated-owner problem.

## 3. A gcd version independent of the displayed factorization

For fixed nonzero integers \(A,B\) with \(D=\operatorname{sf}(AB)\ne1\) (using the signed squarefree part), every integer \(u\) with \(Au^2\ne B\) satisfies
\[
 \gcd(n!,|Au^2-B|)
 \le \sqrt{n!}\,
      \exp\left(-n\lambda_D
              -\sum_{\substack{q\mid u,\ q\nmid B\\\chi_D(q)=1}}
                     v_q(n!)\log q+o(n)\right).
\]
This also applies with \(u\) replaced by any integer power of \(u\). No cofactor factorization or owner assumption is needed. Away from \(2AB\), all inert primes are absent. At the finitely many primes dividing \(2AB\) that are inert or ramified in \(\mathbb Q(\sqrt D)\), the valuation of \(Au^2-B\) is uniformly bounded: if its valuation exceeds \(v_q(B)\), the valuations of \(Au^2\) and \(B\) agree, and arbitrarily larger cancellation would force \(B/A\) to be a square in \(\mathbb Q_q\). This is impossible because the local quadratic algebra there is a field. Equivalently, after removing the common valuation, non-squareness of the unit is detected modulo \(q\) for odd \(q\) or modulo \(8\) for \(q=2\). The excluded split primes \(q\mid u,\ q\nmid B\) produce the additional sum. Subtract these absent masses, using (5), from \(\log n!\). In the particular case \(A=D,\ B=1\) the bounds on exceptional local valuations are uniform in \(D\), so the moving-discriminant version applies to this gcd as well.
