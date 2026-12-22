# Pell-index screen from the centered quadratic constant at actual shifted-power square owners

22 December 2026. **Unconditional except for the explicitly separated abc refinement.** This is a restricted actual ordinary-owner exclusion with no prime-height ceiling. It uses the centered residue underlying the [optimal quadratic cofactor polynomial](shifted-power-polynomial-cofactor-exact-height.md), but does not need the Diophantine input of that optimization theorem. It does not establish fixed-shift squarefree infinitude.

## Statement

Fix a positive odd squarefree integer \(c\) (including \(c=1,3\)). Work in \(X<n\le2X\) and consider genuine prime-square owners
\[
 p>X,\qquad p^2\mid 2^n+c,\qquad 2^{p-1}\not\equiv1\bmod p^2.
\]
Write \(n=2m+u,\ u\in\{0,1\}\). Let \(r\) be the centered residue of \(2^m\bmod p^2\), so \(|r|\le p^2/2\), and set
\[
 h=\frac{2^u r^2+c}{p^2}>0,\qquad D=\operatorname{sf}(2^u h),\qquad
 v=\sqrt{2^u h/D}\in\mathbb Z_{>0}.
\]
Here \(\operatorname{sf}\) denotes the positive parity kernel, not the radical. The polynomial
\[
 f(T)=2^u p^2T^2+2^{u+1}r T+h
\]
takes the actual cofactor value \((2^n+c)/p^2\) at the integer \(T=(2^m-r)/p^2\); \(h\) is its centered constant coefficient.

Fix any constant \(M>0\). Uniformly for \(2\le K\le(\log X)^M\) and \(V\ge1\), the number of rows admitting such a prime with
\[
                 c\mid h,\qquad D\le K,\qquad v\le V<p                 \tag{1}
\]
is
\[
 O_{c,M}\left(
   \frac{K X}{\log(2K)\log X}
       +K+\frac{K(\log(2V))^2}{(\log(2K))^2}
 \right).
 \tag{2}
\]
Consequently a density-one set of integer rows has no ordinary owner above \(n\) with \(c\mid h\) and
\[
          h\le \log n\,(\log_2 n)^{1-\zeta}
\]
for any fixed \(0<\zeta<1\). Taking \(D\le K=o(\log X\log_2X)\) also permits \(v\le\exp(X^{1/2-\zeta})\) for any fixed \(0<\zeta<1/2\), provided \(v<p\) (one may use \(V=\exp(X^{1/2-\zeta})<p\)). For \(c=1\) the condition \(c\mid h\) is vacuous; for \(c=3\) it is a genuine restriction.

With the separately named checked effective abc bound \(\log p\ll_c X/\log_3X\) at a genuine square owner, the first term of (2) gains the denominator factor \(\log_3X\). Thus the small-\(h\) cutoff can be enlarged to \(\log n\,\log_3 n\,(\log_2 n)^{1-\zeta}\). All iterated logs refer to natural logarithms, truncated below by one where necessary.

## 1. Reduction to a ramified negative norm

Discarding the finitely many small \(p\), we have \(p\nmid 2c\) and \(r\ne0\). If \(q\mid c\) and \(c\mid h\), then \(q\mid r\) and \(v_q(h)=1\), since \(v_q(c)=1\). Moreover \(h\) is odd when \(u=1\). Set
\[
 C=2^u c,\qquad x=2^u |r|,\qquad y=pv .
\]
Then \(C\) is squarefree, \(C\mid D\), and the exact identity becomes
\[
                         x^2-Dy^2=-C.
 \tag{3}
\]
Thus \(C\mid x\) as well. If \(D=1\), the factorization \((y-x)(y+x)=C\) bounds \(y\) by a constant, which is impossible for \(p>X\) eventually. Hence consider \(D>1\).

