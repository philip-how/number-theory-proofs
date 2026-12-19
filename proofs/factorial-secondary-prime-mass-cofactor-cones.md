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

## 4. Many larger discriminants, and other fixed shifts

One can obtain a factorial-power saving in the gcd theorem for a large family of moving discriminants, rather than only the earlier \(n\log\log n\) gain. Fix \(0<\mu<\delta<1/2\), let \(Q=\exp(n^\mu)\), and set \(T=n^{10}\). By the real-character density estimate of Heath–Brown, in the form quoted as [(2.2) in Lamzouri](https://arxiv.org/pdf/1410.1603#page=8), there are at most \(Q^\kappa\) signed fundamental discriminants \(|\Delta|\le Q\) whose \(L\)-function has a zero in \(\Re s>1-\delta,\ |\Im s|\le T\), for some fixed \(\kappa<1\). Indeed the conductor exponent from that estimate is \(3\delta/(1+\delta)<1\), and the height contributes only a power of \(n\). For the remaining characters (4) holds uniformly. Here is the tail estimate needed to check that uniformity.

For \(n/\log n\le x\le x_0=\exp(n^{2\mu})\), the truncated explicit formula gives, uniformly at a harmless half-integer replacement of \(x\),
\[
 \frac1x\left|\sum_{q\le x}\chi_D(q)\log q\right|
 \ll_\delta x^{-\delta}\big(n^\mu\log n+(\log n)^2\big)
          + n^{4\mu-10} + x^{-1/2}(\log x)^2 .
\]
Indeed the good zero condition and reflection for the real character bound their real parts between \(\delta\) and \(1-\delta\) up to height \(T\); the logarithmic local zero count bounds the sum of reciprocal zero magnitudes by \(O_\delta(\log(QT)\log(T+2))\). Truncation costs \(O(x\log^2(Qx)/T)\) and proper prime powers give the last term. These errors, integrated against \(dx/x\) from \(n/\log n\) to \(x_0\), are \(o(1)\) because \(\mu<\delta\). For \(x\ge x_0\), \(\log Q\le\sqrt{\log x}\), so the usual zero-free region and height \(\exp(\sqrt{\log x})\) give an integrable relative error \(\exp(-c\sqrt{\log x})(\log x)^{O(1)}\); the potential exceptional real zero was excluded. The floor-bin argument on \(q\ge n/\log n\) also uses this uniform estimate with only logarithmic losses. Finally the ramified floor errors are \(O(\omega(\Delta)\log n)\), and the ramified primes above \(n\) contribute \(O(\log Q)\) to the scaled main term. Both are \(o(n)\). This proves (4) for the good discriminants in this range.

Apply Lamzouri's positive tail again, now at level \(\theta\log\log Q=\theta\mu\log n\), with fixed \(0<\theta<1\). It leaves \(Q^{1-o(1)}\) discriminants after the removal of the \(Q^\kappa\) bad characters. On this family
\[
         \lambda_D\ge(\theta\mu/2+o(1))\log n,\qquad
         \gcd(n!,|D u^2-1|)\le (n!)^{1/2-\theta\mu/2+o(1)}
 \tag{6}
\]
uniformly in \(u\). Thus for square depth the exponent \(\theta\mu/2\) in the relative size constraint for \(r/d\), expressed as a power of \(n!\), can be taken arbitrarily close to \(1/4\) by varying the fixed parameters strictly within their ranges. This is a statement on the specified family, not a uniform bound over all discriminants or each sign separately.

The moving cofactor test also applies to **every fixed nonzero shift \(c\)**, with a literal multiplier. Choose \(\operatorname{sgn}D=-\operatorname{sgn}c\) and replace (1) by
\[
 n!=\big((rp)^k-1\big)\,|c|\,\big|D(dp)^k-1\big|.
\]
Then \(n!+c=p^k\bigl(|cD|r^k d^k p^k +c r^k-|cD|d^k\bigr)\). The quadratic value still divides \(n!\), so the gcd bound applied to it gives
\[
 \frac k2\log(r/d)\ \ge\
 n\lambda_D+\sum_{\substack{q\mid d\\\chi_D(q)=1}}v_q(n!)\log q
                  +\tfrac12\log(|D|/|c|)+o(n).
\]
For the constant-coefficient consequences take \(D=5\) for any negative \(c\), and \(D=-1\) for any positive \(c\). An arbitrarily moving multiplier with \(\log|c|=o(n)\) also preserves their fixed exponential imbalance lower bounds. The larger-discriminant family in (6) is combined over both signs, as before.

## 5. Primitive norm factors and a three-factor equality case

The basic gcd bound applies to the norm of any primitive algebraic integer in \(\mathbb Q(\sqrt D)\), where primitive means not divisible by a rational prime in its full ring of integers. An inert prime dividing its norm would divide the element as a rational prime, and a ramified prime contributes valuation at most one: its squared prime ideal is the rational prime ideal. Thus its factorial gcd is bounded by \(\sqrt{n!}\exp(-n\lambda_D+o(n))\), with the same moving-discriminant conventions (ramified loss is at most \(\log|\Delta|\)).

There is also a set version. Suppose \(n!\) factors as \(\prod_{i=1}^j A_i\), where each \(A_i\) is the absolute norm of a primitive element of a fixed quadratic field with character \(\chi_i\). One may allow some unconstrained factors. For any chosen collection of factors, if every factor *outside* the collection is a primitive norm, the chosen factors must together carry the prime powers in
\[
              S=\{q:\chi_i(q)\ne1\text{ for all outside }i\},
\]
apart from at most one copy per outside factor at each ramified prime. This is a simultaneous form of (5). Write \(\delta_S\) for the density of the corresponding unramified sign class. The log mass is
\[
                     \delta_S\log n!+n C_S+o(n).
\]
Here \(C_S=\sum_q(1_S(q)-\delta_S)\log q/(q-1)\), with the prime sum interpreted by ordinary increasing-prime limits. To see convergence and the asymptotic, expand \(1_S\) at unramified primes as \(2^{-j'}\prod_i(1-\chi_i(q))\) over the \(j'\) outside fields and group the trivial characters into \(\delta_S\). Apply (4) to each nontrivial quadratic character and add the correction for the finitely many ramified primes. Thus at exact equality of the leading logarithmic sizes, a positive secondary coefficient still forces an exponential imbalance.

Here is an example on the same square-owner problem, but with **three** factors. For all sufficiently large \(n\) there are no integers \(r,d,u\ge1,\ p\ge2\) with
\[
       n!= (r^2p^2-1)(d^2p^2+1)(5u^4p^4-1),
       \qquad \log\big(r^3/(d u^2)\big)\le 1.4n .
\]
In particular this excludes the corresponding prospective quadratic owner of \(n!-1\), since the product on the right is \(1\bmod p^2\). The last two factors are absolute values of primitive quadratic norms (from \(\mathbb Q(i)\) and \(\mathbb Q(\sqrt5)\)). Force into the first factor the primes inert or ramified in both. The unramified density is \(1/4\) and the coefficient is
\[
 C_S=\frac{-C_{-1}-C_5+C_{-5}}4+\frac{\log2}{2}.
\]
Indeed the product character has discriminant \(-20\); at 2 the unramified polynomial in character values gives \(1/2\) and the actual indicator is one, while at 5 both are zero. The preceding bounds for \(\lambda_{-1},\lambda_5\) give \(-C_{-1}>2(0.59)-\log2\), \(-C_5>2(1.02)-\log5/4\). Also \(C_{-5}>-0.663\): \(L'(1,\chi_{-5})<0\) by grouping the positive residues \(1,3,7,9\) and the negative residues \(11,13,17,19\bmod20\). The terms in each later group have the required sign by monotonicity of \((\log t)/t\) for \(t\ge3\); in the initial group the sum over positive residues exceeds that over negative residues. The first possible inert prime is at least 11, so the absolute inert correction is at most
\(2(121/120)[(\log11)/121+(1+\log11)/11]<0.663\).
Thus \(C_S>0.71\). On the other hand the first factor log minus \(\tfrac14\log n!\) is \(\tfrac12\log(r^3/(d u^2))-\tfrac14\log5+O(1)\). It cannot absorb the required secondary mass. This is an example of the simultaneous test, not a claim about arbitrary cofactors of \(n!-1\).
