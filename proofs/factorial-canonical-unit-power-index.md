# Primitive canonical factorial Pell unit up to at most a cube

AI-assisted research, 27 December 2026. This unconditional theorem is about the regulator of the actual canonical real quadratic field attached to a normalized positive factorial translate. It is not a statement about the absence of prime-square divisors.

**Stronger pointwise follow-up.** The independent reciprocal-prime phase proof in [Pointwise factorial valuation mass and primitive canonical Pell units](factorial-valuation-residue-mass-primitive-pell.md) shows that the possible index 3 is absent for every sufficiently large nonsquare positive or negative factorial translate, unconditionally. The earlier elementary and Siegel–Walfisz arguments below are preserved as independent proofs of their respective bounds.

## 1. Result

Fix a positive integer \(c\). For sufficiently large integer \(n\), put \(F=n!/c\) (a positive integer), \(S=F+1\), and write \(F=d A^2\), \(S=e B^2\) with positive squarefree \(d,e\) and positive integers \(A,B\). Explicitly assume \(S\) is not a square, so \(e>1\). Then \(d>1\) and \((d,e)=1\). Define \(D=de\), \(K=\mathbb Q(\sqrt D)\), and
\[
  \epsilon=(\sqrt F+\sqrt S)^2
           =2F+1+2AB\sqrt D .
\]
Let \(\eta>1\) be the least positive norm-\(+1\) unit greater than 1 in the maximal ring of integers of \(K\). Then
\[
                  \epsilon=\eta^k,\qquad k\in\{1,3\}.
\]
In particular the logarithm of the fundamental positive norm-\(+1\) unit is either \(\log(4F)+O(1/F)\) or one third of it. The ordinary regulator (allowing a norm-\(-1\) fundamental unit) is at least \((1/6+o(1))n\log n\). This replaces a growing upper bound on the power index by a constant; the possible cube is not excluded here.

The proof combines the sign profile of a biquadratic square root with a uniform restriction on factorial prime mass in two residue classes. It uses only classical unconditional prime number theory, specifically the prime number theorem and the Siegel–Walfisz theorem.

## 2. Odd powers and the actual radical profile

For all sufficiently large \(n\), \(F\) is even and \(d\) includes every prime in \((n/2,n]\), except at most primes dividing \(c\), because those primes occur once in \(n!\). Hence \(\log d\ge(1/2+o(1))n\) by the prime number theorem. Since \(F,S\) are coprime, their nontrivial squareclasses are independent. Put \(x=\sqrt F\), \(y=\sqrt S\), \(v=x+y\) in the real biquadratic field \(E=\mathbb Q(x,y)\). The element \(v\) is an integral unit with inverse \(y-x\). Its square \(\epsilon>1\) has norm \(+1\) in \(K\), hence \(\epsilon=\eta^k\) for an integer \(k\ge1\).

Writing the fundamental norm-\(+1\) unit as \((u+w\sqrt D)/2\) with integers \(u,w\) (or, in the other quadratic integral basis, with both even), one has \(w\ge1\) and \(\eta-\eta^{-1}=w\sqrt D\). Thus \(\log\eta\ge\frac12\log D\ge(1/4+o(1))n\). Since \(\log\epsilon=\log F+O(1)\sim n\log n\), we have \(k=O(\log n)\).

If \(k\) were even, \(v=\eta^{k/2}\) would lie in \(K\), which is impossible: the automorphism of \(E\) simultaneously negating \(x,y\) fixes \(K\) but sends \(v\) to \(-v\). So \(k\) is odd.

For each odd divisor \(a\mid k\), define the positive unit
\[
 v_a=v^{1/a}=v\,\eta^{-(k/a)(a-1)/2}\in E,\qquad
 x_a=(v_a-v_a^{-1})/2,\quad y_a=(v_a+v_a^{-1})/2.
\]
Under the automorphism negating \(x\) and fixing \(y\), \(v\) goes to \(v^{-1}\) and \(\eta\) to \(\eta^{-1}\), so \(v_a\) goes to \(v_a^{-1}\). Under the automorphism fixing \(x\) and negating \(y\), \(v\) goes to \(-v^{-1}\) and \(\eta\) to \(\eta^{-1}\), so \(v_a\) goes to \(-v_a^{-1}\). Consequently \(x_a=r_a\sqrt d,\ y_a=s_a\sqrt e\) for rational \(r_a,s_a\). The elements \(2x_a,2y_a\) are algebraic integers. A rational multiple \(r\sqrt d\) of a squarefree radical is integral only if \(r\in\mathbb Z\): its square, equivalently the negative of its quadratic norm, is a rational integer, and a squared denominator cannot divide squarefree \(d\). Thus \(2r_a,2s_a\) are integers.

