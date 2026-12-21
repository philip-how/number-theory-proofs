# Growing-degree factorial cofactor exclusion from effective abc

*AI-assisted proof note, using the independently checked Alpöge–Anonymous–Claude [explicit rational abc bound](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), with [independent verification, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). This note is not itself a Lean formalization.* Put \(F=\log(n!)\), \(\ell=\log\log n\) (natural logarithms) and
\[
 K_0=12\log 2 .
\]
Consider \(n!+c=Bf(Y)\) with \(B\ge1\), \(c\ne0\), \(f(T)=aT^d+bT^{d-1}+\cdots\in\mathbb Z[T]\), \(d\ge2\), and \(Y\in\mathbb Z\). Allow all data to vary with \(n\). Fix positive margins \(\xi,\varepsilon\). Assume
\[
 \log(2+|c|+\|f\|_\infty)=o(F/d),\qquad
 \log|ac|\le(\log d-\xi)n .                                                \tag{1}
\]
For all sufficiently large \(n\), no solution exists under either of the following conditions:
\[
\begin{array}{ll}
\text{(i)} & B\operatorname{rad}(B)^d\le(n!+c)^{1-\delta},\
             d\le(\delta/K_0-\varepsilon)\ell,\qquad 0<\delta\le1;\\[2mm]
\text{(ii)} & \text{every exponent in }B\text{ is at least a fixed }r\ge2,\
               d\le((r-1)/(r K_0)-\varepsilon)\ell .
\end{array}
\]
Thus for square multipliers the degree can grow as \((1/(2K_0)-\varepsilon)\log\log n\), with no owner cap. This strengthens the [fixed-degree classification](factorial-all-size-cofactor-classification-abc.md) in both degree and the admissible heights of the lower coefficients. It does not exclude arbitrary cofactors.

## 1. Available effective exponent

