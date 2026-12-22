# Exact minimum coefficient height for fixed shifted-factorial cofactors

*AI-assisted proof note using the independently checked Alpöge–Anonymous–Claude [effective rational abc statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), [independent verification, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). This application is not itself Lean-formalized. It determines the least possible coefficient height of an integer-polynomial representation of an actual cofactor, not the existence or absence of a prime-square divisor.*

Fix a nonzero integer \(c\). Let \(N=n!+c\), and let \(B\) be any positive integer divisor of \(N\). For all sufficiently large \(n\), write
\[
 B_0=\gcd(B,n!),\qquad B_1=B/B_0,\qquad
 M=n!/B_0=K U^d,
\]
where \(d\ge2\), \(K\) is the positive \(d\)-power-free part of \(M\), and \(U>0\) is an integer. In particular \(B_0\mid |c|\). For sufficiently large \(n\) depending only on \(c\), every prime in \(B\) at most \(n\) divides \(c\), and its exponent in \(B\) is at most \(v_p(c)<v_p(n!)\). Thus all prime factors of \(B_1\) exceed \(n\), and \(\gcd(B_1,M)=1\).

Choose an integer \(r\equiv U\pmod {B_1}\) of minimum absolute value (take \(r=0\) if \(B_1=1\)), and write
\[
 \tau=|r|/B_1=\left\|U/B_1\right\|_{\mathbb R/\mathbb Z},\qquad
 a_0=K B_1^{d-1}.
\]
Use \(0^0=1\) in the expression below.

**Theorem.** Under either of the following sets of hypotheses, the least possible coefficient height of an integer polynomial \(f\) of degree exactly \(d\), among all such \(f\) and integer inputs \(Y\) satisfying \(B f(Y)=N\), is exactly
\[
 \boxed{\displaystyle
 H_{\min}=a_0\max_{0\le i\le d-1}\binom di\tau^i.}
\tag{1}
\]

1. The degree \(d\ge2\) is fixed and \(\log B=o(\log(n!))\); the divisor \(B\) need not be powerful.
2. Every prime exponent in \(B\) is at least a fixed integer \(s\ge2\) (including \(B=1\)), and
\[
 2\le d\le\kappa\sqrt{\log\log n},
 \qquad
 0<\kappa<\sqrt{\frac{s-1}{5s(12\log2)}}.
\tag{2}
\]
For example \(\kappa=1/20\) works for every \(s\ge2\), and the bound in (2) for \(s=2\) is about \(0.1096\).

In both cases, uniformly in the stated families,
\[
 \log H_{\min}= n\log d+(d-1)\log B_1+o(n).
\tag{3}
\]
No cap on the sizes of individual exterior prime factors of \(B\) is imposed in the powerful case.

For fixed degree and \(B=p^2\) with a true exterior square owner, the earlier [exact fitting result](factorial-polynomial-cofactor-exclusions.md) already gives the special case of (1). The extension here treats arbitrary cofactor divisors in case 1, allows growing degree and powerful divisors in case 2, and removes the earlier condition \(\log |ac|\le(\log d-\xi)n\) from the [growing-degree residual argument](factorial-growing-degree-effective-abc.md), replacing exclusion of the zero residual by a full classification and sharp optimization.

## 1. Canonical integral representation

The formula
\[
 f_0(T)=\frac{K(B_1 T+r)^d+c/B_0}{B_1},
 \qquad
 Y_0=(U-r)/B_1
\tag{4}
\]
gives \(Bf_0(Y_0)=N\). All nonconstant coefficients are integers by the factor \(B_1\), and the constant coefficient is integral because
\[
 K r^d+c/B_0\equiv K U^d+c/B_0
         =N/B_0\equiv0\pmod {B_1}.
\]
The leading coefficient is \(a_0\), and the nonconstant coefficient magnitudes, indexed by \(i=0,\ldots,d-1\) starting at the leading coefficient, are \(a_0\binom di\tau^i\). The constant has absolute value at most \(a_0 2^{-d}+|c|/B<a_0\) for sufficiently large \(n\). Indeed \(a_0\ge K\), and all but finitely many top primes \(p\in(n/2,n]\) occur to the first power in \(M\), so \(\log K\ge(1/2+o(1))n\). Thus the right side of (1) is attained by (4), and in particular
\[
 H_0:=\|f_0\|_\infty
 \le a_0(3/2)^d<2^d a_0 .
\tag{5}
\]

## 2. Uniform centered rigidity with quantitative height allowance