Put
\[
 F_a=x_a^2,\qquad F_a+1=y_a^2,\qquad \eta_a=v_a^2=\eta^{k/a}\in K.
\]
These are positive rational numbers with denominators dividing 4 for \(F_a,F_a+1\), and \(\eta_a\) is an integral norm-\(+1\) unit. In particular \(F_a\ge1/4\), no odd prime has a negative valuation, and
\[
                \log F_a\le a^{-1}\log F+O(1)                   \tag{1}
\]
uniformly for all \(a\mid k\), because \(x_a<v^{1/a}/2\). For \(a=1\), \(F_1=F\).

Let \(P_a(Z)\in\mathbb Z[Z]\) be the polynomial defined by
\[
 x=x_a\,U_{a-1}(y_a)=x_aP_a(F_a),
\]
where \(U_j\) is the Chebyshev polynomial of the second kind, \(U_{j+1}(T)=2T U_j(T)-U_{j-1}(T)\), \(U_0=1,U_1=2T\). The identity follows immediately from \(v=v_a^a\) and \(2y_a=v_a+v_a^{-1}\). Because \(a\) is odd, \(U_{a-1}\) is even in its argument, so substitution \(y_a^2=F_a+1\) gives an integer polynomial with \(P_a(0)=U_{a-1}(1)=a\). Therefore
\[
 F=F_a P_a(F_a)^2,\qquad
 p\mid F_a,\ p\text{ odd},\ p\nmid a
 \ \Longrightarrow\ v_p(F)=v_p(F_a).                           \tag{2}
\]
Here divisibility of a rational number at an odd prime means positive valuation. These identities do not assume \(F_a\) integral at 2.

## 3. Actual factorial prime mass forced into two residue classes

Suppose a prime \(\ell\ge5\) divides \(k\), and take \(a=\ell\). Consider any odd prime \(p\mid F\) with \(p\nmid F_\ell\). Since \(F_\ell=d r_\ell^2\) with denominator dividing 4, we have \(p\nmid d\); also \(p\nmid e\) because \(p\mid F\) and \(e\mid S\). Thus \(p\) is unramified in \(K\) and \(E\). In a residue field of a prime of \(E\) above \(p\),
\[
 \epsilon-1=2xv\equiv0,\qquad
 \eta_\ell-1=2x_\ell v_\ell\not\equiv0.
\]
Indeed \(x^2=F\), \(x_\ell^2=F_\ell\), the units \(v,v_\ell\) do not vanish, and the denominator 2 is harmless. Since \(\eta_\ell^\ell=\epsilon\), the order of \(\eta_\ell\) modulo the prime is exactly \(\ell\). The element belongs to \(K\) and has norm 1. If \(p\) is split in \(K\), its order divides \(p-1\); if inert, the residue conjugation is the \(p\)-power map, so norm 1 forces its order to divide \(p+1\). Passing to the residue field of \(E\) does not change the order. Hence necessarily \(p\equiv\pm1\bmod\ell\).

Now let \(M\) be any modulus at most \(C\log n\), with \(C\) fixed, and \(M\ge5\). Uniformly for the two distinct classes \(1,-1\bmod M\),
\[
 \sum_{\substack{p\le n\\p\equiv\pm1\bmod M}}v_p(F)\log p
 \le \left(\frac2{\varphi(M)}+o(1)\right)n\log n.               \tag{3}
\]
In detail, \(v_p(F)\le v_p(n!)\le n/(p-1)\). The replacement of \(p-1\) by \(p\) in the denominator has absolutely summable error in \(\sum\log p/p(p-1)\). Put \(Y=\exp(\sqrt{\log n})\). The total small-prime contribution \(\sum_{p\le Y}\log p/p=O(\log Y)=o(\log n)\) by the ordinary prime number theorem. For \(t\ge Y\), \(M\le C\log n\le(\log t)^3\) for all large \(n\). Siegel–Walfisz with arbitrarily large fixed logarithmic error exponent, followed by partial summation, gives
\[
 \sum_{\substack{Y<p\le n\\p\equiv b\bmod M}}
          \frac{\log p}{p}
 =\frac{\log(n/Y)}{\varphi(M)}+o(1)
 \qquad (b=1,-1\bmod M)
\]
uniformly. This proves (3), and Stirling gives \(\log F=(1+o(1))n\log n\).

