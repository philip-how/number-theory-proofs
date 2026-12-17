# Unconditional removal of the cofactor exception for split-neighbor powers

*AI-assisted proof note. This concerns the specified smooth-neighbor powers, not generic singleton owners.*

Fix a nonzero integer \(c\) and consider an actual *single* square witness \(p^2\mid n!+c\), \(p>n\). Let \(r,s\) be fixed nonnegative integers and put \(d=r+s\), \(F(T)=(-1)^r(T-1)^r(T+1)^s\), so \(F(0)=1\). For the choices below, the [cofactor inverse congruence](factorial-isolated-smooth-neighbor-support.md) gives the unconditional pointwise implication
\[
(p-1)^r(p+1)^s\mid n!\quad\Longrightarrow\quad
p\le(1+o(1))(n!)^{1/(d+2)}
\]
for such a witness. More generally the partial smooth divisor \(D=\gcd(n!,(p-1)^r(p+1)^s)\) satisfies \(p^2(D-|cB_2(p)|)\le n!+c\) whenever \(D>|cB_2(p)|\), with \(B_2\) defined below. No repeat contact or p-adic phase bound is assumed.

The unconditional choices are:
- all \(r,s\ge2\);
- a single nonzero exponent at least \(3\);
- \(\{r,s\}=\{1,2\}\), and one exponent \(1\) with the other at least \(4\);
- the sign-only cases \(r=2,s=0,c>0\) and \(r=0,s=2,c<0\).

For \(r=s=1\) the standard normalized-square exception is kept (previously shown density zero). For the unlisted nonzero choices the general inverse certificate with its explicit exception still applies; no unconditional pointwise elimination of all those exceptions is claimed here.

## Exact exception

Put \(u=s-r\). Since \(F=1+uT+T^2G\), its inverse polynomial modulo \(F\) is
\[
B_2=u^2+(uT-1)G,\qquad T^2B_2-1=(uT-1)F.
\]
Thus the only way to avoid the pointwise cutoff while \(D>|cB_2(p)|\) is
\[
n!=c(-1)^r(p-1)^r(p+1)^s(up-1). \tag{1}
\]
If \(u=0\) or \(u=\pm1\), the right-hand side of (1) is a fixed sign times \(c(p^2-1)^t\), with \(t=\max(r,s)\). For \(t\ge2\), a prime \(q\in(n/2,n]\), \(q\nmid c\), has \(v_q(n!)=1\), ruling this out. For \(r=2,s=0\), \(B_2(T)=3-2T<0\) at large \(T\), so \(c>0\) makes the exception impossible directly. For \(r=0,s=2\), \(B_2(T)=3+2T>0\), giving the same for \(c<0\).

## Factorial valuation mass outside fixed multiples

For a fixed modulus \(M\) and a fixed subset \(J\subset\mathbb Z/M\mathbb Z\), the contribution to \(\log(n!)\) of primes \(q\) with \(v_q(n!)\bmod M\in J\) is at least
\[
\left(\frac5{11}\frac{|J|}{M}-o(1)\right)n\log n. \tag{2}
\]
Here is the argument with a little-oh interpreted as the liminf lower bound. Fix \(6/11<\beta<\gamma<1\) and use only \(n^\beta<q\le n^\gamma\), so that \(v_q(n!)=\lfloor n/q\rfloor\). The residue \(j\) corresponds to \(\{n/(M q)\}\in[j/M,(j+1)/M)\). By [Saffari–Vaughan, Theorem 10](https://doi.org/10.5802/aif.649), with \(x=n/M\), the sum of \(\log q\) over such a residue \(j\) and \(q\le y\) is \((1/M+o(1))y\), uniformly for \(n^\beta\le y\le n^\gamma\). Their factor \(F(\alpha,x/y)\) tends uniformly to \(\alpha\) here, from its formula (equivalently integrate the periodic indicator against \((x/y)v^{-2}\) on \(v\ge x/y\); the centered periodic function has bounded primitive). Boundary primes dividing \(n\) have negligible weighted mass. Partial summation gives \((\gamma-\beta)|J|\log n/M+o(\log n)\) for the corresponding sum of \((\log q)/q\). Multiply by \(n\); the error from replacing \(n/q\) by its floor is \(O(n^\gamma)\). Letting \(\beta\downarrow6/11\) and \(\gamma\uparrow1\) proves (2).

When \(u\ne0,\pm1\), the three linear factors \(p-1,p+1,up-1\) have pairwise integer gcd bounded by constants depending on \(u\); after omitting finitely many fixed primes (including those dividing \(c\)), any prime in (1) divides at most one of them. Also \(\log p=(1/(d+1)+o(1))n\log n\).

- If \(r,s\ge2\) and \(|r-s|\ge2\), every prime whose factorial valuation is divisible by neither \(r\) nor \(s\) must lie with its whole valuation in \(up-1\). The proportion of such residue classes is \(1-1/r-1/s+1/\mathrm{lcm}(r,s)\). Its product with \(5/11\) is greater than \(1/(r+s+1)\): for \(r,s\ge3\) it is at least \(5/33>1/7\); if the smaller exponent is 2, the other is at least 4, and the factor in parentheses is at least \(2/5\). This contradicts the log size of \(up-1\).
- With only one exponent \(r\ge3\), all primes whose factorial valuation is not divisible by \(r\) must lie in the linear factor \(up-1\). The forced mass exceeds its size since \((5/11)(1-1/r)>1/(r+1)\).
- If one exponent is 1 and the other \(r\ge4\), all primes whose factorial valuation is not divisible by \(r\) must lie in the product of the two linear factors having exponent one. Inequality \((5/11)(1-1/r)>2/(r+2)\), true for \(r\ge4\), contradicts the log size of their product.

Thus (1) is impossible in the stated choices. For full \(D=(p-1)^r(p+1)^s\), its size is \(p^d(1+O(1/p))\) whereas \(B_2=O(p^{d-1})\); (3) gives the claimed exponent. Unlike a single cyclotomic factor of high degree, these split-neighbor powers have no scarce fixed residue class containing all their large factors, so the exponent gain of two is not merely restating a prime-support bound. No abc theorem is used in this appendix.