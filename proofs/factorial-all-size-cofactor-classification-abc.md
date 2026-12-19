# All-size polynomial cofactor classification for shifted factorials, using abc

*AI-assisted proof note. The Diophantine input is the [ClassicalABC inequality independently checked by Sutherland](https://math.mit.edu/~drew/abc/); GRH is not used. This note is not itself a Lean formalization.*

Fix \(d\ge2\), and let \(h(n)=o(\log(n!))\). Allow \(f\in\mathbb Z[T]\) of degree \(d\) and \(c\in\mathbb Z\setminus\{0\}\) to vary with \(n\), subject to
\(\log(2+\|f\|_\infty+|c|)\le h(n)\). Set \(N=n!+c>0\) for sufficiently large \(n\). For any fixed \(\delta>0\), every sufficiently large solution of
\[
 N=B f(Y),\qquad Y\in\mathbb Z,\quad B\in\mathbb Z_{>0},\qquad
 B\,\operatorname{rad}(B)^d\le N^{1-\delta}                                    \tag{1}
\]
is of the exact polynomial form
\[
 f(T)=a(T+\tau)^d+\frac cB,\qquad
 a={\rm lc}(f),\qquad \tau=\frac{[T^{d-1}]f}{d a},\qquad
 n!=B a(Y+\tau)^d.                                                           \tag{2}
\]
The classification also holds for **every powerful multiplier \(B\)**, with no size cap, since abc itself implies (1) for such \(B\). Here powerful means each prime dividing \(B\) divides it at least twice; this includes \(B=M^2\). The bound (1) also permits arbitrary multipliers \(B\le N^{1/(d+1)-\epsilon}\) for fixed \(0<\epsilon<1/(d+1)\).

For fixed nonzero \(c\) and fixed \(f\) this yields **no sufficiently large solutions with any powerful \(B\)**, including any \(M^2\), and in the indicated smaller range for arbitrary \(B\). More precisely, in (2) a rough multiplier \(B\) supported on primes greater than \(n\) and coprime to \(c\) forces the exact leading-coefficient divisor
\[
       k_d(n!)\,B^{d-1}\mid a,\qquad
       k_d(m)=\prod_{p\mid m}p^{\,v_p(m)\bmod d}.                             \tag{3}
\]
For each given actual \(B\mid n!+c\) with that support, the positive leading coefficient on the right of (3) is attained by a translated monomial of the form (2). This is a restriction on polynomial cofactor shapes, not on arbitrary cofactors and not a solution of the fixed-shift squarefreeness problem.

The depressed-polynomial idea goes back to [Luca, Proposition 1](https://hrcak.srce.hr/en/file/7833), for \(P(Y)=n!\) with \(P\) fixed. The new features here are the moving squareful multiplier, moving polynomial and shift, and the exact exceptional shape and coefficient cost.

## 1. A radical reduction for powerful multipliers

Write \(F_0=\log N\sim\log(n!)\sim n\log n\). Applying abc to the positive additive triple obtained from \(n!+c=N\), dividing first by the gcd (at most \(|c|=\exp(o(F_0))\)), gives
\[
 \log\operatorname{rad}(N)=(1-o(1))F_0.
\]
Indeed \(\log\operatorname{rad}(n!)=O(n)\), and the log radical of the shift is \(o(F_0)\); the largest coprime term has log \(F_0-o(F_0)\). The estimate is uniform under the prescribed height condition. On the other hand \(B\mid N\) gives \(\operatorname{rad}(N)\le (N/B)\operatorname{rad}(B)\). If \(B\) is powerful, \(\operatorname{rad}(B)\le\sqrt B\), so \(\log B=o(F_0)\), and (1) holds, for example with \(\delta=1/2\).

## 2. Excluding a nonzero residual

Put \(b=[T^{d-1}]f\), \(A=d^d a^{d-1}\), and \(L(T)=daT+b\). The integer polynomial
\[
 R(T)=Af(T)-L(T)^d
\]
has degree at most \(d-2\) and log height \(o(F_0)\). First, \(f(Y)=N/B\ge N^\delta\) by (1), so \(|Y|\) is exponentially larger than the coefficient heights on this logarithmic scale. In detail a polynomial of fixed degree and height \(\exp(o(F_0))\) is at most \(\exp(o(F_0))(1+|Y|)^d\); hence \(|Y|\ge\exp((\delta/d-o(1))F_0)\), and the leading term dominates uniformly. Thus
\[
 d\log|Y|=F_0-\log B+o(F_0).
\]
In even degree the leading coefficient is positive because \(f(Y)>0\); in odd degree \(A>0\) automatically. Then \(A n!>0\) and \(B L(Y)^d>0\) for sufficiently large \(n\). We have the exact identity
\[
 B L(Y)^d=A n!+V,\qquad V=Ac-BR(Y),\qquad
 \log^+|V|\le(1-2/d)F_0+(2/d)\log B+o(F_0).                                 \tag{4}
\]

Suppose \(V\ne0\), set \(g=\gcd(A n!,V)\), and let \(T_0=B L(Y)^d/g\). It satisfies \(\log T_0=F_0-\log g+o(F_0)\), and \(g\le |V|\) gives \(\log T_0\ge(2\delta/d-o(1))F_0\). In the primitive triple from (4), all primes dividing \(g\) can be charged to \(\operatorname{rad}(A n!)\). The remaining primes of \(T_0\) outside \(B\) have exponents divisible by \(d\). Moreover \(h_0=\gcd(B,g)\) divides \(Ac\), and \(B/h_0\mid T_0\); this fraction is supported just on the primes of \(B\). Consequently the triple has radical at most
\[
 \operatorname{rad}(A n!)\,\frac{|V|}{g}\,\operatorname{rad}(B)
       \left(\frac{T_0 |Ac|}{B}\right)^{1/d}.
\]
To see the key factor, remove \(B/h_0\) from \(T_0\); the product of any remaining primes outside \(B,g\) is bounded by the \(d\)-th root of that quotient. Neither this argument nor the bound requires \(\operatorname{rad}(T_0)\le T_0^{1/d}\), which may be false.

As \(\log\operatorname{rad}(A n!)=o(F_0)\), subtraction of the log radical bound from \(\log T_0\) gives at least
\[
 \frac{F_0-\log B}{d}-\log\operatorname{rad}(B)+\frac{\log g}{d}-o(F_0)
 \ \ge\ (\delta/d-o(1))F_0 .
\]
The largest coprime term is at least \(T_0\) (move the negative term if \(V<0\)) and its logarithm is \(O(F_0)\). Thus a fixed small exponent increment in the abc inequality gives a contradiction. This proves \(V=0\).

Now the polynomial \(S(T)=f(T)-a(T+\tau)^d=R(T)/A\) takes the value \(c/B\) at \(Y\). Its rational coefficient heights are \(\exp(o(F_0))\), and \(|Y|\ge \exp((\delta/d-o(1))F_0)\). If \(S\) is nonconstant, its leading term dominates and \(|S(Y)|\ge\exp((\delta/d-o(1))F_0)\); a nonzero rational leading coefficient is bounded below by the reciprocal of its height. But \(|c/B|\le\exp(o(F_0))\). This proves (2).

## 3. The sharp coefficient cost

The exact valuation consequence of (2) is \(v_p(a)+v_p(B)\equiv v_p(n!)\pmod d\). In particular for a prime \(p\le n\) not dividing \(c\), one has \(p\nmid B\); that prime contributes at least \(v_p(n!)\bmod d\) to \(v_p(a)\). The general necessary bound, even for moving \(c\), is therefore
\[
 \log|a|+(d-1)\log\operatorname{rad}(|c|)
       \ge \log k_d(n!)=(\log d+o(1))n.                                      \tag{5}
\]
For the asymptotic, above \(\sqrt n\) the factorial valuation is \(\lfloor n/p\rfloor\). Apply the prime number theorem to each fixed interval \((n/(j+1),n/j]\) with weight \(j\bmod d\); the tail up to \(n/(J+1)\) contributes \(O_d(n/J)\). The limiting constant is
\[
 \sum_{j\ge1}\frac{j\bmod d}{j(j+1)}
 =\lim_{J\to\infty}\big(H_J-H_{\lfloor J/d\rfloor}\big)=\log d,
\]
where \(H_m\) is the \(m\)-th harmonic number; the first equality follows by summation by parts. This proves the fixed-polynomial exclusion and shows that for a fixed shift the leading coefficient must reach exponential size.

If \(B\) is rough and \((B,c)=1\), the valuation congruence gives \(k_d(n!)\mid a\) without discarding any prime. At \(q\mid B\) put \(m=v_q(B)>0\); for large \(n\), \(q\nmid d\). Integrality of \(f(0)=a\tau^d+c/B\) forces \(v_q(a)+d\,v_q(\tau)=-m\). Integrality of the linear coefficient \(da\tau^{d-1}\) now gives \(v_q(\tau)\le-m\), hence \(v_q(a)\ge(d-1)m\). This proves (3).

Conversely, for any such \(B\mid N\), put \(k=k_d(n!)\), \(r=(n!/k)^{1/d}\), and choose \(0\le u<B\) with \(u\equiv r\pmod B\). Set
\[
 a=k B^{d-1},\qquad f(T)=k B^{d-1}(T+u/B)^d+c/B,\qquad Y=(r-u)/B.
\]
All coefficients of positive-degree terms are integers by the binomial theorem. The constant term is \((k u^d+c)/B\), integral since \(k r^d=n!\). Direct evaluation gives \(B f(Y)=n!+c\). In particular \(B=1\) shows that the leading-coefficient threshold \((\log d)n\) cannot be raised in the unrestricted moving family even for fixed \(c\). For \(B>1\) this construction presupposes an actual divisor; it does not construct any new ones.

For fixed \(c\) and not necessarily rough \(B\), one can separate its part \(B_0\) supported on primes \(\le n\). For large \(n\), \(B_0\mid c\) and \(B_0\mid n!\), since at every prime of \(c\) the valuation of \(n!+c\) has stabilized to that of \(c\). With \(B_1=B/B_0\) rough, replace \(n!\) by \(n!/B_0\) and \(c\) by \(c/B_0\) in the last construction and valuation argument. The exact positive minimum in (2) then becomes \(k_d(n!/B_0)B_1^{d-1}\).

## 4. A fixed positive coefficient-height exponent

The same classification under (1) holds with the explicit budget
\[
 \max(2,\|f\|_\infty,|c|)\le (n!)^\eta,\qquad 0<\eta\le \delta/(100d^2),
\]
instead of subpower height. For powerful multipliers with no cap it suffices to take \(0<\eta\le1/(200d^2)\), using \(\delta=1/2\) below.

Indeed \(N=(1+o(1))n!\), the normalization gives \(\log A\le(d-1)\eta F_0+O_d(1)\) and \(\log(2+\|R\|_\infty)\le d\eta F_0+O_d(1)\). From \(f(Y)=N/B\) we have \(\log |Y|\ge ((\delta-\eta)/d)F_0-O_d(1)\); this ensures leading-term dominance, and \(d\log |Y|\le F_0-\log B+O_d(1)\). Thus the upper bound for \(\log^+|V|\) in (4) gains an added \(d\eta F_0+O_d(1)\), and still makes \(|V|/N\) exponentially small in \(F_0\). Using \(\log T_0=\log A+F_0-\log g+o(1)\), the log radical gap in Section 2 loses at most \(2d\eta F_0+O_d(n)\) in place of the \(o(F_0)\), plus the nonnegative term \((1-1/d)\log A\). The positive gap survives. If \(V=0\), the lower bound for \(|Y|\) also makes \(|Y|\) much larger than \(\max(\|R\|_\infty,|Ac|)\); any nonconstant integral \(R\) then satisfies \(|R(Y)|>|Ac|/B\). Hence the exact shape (2) follows.

For a powerful multiplier, abc on \(n!+c\) with exponent increment \(\eta\) gives \(\log\operatorname{rad}(N)\ge(1-3\eta-o(1))F_0\), accounting for \(|c|\) both in the gcd and in the radical. Therefore \(\log B\le(6\eta+o(1))F_0\), and \(\log(B\operatorname{rad}(B)^d)\le(1+d/2)\log B\le F_0/2\) for all sufficiently large \(n\).

## 5. Distance from scaled powers

For fixed nonzero \(c\), fixed positive integer \(a_0\), every powerful \(B\mid N=n!+c\), and any \(\epsilon>0\), the same abc inequality gives, for all sufficiently large \(n\),
\[
 \big|N/B-a_0 Z^d\big|>N^{\,1-1/d-\epsilon}\qquad(Z\in\mathbb Z).
\]
For a proof, suppose the difference \(\Delta=N/B-a_0 Z^d\) is within that bound, and set \(V=c-B\Delta\). As \(B=N^{o(1)}\) by Section 1, \(B a_0Z^d=n!+V\) is positive and \(|V|\le N^{1-1/d-\epsilon+o(1)}\) if \(0<\epsilon<1-1/d\); larger \(\epsilon\) follows by weakening the bound. For \(V\ne0\), divide the additive triple by \(g=\gcd(n!,V)\) and write \(T_0=B a_0 Z^d/g\). Its radical is at most
\[
 \operatorname{rad}(n! B a_0)\,\frac{|V|}{g}\,T_0^{1/d}.
\]
Primes outside \(n! B a_0\) retain exponents divisible by \(d\) in \(T_0\). The log of the first factor is \(o(\log N)\); the remaining factors give a radical deficit of at least \((\epsilon-o(1))\log N\) from \(\log T_0\). This violates abc. For \(V=0\), \(B\mid c\) and \(B a_0 Z^d=n!\), which is impossible for large \(n\) by a prime in \((n/2,n]\) not dividing \(a_0c\). The estimate describes cofactor gaps on the factorial scale, without making any claim that an actual powerful \(B>1\) exists.