By (2), every odd prime \(p\mid F\) outside the two classes modulo \(\ell\), other than \(\ell\) itself, occurs in \(F_\ell\) with its full original valuation. The logarithmic mass at 2 and at \(\ell\) is \(O(n)\) uniformly, by \(v_p(n!)\le n/(p-1)\); the possible denominator of \(F_\ell\) has logarithmic cost at most \(\log4\). Since \(\ell\le k=O(\log n)\), (3) implies
\[
 \log F_\ell\ge
 \left(1-\frac2{\ell-1}-o(1)\right)\log F.
\]
This contradicts (1): \(1-2/(\ell-1)-1/\ell\ge3/10\) for every \(\ell\ge5\), and the error is uniform. Thus \(k\) has no prime divisor \(\ell\ge5\).

Suppose instead \(9\mid k\). Take the compatible units \(v_3=v_9^3\), \(\eta_3=\eta_9^3\). At any odd prime \(p\mid F,\ p\nmid F_3\), as before \(p\nmid de\). We have \(\eta_9^9=\epsilon\equiv1\), but \(\eta_9^3=\eta_3\not\equiv1\), so the order is exactly 9. Hence \(p\equiv\pm1\bmod9\). Applying (2) with \(a=3\), and (3) with \(M=9\), gives
\[
 \log F_3\ge(1-2/6-o(1))\log F=(2/3-o(1))\log F ,
\]
contradicting (1) for \(a=3\). Thus \(9\nmid k\). Since \(k\) is odd and has no prime factors at least 5, \(k\in\{1,3\}\), as desired.

## 4. Scope and remaining cube

If \(k=3\), equation (2) specializes to
\[
                  F=F_3(4F_3+3)^2,
\]
where \(4F_3\) is a positive integer. The proof does not show that this equation is impossible for all sufficiently large factorial indices. Nor does the regulator size distinguish an exponent-two prime divisor of \(S\) from the absence of that prime: the field depends only on the squareclass. In particular this theorem does not prove either fixed-shift case of Erdős #1102. The nonsquare hypothesis on \(S\) is explicit; if it fails then \(E\) is not biquadratic, and the parity argument for \(k\) does not apply.

## 5. Unconditional density-one removal of the cube

In fact the possible cubic index in §4 can be excluded on a density-one set of factorial indices, using an elementary weighted parity second moment. In every dyad \(X<n\le2X\), the number of indices with \(S\) nonsquare and \(k=3\) is \(O_c(X/\log X)\). In particular all but \(O_c(X/\log X)\) indices up to \(X\) have either \(S\) square (the explicitly excluded degenerate case) or the canonical norm-\(+1\) unit \(\epsilon=\eta\) exactly fundamental.

The essential estimate is valid separately of the Pell setup. Put \(s_p(n)=(-1)^{v_p(n!)}\). For any integer interval \(J\) of length \(L\),
\[
                 \left|\sum_{n\in J} s_p(n)\right|\ll L/p+p . \tag{4}
\]
Indeed between successive multiples of \(p^2\), the factorial valuation changes by exactly one at each multiple of \(p\), and is constant on the intervening blocks of length \(p\). Thus the signs alternate on these equal-length blocks, allowing at most \(O(p)\) imbalance in any segment between multiples of \(p^2\), including partial blocks. Partition \(J\) into at most \(L/p^2+2\) such segments, which proves (4).

If \(p<q\) are primes, the sign \(s_q(n)\) is constant on intervals of length \(q\) between consecutive multiples of \(q\) (possibly the same sign across a boundary). Partition a dyad into those intervals and up to two partial ones. Applying (4) to \(s_p\) on each interval gives
\[
 \left|\sum_{X<n\le2X}s_p(n)s_q(n)\right|
 \ll X/p+(X/q+2)p
 \ll X(1/p+p/q+p/X).                                         \tag{5}
\]
The estimates are uniform for all primes \(p<q\le X\), including both small and large primes, with absolute constants.