Let \(\varepsilon=\varepsilon_D>1\) be the fundamental positive **integral Pell unit of norm one** in the order \(\mathbb Z[\sqrt D]\) (the maximal order is not required). For \(\alpha=x+y\sqrt D\), the number
\[
 \alpha^2/C=(x^2+Dy^2)/C+(2xy/C)\sqrt D
\]
is in this order by \(C\mid x,D\), and is positive of norm one. Therefore
\[
 \alpha^2/C=\varepsilon^t,\qquad t\ge1,\qquad
 y=\frac{\sqrt C}{2\sqrt D}\big(\varepsilon^{t/2}+\varepsilon^{-t/2}\big).
 \tag{4}
\]
The positivity and norm signs follow from \(\alpha>\sqrt C\), its conjugate \(-C/\alpha<0\), and (3). If \(C>1\) and \(t\) is even, the equality \(\alpha=\sqrt C\,\varepsilon^{t/2}\) implies \(D=C\). For \(C=1\), even \(t\) is impossible because it would make \(\alpha\) a unit of norm \(+1\). We first handle odd \(t\), including any odd-\(t\) cases when \(D=C>1\).

## 2. Divisibility restricts the odd indices

If any odd-\(t\) solution exists in a particular field, the element
\[
 \alpha_1=\alpha\,\varepsilon^{-(t-1)/2}
\]
is a positive integral element of norm \(-C\) and satisfies \(\alpha_1^2/C=\varepsilon\). Thus it is unique, and for each positive odd index \(j\) the element
\[
 \alpha_j=\alpha_1\varepsilon^{(j-1)/2}
          =\alpha_1^j/C^{(j-1)/2}
          =x_j+y_j\sqrt D
\]
is integral. It has positive coordinates \(x_j,y_j\), satisfies (3), and \(C\mid x_j\); its \(y_j\) is given by (4) with \(t=j\).

For every odd \(k\mid t\), the integer \(y_k\) divides \(y_t\). To verify this without any appeal to Lucas primitive divisors, put \(\ell=t/k\) (odd) and expand \(\alpha_k^\ell/C^{(\ell-1)/2}\). In the expression for \(y_t/y_k\), the odd-\(j\) binomial term contains
\[
 C^{-(\ell-1)/2}x_k^{\ell-j}D^{(j-1)/2}.
\]
Since \(C\mid x_k,D\), its total available power of \(C\) before division is at least \((\ell-j)+(j-1)/2\ge(\ell-1)/2\). Every such term is integral, proving divisibility.

Formula (4) gives
\[
 y_k\gg_c \varepsilon^{k/2}/\sqrt D
             \gg_c \varepsilon^{(k-2)/2},\qquad
 y_t/y_k\ge\tfrac12\varepsilon^{(t-k)/2}.
\]
For the second lower bound on \(y_k\), use \(\varepsilon\ge\sqrt D\). Our actual \(y_t=pv\) has \(v\le V<p\). Two positive integral factors with product \(pv\) cannot both exceed \(V\): each would then have to be divisible by \(p\), contradicting \(p\nmid v\).

If \(t\) is odd composite, choose its largest proper divisor \(k\), so \(\sqrt t\le k\le t/3\). If \(y_t/y_k\le V\), the ratio estimate bounds \(t\) by \(O_c(1+\log(2V)/\log\varepsilon)\). Otherwise \(y_k\le V\), so the first estimate bounds \(k\) by the same order, and hence
\[
                 t\ll_c (1+\log(2V)/\log\varepsilon)^2.
 \tag{5}
\]
Thus all permissible odd indices \(t\) are prime, or satisfy (5) (including index one). This necessary condition holds regardless of the size of the prime \(p\).

## 3. The even-index case in the fixed field \(D=C>1\)

Here \(\alpha=\sqrt C\,\varepsilon^j\) for \(j=t/2\) and \(y\) is the rational coordinate
\[
                        y=x_j=(\varepsilon^j+\varepsilon^{-j})/2
\]
of the ordinary positive Pell unit. If \(j\) is a power of two, retain it. Otherwise write \(j=2^a m\) with odd \(m>1\). If \(m\) is prime, retain the index \(2^a m\). If \(m\) is composite, put \(k=2^a m/q\) with \(q\) its least prime factor. Then \(\sqrt j\le k\le j/3\), and \(j/k=q\) is odd. Chebyshev composition \(x_j=T_q(x_k)\) gives \(x_k\mid x_j\), since the integral polynomial \(T_q\) is odd. The estimates \(x_k\ge\frac12\varepsilon^k,\ x_j/x_k\ge\frac12\varepsilon^{j-k}\) give exactly the same factor argument and the index bound (5) for \(j\).