Put \(F=\log(n!)\), \(\ell=\log\log n\), \(\beta=\log B\), and \(\rho=\log\operatorname{rad}(B)\). We first establish a convenient general statement, still for fixed \(c\): suppose
\[
 d=o(\ell),\qquad \beta+d\rho=o(F),
 \qquad h:=\log\max(2,\|f\|_\infty,|c|)\le\vartheta F/d
\tag{6}
\]
for some fixed \(0<\vartheta<1/5\). Then every actual representation \(B f(Y)=N\), with
\[
 f(T)=aT^d+bT^{d-1}+\cdots\in\mathbb Z[T],
\]
is centered in the exact sense
\[
 \boxed{\displaystyle f(T)=a(T+b/(da))^d+c/B.}
\tag{7}
\]
The statement is uniform whenever the little-o hypotheses are uniform.

The effective abc consequence used below is the one derived in the earlier [growing-degree note, Section 1](factorial-growing-degree-effective-abc.md): for every fixed \(C_0>K_0=12\log2\), a primitive positive additive triple of largest logarithmic height \(X\gg F/d\) obeys
\(\log\operatorname{rad}\ge(1-\eta)X\), \(\eta=C_0/\ell\), for large \(n\) and \(d=O(\ell)\). Namely choose the increment from the checked explicit rational inequality whose multiplier is a three-level power-of-two tower; its logarithm can be made at most \(\sqrt n\), with reciprocal exponent increment \(\ell/K_0+O(1)\). The explicit multiplier error is negligible on these heights.

Let \(A=d^d a^{d-1}\), \(P(T)=daT+b\), \(R(T)=Af(T)-P(T)^d\), and \(V=Ac-BR(Y)\). Then
\[
 B P(Y)^d=A n!+V.
\tag{8}
\]
The crude upper bound for \(f(Y)\) gives, uniformly under (6),
\[
 \log|Y|\ge (F-\beta-h-\log(d+1)-O(1))/d
          \ge (1-\vartheta/d-o(1))F/d.
\tag{9}
\]
In particular \(|Y|\) tends to infinity, exceeds any fixed power up to 4 of \(\max(2,\|f\|_\infty,|c|)\) times a fixed power of \(d\), and \(f(Y)=aY^d(1+o(1))\) by summing the lower terms geometrically. Since \(f(Y)>0\), \(A>0\): for even degree the leading coefficient is positive, and for odd degree \(a^{d-1}>0\). Also
\[
 d\log|Y|=F-\beta-\log|a|+o(1),
 \qquad \log(BP(Y)^d)=F+\log A+o(1).
\tag{10}
\]

Here are explicit error bounds for the residual, which are needed when the coefficient height is near its canonical size rather than little-o in (6). The highest two coefficients of \(R\) vanish. The lower-degree tail of \(Af\) at \(Y\) is at most \(2A e^h|Y|^{d-2}\). For the binomial tail of \(P(Y)^d\), use the expansion in \(b/(daY)\); since \(d|b/(daY)|=o(1)\), its part of order at least two is \(O(A |b|^2 |Y|^{d-2}/|a|)\) with absolute constant. Therefore if \(V\ne0\),
\[
 \log|V|\le \log A+(1-2/d)F+(2/d)\beta+2h+O(1).
\tag{11}
\]
Indeed \(V=Ac-BR(Y)\), the two terms are bounded by a constant times \(AB e^{2h}|Y|^{d-2}\), and (10) gives (11). In particular \(V=o(A n!)\).

Set \(g=\gcd(A n!,V)\), \(T=BP(Y)^d/g>0\), \(t=\log T\). The primitive positive additive triple from (8) (reorder if \(V<0\)) has radical at most
\[
 \operatorname{rad}(A n!)\frac{|V|}{g}\operatorname{rad}(B)
  \left(\frac{T|Ac|}{B}\right)^{1/d}.
\tag{12}
\]
For clarity, \(\gcd(B,g)\mid Ac\), since it divides \(B,V\) and \(V=Ac-BR(Y)\). The quotient \(B/\gcd(B,g)\) divides \(T\). Outside primes of \(g\) or \(B\), the exponents in \(T\) are multiples of \(d\); their radical contribution is bounded by the \(d\)th root of \(T/(B/\gcd(B,g))\). Primes of \(g\) are already covered by \(\operatorname{rad}(A n!)\). This proves (12), including when some prime powers of \(B\) overlap other terms of the original equation.