Take \(w_p=\log p/p\), and \(T_X(n)=\sum_{p\le X} w_p s_p(n)\). Expanding its square and using (5) proves
\[
                    \sum_{X<n\le2X}|T_X(n)|^2\ll X\log X.      \tag{6}
\]
Here are the sums for completeness. The diagonal costs \(O(X)\), since \(\sum_p(\log p)^2/p^2<\infty\). For the three off-diagonal terms inside the factor \(X\) in (5), respectively,
\[
 \begin{aligned}
 \sum_{p<q\le X}w_pw_q/p
       &\le (\sum_p\log p/p^2)(\sum_{q\le X}w_q)
          \ll\log X,\\
 \sum_{p<q\le X}w_pw_q(p/q)
       &=\sum_{q\le X}(w_q/q)\sum_{p<q}\log p
          \ll\sum_{q\le X}w_q\ll\log X,\\
 \sum_{p<q\le X}w_pw_q(p/X)
       &=X^{-1}\sum_{q\le X}w_q\sum_{p<q}\log p
          \ll X^{-1}\sum_{q\le X}\log q\ll1 .
 \end{aligned}
\]
Only the Chebyshev prime bound and the usual \(\sum_{p\le X}\log p/p=\log X+O(1)\) are used. Thus for any fixed \(\delta>0\) the number of \(n\) in the dyad with \(|T_X(n)|>\delta\log X\) is \(O_\delta(X/\log X)\).

For fixed \(c\), normalization changes sign only at the finitely many primes dividing \(c\); their total \(w_p\)-weight is \(O_c(1)\). The Legendre formula gives uniformly for \(p\le X<n\le2X\)
\[
              v_p(F)=n/p+O\big(n/[p(p-1)]+\log n/\log p+v_p(c)\big).
\]
After multiplication by \(\log p\) and summation over any subset of primes \(p\le X\), the total error is \(O_c(n)\), using \(\pi(X)\ll X/\log X\) and \(\sum_p\log p/[p(p-1)]<\infty\). The primes in \(X<p\le n\) have valuation at most one for large \(X\), and together contribute \(O(X)\) log weight. It follows from (6) and the prime weight sum that for every fixed \(\delta>0\), outside \(O_{c,\delta}(X/\log X)\) indices in this dyad,
\[
 \sum_{\substack{p\le n\\v_p(F)\ {\rm odd}}}v_p(F)\log p
           =\tfrac12 n\log n+O(\delta n\log n)+O_c(n).           \tag{7}
\]
In particular for sufficiently small fixed \(\delta\) this weighted odd-valuation prime mass exceeds \((2/5)\log F\) for all sufficiently large nonexceptional \(n\).

If \(k=3\), the identity \(F=F_3(4F_3+3)^2\) implies every odd prime \(p\) with odd valuation in \(F\) occurs in \(F_3\) (as \(F_3\) has denominator dividing 4). For \(p\ne3\), its full original valuation occurs there by (2). Excluding \(p=2,3\) costs only \(O(n)\) logarithmic mass and the possible denominator of \(F_3\) costs at most \(\log4\). Therefore (7) gives \(\log F_3\ge(2/5)\log F-O_c(n)\), contradicting (1) for \(a=3\). Dyadic summation yields the asserted cumulative exceptional count. This does not require a statement about the number of square \(S\), or about the whole squarefree part of \(S\); the cubic index is ruled out on the nonexceptional nonsquare rows.

## 6. Optional stronger conclusion with a separately named effective input

Under the effective smooth-backbone Ridout consequence in [this earlier note](effective-ridout-smooth-backbone-powerfree-kernels.md), the cube can be excluded on **all** sufficiently large nonsquare rows. Precisely the extra assertion used is: for fixed \(d\ge2\) and \(0<\delta<1-1/d\), as \(N\to\infty\) with \(\log\operatorname{rad}N=o(\log N)\), the \(d\)-free part of \(N+s\) is at least \(N^{c_{d,\delta}}\) for a positive constant, uniformly for \(0<|s|\le N^{1-1/d-\delta}\). The cited earlier consequence names [EffectiveRidout.lean](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/EffectiveRidout.lean) as its external effective input (see the [verification record](https://math.mit.edu/~drew/alpoge-anon-claude/)); this note does not independently re-verify that external result.

If the cube occurs, set \(t=4F_3\in\mathbb Z_{>0}\). Then \(4F=t(t+3)^2\). Every prime factor of \(t\) and \(t+3\) is at most \(n\), since \(4F=4n!/c\) is an integer with that support. Also \(\log t=(1/3+o(1))\log F\sim n\log n/3\), while \(\log\operatorname{rad}(t),\log\operatorname{rad}(t+3)\le\vartheta(n)=O(n)=o(\log t)\). Apply the named consequence with \(N=t,s=3,d=2,\delta=1/4\): the squarefree part of \(t+3\) must be at least \(t^{c_{2,1/4}}\), which contradicts the bound by \(\operatorname{rad}(t+3)=t^{o(1)}\). This comparison is separate from the unconditional results in §§1–5. It does not yield a fixed-shift squarefree theorem even if the named input is accepted.