The independently verified rational statement gives, at exponent increment \(1/(j+1)\), the multiplier \(K_j=T_3(12j+90)\), where \(T_0(x)=x\) and \(T_{r+1}(x)=2^{T_r(x)}\). Write \(\log^{[2]} x=\log x/\log 2\) for the base-two logarithm. Take
\[
 j=\left\lfloor \frac{\log^{[2]}(\log^{[2]}(\sqrt n/\log2))-90}{12}\right\rfloor.
\]
Then \(\log K_j\le\sqrt n\), \(j=\ell/(12\log2)+O(1)\), and the log radical of a primitive positive additive triple of largest logarithmic height \(X\) is at least \((1-1/(j+2))(X-\sqrt n)\). In particular for any fixed \(C_0>K_0\), uniformly at heights \(X\gg F/d\) with \(d=O(\ell)\), this exceeds \((1-\eta)X\) with \(\eta=C_0/\ell\), for all sufficiently large \(n\). This is the only effective abc input required below. It upgrades the previous version based on the [OpenAI effective threshold](https://math.mit.edu/~drew/abc/#effectiveabc), which used \(3{,}200{,}000\log2\) and \(\log\log\log n\).

Write \(N=n!+c\), \(\beta=\log B\), \(\rho=\log\operatorname{rad}(B)\). By (1), \(\log|c|=O(n\log d)=o(F)\), and \(N=(1+o(1))n!\). Apply effective abc to the primitive triple from \(n!+c\), dividing by the gcd at most \(|c|\). Its largest log height is \(F-O(\log(2+|c|))\); \(\log\operatorname{rad}(n!)=O(n)\). Since \(\operatorname{rad}(N)\le N\operatorname{rad}(B)/B\), we obtain
\[
 \beta-\rho\le\eta F+O(n+\log(2+|c|)).
\]
Under (ii), \(\beta\ge r\rho\), so
\[
 \beta+d\rho \le \frac{r+d}{r-1}\eta F+o(F),                                  \tag{2}
\]
where \(dn\log d=o(F)\). Under (i) the corresponding bound is \((1-\delta)F+o(1)\) directly. Choose \(C_0\) sufficiently close to \(K_0\) in terms of the fixed margin so that these estimates leave
\[
 F-\beta-d\rho - d\eta F \ge \gamma F                                        \tag{3}
\]
with a fixed \(\gamma>0\). In particular \(F-\beta\gg F\), and this argument also covers the case \(B=1\).

## 2. The residual estimate with uniform degree

Let \(A=d^d a^{d-1}\), \(L(Y)=daY+b\), \(R(Y)=Af(Y)-L(Y)^d\), and \(V=Ac-BR(Y)\). Then
\[
 B L(Y)^d=A n!+V .
\]
From \(f(Y)=N/B\) and the crude upper bound \((d+1)\max(1,\|f\|_\infty)\max(1,|Y|)^d\), (1) and (3) give \(|Y|\gg\max(1,\|f\|_\infty)\) with a ratio tending to infinity. Geometric summation of the lower terms gives
\[
 f(Y)=aY^d(1+o(1)),\qquad
 \log|B L(Y)^d|=F+\log|A|+O(1).
\]
For even degree \(a>0\) in any large solution; in odd degree \(A>0\) automatically. Thus the leading term on the right is positive.

To estimate \(R(Y)\), bound the polynomial tail of \(Af(Y)\) below degree \(d-1\) by \(O(|A|\max(1,\|f\|_\infty)|Y|^{d-2})\). In the binomial tail of \(L(Y)^d\), put \(s=b/(daY)\). Since \(d|s|=o(1)\), the second and higher terms are bounded by \(O(|daY|^d d^2 |s|^2)=O(|A|\,|b|^2 |Y|^{d-2}/|a|)\), with absolute constants. This estimates the remainder at the actual input rather than allowing the log coefficient height to be multiplied unnecessarily by \(d\). With \(h_*=\max(\log(2+|c|),\,2\log(2+|b|),\,\log(2+\|f\|_\infty))=o(F/d)\), a nonzero residual satisfies
\[
 \log|V|\le \log A+(1-2/d)F+(2/d)\beta+h_*+O(1).                              \tag{4}
\]
In particular \(V=o(A n!)\).

Put \(g=\gcd(A n!,V)\), \(T=|B L(Y)^d|/g\), \(t=\log T\). The primitive triple from this equation has radical at most
\[
 \operatorname{rad}(A n!)\frac{|V|}{g}\operatorname{rad}(B)
        \left(\frac{T|Ac|}{B}\right)^{1/d}.
\]
Indeed \(\gcd(B,g)\mid Ac\); the quotient \(B/\gcd(B,g)\) divides \(T\); outside primes of \(B\) or \(g\), the exponents in \(T\) are multiples of \(d\). Use \(\log\operatorname{rad}(A n!)=O(n+\log d+\log(2+|a|))\), not \(\log A+O(n)\). Combining with (4) yields the deficit
\[
 t-\log\operatorname{rad}(\text{primitive triple})
 \ge \frac{F-\beta-d\rho+\log g}{d}
     -h_* - O(n+\log d+\log(2+|a|)+\log(2+|c|)/d).
\]
The error terms are \(o(F/d)\). Also \(t\ge 2(F-\beta)/d-h_*-O(1)\gg F/d\) by \(g\le|V|\), and the largest term of the primitive positive triple has log \(t+o(1)\le (1+o(1))F\). By (3), the deficit exceeds \(\eta\) times that height, contradicting effective abc. Hence \(V=0\).

## 3. Excluding zero residual with moving shifts

For primes \(p>\sqrt n\), the valuation \(j=v_p(n!)\) equals \(\lfloor n/p\rfloor\), and \(p\nmid d\) for the degrees in question. From \(B L(Y)^d=A n!\) one has
\[
 v_p(a)+v_p(B)\equiv j\pmod d,\qquad
 v_p(c)\ge \min(v_p(B),j)
\]
(the second because \(B\mid n!+c\)). If \(v_p(B)\le j\), the sum \(v_p(a)+v_p(c)\) is at least \(v_p(a)+v_p(B)\), and hence at least the least nonnegative residue \(j\bmod d\). If \(v_p(B)>j\), the same conclusion follows from \(v_p(c)\ge j\). Thus
\[
 \log|ac|\ge \sum_{p>\sqrt n}(\lfloor n/p\rfloor\bmod d)\log p
       = n(\log d-o(1))
\]
as a lower bound, uniformly for the indicated degrees. To verify the needed lower bound, use bins \(p\in(n/(j+1),n/j]\) up to \(J=\lceil d\log\log n\rceil\), with [the classical \(\theta(x)=x+O(x/\log^2 x)\) estimate](https://arxiv.org/abs/1002.0442) uniformly there. The total prime number theorem error divided by \(n\) is \(O(d(1+\log J)/\log^2 n)=o(1)\), and the omitted deterministic tail is at most \((d-1)/(J+1)=o(1)\). The full series is \(\sum_{j\ge1}(j\bmod d)/(j(j+1))=\log d\) by summation by parts. This violates (1), completing the proof.
