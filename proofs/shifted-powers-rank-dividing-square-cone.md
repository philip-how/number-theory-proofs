# Ordinary and Wieferich square exclusions in a rank-dividing cone

*AI-assisted proof note for fixed \(2^n+3\). The ordinary and first-power bounds are elementary and unconditional. The extra Wieferich square bound uses the independently checked rational \(abc\) inequality. All restrictions below concern the specified cone, not every candidate prime.*

Fix coprime integers \(A>1,c\) with \(|c|>1\), and put \(n=Rr\) with \(r\) prime, \(X<r\le2X\), \(1\le R\le L\). If an actual prime \(p=kr+1\), \(k\le K\), divides \(A^n+c\), then
\[
                       p\mid(-c)^k-1,
\]
since \(p-1\mid nk\). This uses only \(p\equiv1\bmod r\), not the stronger condition \(r\mid\operatorname{ord}_p(A)\). It excludes a prime throughout all multiples of \(r\) if the companion fails. It does not restrict \(p\not\equiv1\bmod r\).

For each \(k\), the number of possible \(p\) is at most
\((k\log|c|+O_c(1))/\log(kX+1)\), and each \((k,p)\) determines \(r\) uniquely. Since \(r,p\) are odd for large \(X\), \(k\) is even. For \(K=X^{1/2+o(1)}\), split off \(k\le K/\log X\) to get
\[
       \#\{r\text{ failing at any multiple at first power}\}
          \le\left(\frac{\log|c|}{6}+o(1)\right)\frac{K^2}{\log X}.
\]
Thus \(K=o(\sqrt X)\) is clear for relative density one of prime \(r\), and \(K=C\sqrt X\) is clear for positive relative density when \(C<\sqrt{6/\log|c|}\). The same bound on the number of exceptional odd integers \(r\) gives positive density up to \(C\sqrt{X\log X}\) for \(C<\sqrt{3/\log|c|}\). Compare the [previous exclusions for sparse prescribed companions](plus-three-order-drop-companion-coverings.md); here every \(k\) up to the cutoff is counted.

## Actual ordinary square divisors on the two-dimensional family

For \(p\) ordinary to base \(A\), \(\operatorname{ord}_{p^2}(A)=p\operatorname{ord}_p(A)\), and \(p\nmid r\), so the order of \(A^r\) modulo \(p^2\) is still a multiple of \(p\). At most \(1+L/p\) choices of \(R\) can be square-hit for any candidate \((k,p)\). The above count gives at most \(O_c((K^2+LK/X)/\log X)\) affected pairs \((r,R)\). Indeed use \(p\ge kX\) and sum each contribution. Relative to all \((1+o(1))XL/\log X\) pairs, the bound is \(O_c(K^2/(XL)+K/X^2)\). In particular if \(L=X^\alpha\) with \(0<\alpha\le1\), almost all pairs are clear in this cone up to \(p=r^{(3+\alpha)/2-o(1)}\), where the cutoff can for example use a factor \(1/\log X\) below the limiting power. When \(L<X\), the large prime divisor \(r\) of an exponent in this family is unique.

The same product argument also works for unrestricted \(n\in[X,2X]\): if \(p>X\) is ordinary and \(k=(p-1)/\gcd(n,p-1)\le K\), a hit requires \(p\mid(-c)^k-1\). The possible primes number \(O_c(K^2/\log X)\), and each lifted progression of period at least \(p\) hits at most one row in this interval. Thus \(K=o(\sqrt{X\log X})\) is clear for almost all unrestricted rows, in this order-index cone.

## Common-Wieferich squares, without assuming a wild period

For a prime \(p\nmid Ac\) Wieferich to base \(A\), an actual square hit \(A^{Rr}\equiv -c\bmod p^2\) forces \((-c)^{p-1}\equiv1\bmod p^2\), so \(p\) is Wieferich to \(-c\) as well. Let \(e=\operatorname{ord}_p(-c)\). Then \(e\mid k\), and \(p^2\mid(-c)^e-1\). Moreover the period of a possible \(R\)-hit is the order of \(A^r\) modulo \(p^2\), which is at least \(e\) because its subgroup modulo \(p\) contains \(-c\). Thus the number of hits in \(1\le R\le L\) for this \((p,r)\) is at most \(1+L/e\).

By the [checked rational \(abc\) inequality](https://math.mit.edu/~drew/abc/), the excess radical log mass of \((-c)^e-1\) is \(O_c(e/\log_3 e)\) for large \(e\); apply the standard log-radical form to the sum or difference of 1 and \(|c|^e\), absorbing the fixed support of \(c\). Thus at most \(O_c(e/(\log X\,\log_3 e))\) different \(p>X\) can appear for large \(e\), with bounded small \(e\) contributing none for large \(X\). If \(K\le X^B\) with fixed \(B\), each \(p\le2XK+1\) can have at most \(O_B(1)\) prime divisors \(r>X\) of \(p-1\). Summing \(e\le K\) gives
\[
 \#\{\text{affected pairs}\}
          \ \ll_{B,c}\ \frac{K^2+LK}{\log X\,\log_3 K}
\]
as \(K\to\infty\). We may replace \(\log_3 e\) by a fixed positive minimum for small \(e\) before summing; the large half of the sum supplies the scale shown. Therefore \(K=o(\sqrt{XL\log_3 K})\), \(K=o(X\log_3 K)\) suffice for relative density one in this common-Wieferich cone. For \(L\asymp X\), combining the ordinary and common-Wieferich estimates clears both types in this cone through \(p\le r^2/\log r\) on a relative density-one set of pairs.

None of these conclusions forces a square witness to have \(r\mid p-1\), or forces its residual order to be small on unrestricted rows. In particular the argument does not establish fully squarefree rows of any fixed shift.