Thus for indices \(j\le T\), the candidate count in this exceptional fixed field is
\[
 O_c\big(T/\log(2T)+(1+\log(2V))^2\big).
\]
Here \(\sum_a\pi(T/2^a)\ll T/\log(2T)\), by splitting at \(2^a\le\sqrt T\) and using a geometric series for the remaining smaller arguments; powers of two are also absorbed. If odd indices occur in this field they were already counted in Section 2. There are only the two possible fixed values of \(C=2^u c\) in the application.

## 4. Counting actual owners

Every actual owner in the block \(X<n\le2X\) obeys \(p^2\le2^{2X}+c\), so \(p\ll_c 2^X\) and \(\log(pv)=O_c(X)\), using \(v<p\). From (4) and \(\log \varepsilon_D\gg\log(2D)\), all its candidate indices satisfy
\[
                t\ll_c X/\log(2D)
\]
(and similarly \(j\) in the even case). In (1), \(D\le K\le(\log X)^M\). An upper index cutoff of order \(X/\log(2D)\) therefore has logarithm comparable to \(\log X\), uniformly. Each \(D\) supplies at most
\[
 O_{c,M}\left(
 \frac{X}{\log(2D)\log X}
   +1+\frac{(\log(2V))^2}{(\log(2D))^2}
 \right)
\]
candidate indices by the elementary prime-counting upper bound and (5). Each index determines \(y\); there is at most one possible prime \(p>V\) with \(y=pv,\ v\le V\) and \(p>X\), since two such distinct primes would make either quotient exceed \(V\). We may overcount for \(D\) or indices that in fact admit no solution. The fixed-field exceptional estimates in Section 3 have the same bound.

Summing over \(2\le D\le K\), and both parities, uses \(\sum_{D\le K}(\log(2D))^{-j}\ll_j K/(\log(2K))^j\) for \(j=1,2\) (split at \(\sqrt K\)). This gives the expression (2) for the number of distinct candidate primes, up to counting each parity separately. Every actual ordinary prime \(p>X\) has order \(p\,\operatorname{ord}_p(2)>X\) modulo \(p^2\), so contributes at most one row in the original block. This proves (2).

If \(h\le H_0\), then \(D\le2H_0\), \(v\le\sqrt{2H_0}<p\) for the stated polylogarithmic cutoffs. Taking \(K=2H_0,\ V=\sqrt{2H_0}\), the second and third terms of (2) are \(O(H_0)\), and its first term is \(o(X)\) when \(H_0\le\log X(\log_2 X)^{1-\zeta}\). The same blockwise conclusion throughout dyadic blocks gives natural density one. The differing \(\log n\) and \(\log X\) scales only change fixed constants.

For the optional improvement, the [named checked effective abc estimate for actual square owners](plus-three-dyadic-early-hit-mass.md) gives \(\log p\ll X/\log_3 X\). Since \(v<p\), the bound on \(\log(pv)\) has the same size, and the index cutoff becomes \(O_c(X/(\log(2D)\log_3 X))\). Its logarithm is still comparable to \(\log X\) in this range. This supplies exactly the extra factor in the first term of (2), and proves the stated enlargement.

### Scope comparison

The earlier [quadratic root strips](prime-square-quadratic-root-strips.md) give stronger bounds for small root residues in a single prescribed polynomial prime-height range; in particular \(h\le H_0\) is such a small-root condition. Summing those strip bounds over all prime dyads up to the exponential height of actual owners is too expensive for this conclusion. The present different argument uses a ramified negative norm and the prime-coordinate divisibility in the integral Pell order, obtaining a log-height saving across the full range without an imposed prime ceiling. Related prime-coordinate Pell arguments for other neighboring kernels appear in [the factorial neighbor note](factorial-prime-coordinate-pell-neighbors.md).

The restrictions \(c\mid h\) and small parity core / moderate square part of \(h\) are essential to the stated theorem; an arbitrary centered constant need not satisfy them. Common-Wieferich owners need not be singleton rows and have not been counted here. No unrestricted owner exclusion is asserted.
