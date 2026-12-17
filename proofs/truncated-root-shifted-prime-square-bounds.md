# A truncated-root square-divisor bound at shifted-power primes

*AI-assisted proof note, December 2026. This bounds actual prime-power witnesses of prescribed prime shape. It neither asserts infinitude of primes of that shape nor excludes unstructured Wieferich primes.*

Fix an even integer \(m\ge2\), \(1\le j<m\), a fixed positive odd integer \(c\), and a depth \(e\ge2\). Consider
\[
 n\equiv j\pmod m,\qquad p=x^m+A_0,\qquad A_0=2^j c^{m-1},
\]
with \(x>0\) and \(p\) prime. Write \(g=\gcd(m,p-1)\), which is even for odd \(p\). Then for sufficiently large \(p\), an actual hit satisfies
\[
 \boxed{\quad p^e\mid 2^n+c
 \quad\Longrightarrow\quad
 p\ll_{m,j,c,e} 2^{(n-j)/(2me/g-1)} .\quad}
 \tag{1}
\]
The implicit constant is uniform over the finitely many possible \(g\). The exponent always improves on the elementary size exponent \(1/e\), since \(2me/g-1\ge 2e-1>e\).

## Proof by a truncated local root

Set \(y=2^{(n-j)/m}\) and \(w=xy/c\), both considered at the \(p\)-adic place when needed. The square-depth hypothesis and the defining prime shape give
\[
 2^j y^m\equiv-c\bmod p^e,\qquad
 w^m\equiv1-p/A_0\bmod p^e.
\]
Modulo \(p\), the order of \(w\) divides \(g\). Thus with \(h=g/2\), the unit \(w^h\) reduces to \(+1\) or \(-1\). Hensel's lemma at these two roots, applied to the exponent \(m/h\) (even and prime to large \(p\)), yields
\[
 w^h\equiv \pm\sum_{i=0}^{e-1}\binom{h/m}{i}(-p/A_0)^i\pmod{p^e}.
\]
Choose a fixed integer \(M\) clearing the denominators in that truncated polynomial, and write \(P(T)=M\sum_{i=0}^{e-1}\binom{h/m}{i}(-T/A_0)^i\in\mathbb Z[T]\). Therefore
\[
 p^e \mid M(xy)^h\mp c^h P(p).
\]
The displayed integer cannot be zero for large \(x\). Equality would force \(x\mid c^hP(p)\) and, since \(p\equiv A_0\bmod x\), would force \(x\mid c^hP(A_0)\). But
\[
 P(A_0)=M(-1)^{e-1}\binom{h/m-1}{e-1}\ne0.
\]
The second term has magnitude \(O_{m,j,c,e}(p^{e-1})\), so \(x^h y^h\gg p^e\). Using \(x\asymp p^{1/m}\) and the expression for \(y\) gives (1).

At depth two this has a simple finite form. Take \(M=(m/h)A_0\), so \(P(p)=M-p\). The multiple \(M(xy)^h\mp c^h(M-p)\) of \(p^2\) is nonzero even without the large-\(x\) argument: the first term is even and the second odd for odd \(p\). Hence, whenever \(p\nmid M\),
\[
 M x^h y^h \ \ge\ p^2-c^h|M-p|.
\]

## Low-dyadic-valuation examples

If \(m\) is a power of two and \(j=1\), then \(p\equiv 1+2c\pmod8\), which is 3 or 7 modulo 8. Consequently \(g=2\), and (1) has exponent \((n-1)/(me-1)\). In particular it covers \(p=x^m+2\) for fixed \(+1\), and \(p=x^m+2\cdot3^{m-1}\) for fixed \(+3\). The small actual contact \(7^2\mid2^{17}+3\) fits the latter with \(m=2,\ x=1\). More generally if \(m=2^k\) and \(1\le j<k\), then \(v_2(p-1)=j\): \(x\) is odd and \(x^m\equiv1\bmod2^{k+2}\), while \(v_2(A_0)=j\).

For \(c=1,\ j=1\) and odd prime \(n\), an odd prime \(p>3\) dividing the term has exact order \(2n\) (the only smaller even order is 2). Thus (1) really does exclude primitive Wieferich providers of this shape above its displayed frontier. Generic low-\(v_2(p-1)\) providers need not have this prime shape. At fixed parameters the checked effective radical theorem gives a stronger asymptotic global height envelope; the argument here is independent and elementary.