Substitute (10)--(11) into the logarithm of (12). The resulting deficit is at least
\[
 \begin{split}
 t-\log\operatorname{rad}(\text{primitive triple})
 &\ge \frac{F-\beta-d\rho+\log g}{d}-2h
        -\log\operatorname{rad}(A n!)
        -\frac{2\log A+\log|c|}{d}-O(1)\\
 &\ge (1-5\vartheta-o(1))\,F/d .
 \end{split}
\tag{13}
\]
The last step uses \(\log\operatorname{rad}(A n!)\le\theta(n)+\log d+\log|a|\), \(2\log A/d\le2\log d+2\log|a|\), and \(\theta(n)=O(n)=o(F/d)\) for \(d=o(\ell)\). The term \(\log g/d\) is nonnegative and \(\beta+d\rho=o(F)\). In addition (11) and \(g\le |V|\) give \(t\ge(2-2\vartheta-o(1))F/d\), while \(t\le F+\log A+o(1)\le(1+\vartheta+o(1))F\). The largest logarithmic height of the primitive triple is \(t+o(1)\), as \(V=o(A n!)\). Its effective abc deficit is at most \(\eta(t+o(1))=o(F/d)\), because \(d=o(\ell)\), contradicting (13). Hence \(V=0\).

We now show that the zero residual forces (7), not merely an identity at the given input. Write \(b/(da)=u/v\) in lowest terms, \(v>0\), and \(G(T)=f(T)-a(T+u/v)^d\). The leading two coefficients of \(G\) vanish by construction, and \(V=0\) gives \(G(Y)=c/B\). Suppose \(G\) has positive degree \(k=d-j\), where \(j\ge2\) is the first index of disagreement starting from the leading coefficient. The preceding coefficient agrees:
\[
 f_{d-j+1}=a\binom d{j-1}(u/v)^{j-1}\in\mathbb Z.
\]
The centered target at index \(j\) is this preceding coefficient times \((d-j+1)u/(jv)\). Thus the nonzero mismatch at index \(j\) has absolute value at least \(1/(jv)\), and \(jv\le d^2|a|\le d^2e^h\).

There is also a uniform bound on the tail after this mismatch, avoiding a loss of \(d\) in the logarithmic height. The preceding centered coefficient has magnitude at most \(e^h\); each next binomial coefficient magnitude is at most \(d|u/v|\) times the previous one. Consequently the centered tail after index \(j\), evaluated at \(Y\), has magnitude at most \(2 e^h d^2|u/v|^2|Y|^{k-1}\), since \(d|u/v|/|Y|=o(1)\). If \(u=0\) this tail vanishes. The corresponding \(f\) tail is at most \(2e^h|Y|^{k-1}\). As \(|u/v|\le e^h\), the ratio of the combined tail bound to the leading mismatch term is \(O(d^4 e^{4h}/|Y|)=o(1)\) by (9) and \(\vartheta<1/5\). Thus
\[
 |G(Y)|\ge |Y|^k/(2jv)\longrightarrow\infty ,
\]
contrary to \(G(Y)=c/B=O_c(1)\). Hence \(G\) is constant and (7) holds, as required.

## 3. Exact optimization among centered representations

Assume (7) and write its shift in lowest terms \(u/v\), \(v>0\). Its actual representation equation is
\[
 B_1 a(vY+u)^d=M v^d,\qquad \gcd(vY+u,v)=1.
\tag{14}
\]
For a prime \(q\mid B_1\), write \(b_q=v_q(B_1)>0\). Since \(\gcd(B_1,M)=1\), equation (14) forces \(q\mid v\), and gives
\(v_q(a)=d v_q(v)-b_q\).
The coefficient of \(T\) in the centered polynomial is \(ad(u/v)^{d-1}\). Its integrality at \(q\) gives
\(v_q(v)-b_q+v_q(d)\ge0\).
Here \(q>n>d\), so \(v_q(v)\ge b_q\); thus \(B_1\mid v\).

