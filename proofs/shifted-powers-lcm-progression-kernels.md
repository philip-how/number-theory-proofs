# Larger squarefree kernels on LCM progressions

*AI-assisted proof note. This strengthens the control of near-square-root divisors, not the existence of wholly squarefree values.*

Fix \(c>0\), and let \(D_n\) be the parity kernel of \(2^n+c\). For every \(\epsilon>0\), all but \(O_{c,\epsilon}(X^\epsilon)\) exponents \(X\le n\le2X\) satisfy
\[
 D_n\gg_{c,\epsilon}\frac{n^2\,4^{\omega(D_n)}}{(\log\log n)^2}.
\]
There is a prescribed progression containing \(X^{1-o(1)}\) exponents in that dyad on which the logarithmic denominator can be omitted, again outside \(O_{c,\epsilon}(X^\epsilon)\) exponents. More explicitly, fix \(0<\beta<1\), put \(z=(\log X)^\beta\), and use
\[
 n\equiv v_2(c)\pmod{\operatorname{lcm}_{3\le p\le z,\ p\ {\rm prime}}(p-1)}.
\]
With the checked all-number-fields Dedekind ERH as an input, there are no exceptional exponents in either statement for large \(X\). The unconditional results use neither abc nor ERH.

## Transfer of a short Euler product

Extract \(2^{v_2(c)}\), which changes the parity kernel and the genus factor by bounded constants; write \(c'\) for the resulting odd shift and \(j=n-v_2(c)\). Write \(c'=c_0w^2\) with \(c_0\) odd squarefree, and \(2^j+c'=D y^2\). As in the [pointwise square-kernel proof](shifted-powers-pointwise-square-kernel.md), \(K=\mathbb Q(\sqrt{c_0D})\) has positive fundamental discriminant \(c_0D\) and
\[
 j\,2^{\omega(D)}\ll_c \sqrt D\,L(1,\chi_{c_0D}).
\]
The finitely many degenerate square cases are irrelevant. That proof also shows distinct large exponents have distinct parity kernels; hence the discriminants in the displayed relation are distinct.

Fix a constant \(B>2\). For \(D>X^B\) both asserted bounds are automatic, using \(4^{\omega(D)}\ll_u D^u\) for any fixed \(0<u<1-2/B\). In the other cases the discriminants are \(O_c(X^B)\). [Lamzouri's short Euler product, Proposition 3.2](https://arxiv.org/pdf/1501.01003#page=9), with a sufficiently large fixed \(A\), gives
\[
 L(1,\chi_{c_0D}) \ll
 \prod_{p\le (\log(CX^B))^A}
 \left(1-\frac{\chi_{c_0D}(p)}p\right)^{-1}
\]
outside \(O_{c,\epsilon}(X^\epsilon)\) discriminants: choose \(A>B/\epsilon\) with strict margin. Injectivity gives the same bound on exceptional exponents. Replacing the character by 1 bounds this product by \(O_{c,\epsilon}(\log\log X)\).

On the specified progression, for every odd prime \(p\le z\) not dividing \(c'(1+c')\),
\[
 D y^2=2^j+c'\equiv1+c'\pmod p,\qquad
 \chi_{c_0D}(p)=\left(\frac{c'(1+c')}{p}\right).
\]
The right side comes from a fixed nonprincipal quadratic character, since the coprime consecutive positive integers \(c'\) and \(1+c'\) have nonsquare product. Its Euler product through \(z\) is bounded; the omitted fixed primes affect only the constant. The product over the remaining primes up to \(y_0=(\log(CX^B))^A\) is at most \(\prod_{z<p\le y_0}(1-1/p)^{-1}\ll\log y_0/\log z=O_{A,\beta}(1)\). This yields the stronger bound without the logarithmic denominator. The modulus is at most \(\operatorname{lcm}(1,\ldots,\lfloor z\rfloor)=\exp(O(z))=X^{o(1)}\), giving the claimed sample size.

## Pointwise form from the checked ERH input

The [all-number-fields Dedekind ERH result](https://github.com/openai/math/blob/0a7d702ba75d/lean/docs/384.md), with [independent verification](https://math.mit.edu/~drew/erh/), implies Dirichlet GRH for these quadratic characters from \(\zeta_K(s)=\zeta(s)L(s,\chi_{c_0D})\). The classical character prime-sum bound on GRH, \(\sum_{j\le t}\Lambda(j)\chi(j)\ll \sqrt t\log^2(qt)\) for conductor \(q\), gives the short Euler product pointwise by partial summation. For \(q\ll_c X^B\), truncate at \(y_0=(\log X)^6\): the remaining log-series is \(O(\log^2(qy_0)/(\sqrt{y_0}\log y_0))=o(1)\), and completing the prime-power factors is harmless. The same two comparisons now apply to every exponent. This deduction uses the checked ERH theorem; the kernel deduction itself is not Lean-formalized.

In particular for \(c=3\), the selected local character is \((3/p)\) away from 2 and 3. On the progression every square divisor is bounded by \(O_c(2^{n/2}/n)\) after the stated exceptions, and the full parity-kernel bound saves the further factor \(2^{\omega(D_n)}\) in its square root. This still leaves square divisors well below the square-root scale.
