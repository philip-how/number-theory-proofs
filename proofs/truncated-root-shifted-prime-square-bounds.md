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


## Moving powers, and an automatic order constraint for \(c=1\)

The same test has a uniform quantitative form when \(m\) is allowed to grow, in the low-color case \(m=2^k\), \(j=1\). Here \(g=2\), \(h=1\), and \(A_0=2c^{m-1}\). Choose
\[
 M=(mA_0)^{e-1}(e-1)!,\qquad
 P(T)=M\sum_{i=0}^{e-1}\binom{1/m}{i}(-T/A_0)^i .
\]
These integer coefficients have a useful parity: the top coefficient is odd, since its remaining factors are \(1-qm\), and all other coefficients are even, since they retain a positive power of \(mA_0\). Thus \(P(p)\) is odd and \(Mxy\mp cP(p)\) is automatically nonzero, even for fixed \(x\) as \(m\) grows.

Since \(p/A_0>1\) and \(|\binom{1/m}{i}|\le1\), we have \(|P(p)|\le e M(p/A_0)^{e-1}\). Consequently, whenever \(p\nmid 2c\) and \(2ec\,m^{e-1}(e-1)!\le p\), the argument gives the effective necessary inequality
\[
 n\ \ge\ 1+m\big[e\log_2p-\log_2(2Mx)\big].
 \tag{2}
\]
The displayed size condition also ensures \(p>e\), so no prime-level denominators have been used improperly. For fixed odd \(x>c\) and fixed \(e\), \(\log_2 p\sim m\log_2 x\). Thus (2) gives
\[
 n\ \ge\
 \left(e-(e-1)\frac{\log_2 c}{\log_2 x}-o(1)\right)
 \frac{(\log_2 p)^2}{\log_2 x}.
\]
For \(x<c\) fixed it instead gives \((1-o(1))(\log_2p)^2/\log_2c\). The case \(x=c>1\) has no prime for \(m\ge2\). Unlike a fixed-exponent ceiling, these are quadratic lower bounds in \(\log p\) on the specified moving shapes. In particular they are stronger there than the general effective radical envelope.

For \(c=1\), the residue requirement \(n\equiv1\bmod m\) is automatic at the original dyadic rank. Indeed \(p=x^m+2\equiv3\bmod8\), so write \(\operatorname{ord}_p(2)=2d\) with \(d\) odd. Every odd prime \(q\mid p-1=x^m+1\) satisfies \(\operatorname{ord}_q(x)=2m\), as \(m\) is a power of two, and therefore \(q\equiv1\bmod 2m\). Hence \(d\equiv1\bmod2m\). If \(p\) is Wieferich to base 2, then \(2^d\equiv-1\bmod p^2\), so (2) applies directly at \(n=d\). For fixed odd \(x>1\), along any such primes as \(m\) grows one necessarily has
\[
 d\ge(2-o(1))\,\frac{(\log_2p)^2}{\log_2x}.
\]
This is an actual low-\(v_2(p-1)\) restriction; it does not require \(d\) to be prime. There is no assertion that the moving prime family is infinite.


## The full quadratic bound for \(x^m+2\) with at most two tame roots

Fix an odd integer \(x>1\) and \(e\ge2\). Let \(m\) tend to infinity through indices for which \(p=x^m+2\) is prime and \(\gcd(m,p-1)\le2\). For either sign \(\epsilon=\pm1\),
\[
 p^e\mid2^n+\epsilon
 \quad\Longrightarrow\quad
 n\ge e\,m\log_2p-O_{x,e}(m\log m).
 \tag{3}
\]
This gives the full leading coefficient \(e\) at scale \((\log_2p)^2/\log_2x\) without assuming \(n\equiv1\bmod m\). For odd prime \(m>x+1\), the required coprimality is automatic by \(p-1=x^m+1\equiv x+1\bmod m\). It also holds for powers of a fixed odd prime \(q\nmid x+1\), for clean products of odd primes \(q>x+1\) with \(\gcd(m,q-1)=1\) for every \(q\mid m\), and for powers of two (where the gcd is 2).

Choose a signed representative \(s\equiv n\bmod m\), \(-m<s<m\), and \(y=2^{(n-s)/m}\). The tame hit and its lift give
\[
 (x^s y)^m\equiv -\epsilon(-1)^s(1-p/2)^s\pmod{p^e}.
\]
For odd \(m\) there is a unique tame root of the indicated sign. For even \(m\), \(p\equiv3\bmod8\); the order of 2 has 2-adic valuation one, so the tame hit forces \(-\epsilon(-1)^s=1\), and the only tame roots are \(\pm1\). In either case Hensel gives \(M x^s y\equiv\pm P(p)\bmod p^e\), where \(M=(2m)^{e-1}(e-1)!\) and \(P(T)=M\sum_{i=0}^{e-1}\binom{s/m}{i}(-T/2)^i\). For negative \(s\) clear \(x^s\) to obtain an integer multiple \(My\mp x^{-s}P(p)\).

These multiples are nonzero for sufficiently large \(m\). If \(s=0\), use \(y>1\). Otherwise \(P\) has degree \(e-1\) and integer coefficients \(O_e(m^{e-1})\), with nonzero \(P(2)=M(-1)^{e-1}\binom{s/m-1}{e-1}\). For \(L\) the top coefficient, \(P(Z+2)-L Z^{e-1}\) is a nonzero polynomial with coefficients of the same size bound, so at \(Z=x^m\) its highest nonzero coefficient dominates every smaller term. Thus \(|P(p)|\) differs from \(|L|x^{m(e-1)}\) by a nonzero relative \(O_e(m^{e-1}x^{-m})\). If either integer multiple were zero, the power of two \(y\) would have that same relative approximation to \((|L|/M)x^{m(e-1)-s}\). The exponent of \(y\) would be \(O_{x,e}(m)\) and the rational coefficient would have logarithmic height \(O_e(\log m)\), so [Matveev's real logarithmic bound](https://doi.org/10.1070/IM2000v064n06ABEH000314) contradicts this nonzero exponential approximation.

Finally \(|P(p)|\ll_e M p^{e-1}\). Let \(s_0\) be the least nonnegative representative. If \(s_0>C_{x,e}\log m\), choose \(s=s_0-m\): then \(x^{-s}|P(p)|<p^e/2\), so \(M y\ge p^e/2\). Otherwise choose \(s=s_0\); now \(M x^s y\ge p^e/2\) for large \(m\). Taking logarithms proves (3).

At actual primitive rank for \(+1\), the square case \(e=2\) of (3) has an elementary nonvanishing proof. Put \(n=\operatorname{ord}_p(2)/2\); then \(n\mid(p-1)/2\) and under the gcd hypothesis \((n,m)=1\). For positive \(s\), \(P(p)=2m-sp\) is a unit at every prime of \(m\), while \(2mx^sy\) is not. For negative \(s=-u\) and even \(m\), \(u\) is odd, so \(P(p)=2m+up\) is odd and \(2my\) even. For negative \(s=-u\) and odd \(m\), the same parity argument covers odd \(u\); even \(u\) has negative Hensel sign, so positivity prevents equality. This gives an elementary actual Wieferich constraint with the full leading coefficient 2 on the stated prime shapes.