For every prime \(q\mid v\) with \(q\nmid B_1\), the constant coefficient \(a(u/v)^d+c/B\) is integral, and \(c/B=(c/B_0)/B_1\) has \(q\)-integral value. Since \(\gcd(u,v)=1\), it follows that \(v_q(a)\ge d v_q(v)\). We conclude that \(A_0=B_1 a/v^d\) is a nonzero integer. By (14),
\(A_0(vY+u)^d=M=K U^d\);
comparison of prime valuations yields
\[
 |A_0|=K w^d,\quad |vY+u|=U/w
\]
for some positive integer \(w\mid U\). This includes either sign of \(a\) when the degree is odd; the height depends only on \(|a|\). Hence
\[
 |a|=K w^d v^d/B_1\ge a_0.
\]
If \(w>1\) or \(v>B_1\), the leading coefficient alone is at least \(2^d a_0\), strictly above the canonical height (5). Thus among representations of height at most \(H_0\), necessarily \(w=1\), \(v=B_1\) and \(u\equiv U\) or \(-U\pmod {B_1}\). In particular \(|u|\ge |r|\). All nonconstant coefficient magnitudes are \(a_0\binom di(|u|/B_1)^i\) for \(0\le i\le d-1\), nondecreasing in \(|u|\). The canonical constant coefficient is less than \(a_0\) in magnitude, so no representation of this centered class can beat \(H_0\). This proves (1) once we verify (6) for every competing polynomial of height at most \(H_0\).

## 4. Canonical height and the two stated ranges

Uniformly for \(2\le d=O(\sqrt\ell)\), the actual factorial kernel satisfies
\[
 \log K=n\log d+o(n).
\tag{15}
\]
Indeed removing the fixed divisor \(B_0\mid |c|\) changes the logarithm of the \(d\)-power-free kernel by \(O_c(d)\). For \(n!\) itself use bins \(p\in(n/(j+1),n/j]\) for \(1\le j\le J=\lceil d\ell\rceil\); these primes exceed \(\sqrt n\), so their factorial valuations equal \(j\). The residue \(j\bmod d\) contributes. The remaining prime log mass with weights at most \(d\) is \(O(nd/(J+1))=o(n)\). By the classical quantitative PNT \(\theta(x)=x+O(x/\log^2 x)\), the accumulated error on these bins is \(O(nd(1+\log J)/\log^2 n)=o(n)\), since all endpoints have logarithm comparable to \(\log n\). The full main-term series is
\[
 \sum_{j\ge1}\frac{j\bmod d}{j(j+1)}=\log d
\]
by summation by parts: successive residue differences are 1 except for the multiples of \(d\), where they are \(1-d\). The omitted series tail is at most \(d/(J+1)=o(1)\). This proves (15), including uniform fixed degrees.

From (5) and (15),
\[
 \log H_0=n\log d+(d-1)\log B_1+o(n),
\tag{16}
\]
uniformly, as the ratio between \(H_0\) and \(a_0\) is between \(1\) and \((3/2)^d\).

In case 1, \(d\) is fixed, \(\beta=o(F)\), and \(\rho\le\beta\). Therefore \(\beta+d\rho=o(F)\) and \(\log H_0=o(F/d)\), so (6) applies. In case 2, apply the same checked effective abc consequence first to the primitive triple from \(n!+c=N\). Since \(c\) is fixed, its gcd costs \(O_c(1)\), \(\log\operatorname{rad}(n!)=O(n)\), and \(\operatorname{rad}(N)\le N\operatorname{rad}(B)/B\), we have
\[
 \beta-\rho\le C_0 F/\ell+O_c(n),\qquad C_0>K_0.
\]
As \(\beta\ge s\rho\), this implies
\(\beta\le(\frac{sC_0}{s-1}+o(1))F/\ell.\)
Thus \(\beta+d\rho=o(F)\) in the growing degree range, and
\[
 \frac{d\log H_0}{F}
 \le \frac{sC_0}{s-1}\frac{d^2}{\ell}+o(1)
 \le \frac{sC_0}{s-1}\kappa^2+o(1).
\]
By the strict inequality in (2) we may take \(C_0>K_0\) sufficiently close to \(K_0\), and then choose a fixed \(\vartheta<1/5\) strictly greater than this last coefficient. Hence for every polynomial of height \(H\le H_0\), hypothesis (6) holds for sufficiently large \(n\), uniformly. Centered rigidity and the exact centered optimization prove (1) in both cases; (16) gives (3).

More generally the same proof works for arbitrary \(B\) and \(2\le d=o(\ell)\) whenever \(\log B=o(F/d^2)\): the kernel estimate needed above extends to this range by the same bins and error bounds, and the canonical height then meets (6) with little-o margin. The quantitative growing-degree powerful range (2) permits canonical heights which need not be little-o of \(F/d\), so it requires the explicit residual and coefficient-separation estimates.

The canonical representation (4) always exists. The theorem excludes other representations below its explicit height, not a true exterior square owner itself; in particular it does not settle whether a fixed shifted factorial has infinitely many squarefree values.
