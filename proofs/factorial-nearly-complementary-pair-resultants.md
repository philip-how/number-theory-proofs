# Nearly complementary factorial pairs modulo a prime square

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Let \(p\) be odd and \(p\nmid c\). Suppose four factorial rows (allowing overlap) in \(0,\ldots,p-1\) all equal \(-c\bmod p^2\). Pair the rows into \((n,m)\), \((n',m')\). We obtain nonzero integer certificates for configurations with two nearly complementary pairs, including when \(c\) varies with \(p\). These do not bound an isolated square hit.

## Two pairs at the same nonzero deviation

Take distinct unordered pairs with \(n<m,\ n'<m',\ n<n'\), and \(n+m=n'+m'=p-1+h\) for \(0<|h|<p\). Put \(g=n'-n\), \(P_g(X)=\prod_{j=1}^g(X+j)\), and let \(\alpha_i\) be the roots of \(P_g(Y-(g+1)/2)-1\). Define
\[
 S_g(T)=\prod_{i<j}(T-\alpha_i-\alpha_j),\qquad
 U_g(T)=
 \begin{cases}
  S_g(T),&g\text{ odd},\\
  S_g(T)/T^{g/2},&g\text{ even}.
 \end{cases}
\]
The pair sums are algebraic integers, since the uncentered roots are integral and the pair sum is shifted by the integer \(g+1\); their symmetric polynomial is in \(\mathbb Z[T]\). For even \(g\) the centered roots come in opposite pairs, explaining the indicated factor. Centered roots are distinct, because \(P_g-1\) is irreducible as shown below. None of those centered roots is zero for even \(g\): \(P_g(-(g+1)/2)\) has denominator \(2^g\) in lowest terms.

Taking factorial ratios gives \(P_g(n)\equiv1\) and \(P_g(n-h-p)\equiv(-1)^g\bmod p^2\). For the latter, replace each term of \(P_g(m')\) by the negative of its reversed counterpart. Since \(P_g(-g-1-X)=(-1)^gP_g(X)\), the two centered roots in \(\mathbb Z/p^2\mathbb Z\) are
\[
 u=n+(g+1)/2,\qquad v=h+p-u.
\]
Their difference \(n-m'\) is a unit, so their two linear factors both divide the centered polynomial and can be divided out successively. Adjoin the remaining roots in a finite free splitting algebra by adjoining one root of a monic polynomial at a time. The pair-sum polynomial then contains \(T-(u+v)\) as a factor. Since the base ring injects into that algebra, \(S_g(h+p)=0\bmod p^2\) without any assumption about separability modulo \(p\). If \(g\) is even, we can divide by the power of \(h+p\) since \(p\nmid h\). Thus
\[
 p^2\mid U_g(h+p),\qquad
 p\mid U_g(h),\qquad
 U_g(h)/p\equiv-U_g'(h)\pmod p.
\]

For nonvanishing, \(P_g-1\) is irreducible: a monic proper integral factor of degree at most \(g/2\) takes values \(\pm1\) at \(-1,\ldots,-g\). Subtracting 1 from its square either has too many roots or is exactly \(P_g\) by the degree and leading coefficient. The latter would make the factor divide both \(P_g-1\) and \(P_g+1\), which is impossible. If \(U_g(h)=0\) at a nonzero integer \(h\), then \(P_g(X)-1\) and \(P_g(X-h)-(-1)^g\) have a common root; their equal degree and monicity force equality. The coefficients of \(X^{g-1}\) then force \(h=0\). Each root of \(P_g-1\) lies at distance at most 1 from one of \(-1,\ldots,-g\), so \(|\alpha_i|\le(g+1)/2\). Consequently
\[
 1\le |U_g(h)|\le(|h|+g+1)^{D_g},\qquad
 D_g=\deg U_g=\binom g2-\mathbf1_{2\mid g}\,g/2 .
\]
For \(g=1,2\), \(U_g=1\), so no pair of pairs occurs. For a fixed nonzero \(h\), the bound gives \(g\ge(2-o(1))\sqrt{\log p/\log\log p}\). The number of distinct primes in \(P<p\le2P\) admitting any such configuration with \(0<|h|\le H<P\) and \(g\le G\) is
\[
 O\!\left(HG^3\,\frac{\log(2H+G)}{\log P}\right).
\]
Indeed each nonzero \(U_g(h)\) can have at most \(\log |U_g(h)|/\log P\) prime divisors in the band. In particular for \(H=P^\eta\) almost every prime admits no such gap \(g\le P^{(1-\eta)/3-\epsilon}\).

## A simultaneous gap obstruction, and the two endpoints

The first nonconstant polynomials are \(U_3(T)=T^3-T+1\) and \(U_4(T)=T^4-5T^2+8\). A 3-cycle in the splitting field of the cubic rules out its roots. Independently, \((-7/p)=-1\) rules out the quartic roots since the quadratic in \(T^2\) has discriminant \(-7\). The cubic has Galois group \(S_3\) and unique quadratic subfield \(\mathbb Q(\sqrt{-23})\), distinct from \(\mathbb Q(\sqrt{-7})\). By Chebotarev this chosen conjunction has density \(1/6\) and bars gaps 1 through 4 for **every** nonzero shared deviation.

The certified prime \(349871\) has no roots and no repeated roots for every \(U_g\), \(3\le g\le17\). The simultaneous Frobenius class of that prime therefore gives a positive-density gap obstruction through 17, again for all nonzero shared deviations. For reproducibility, the following Sage code computes pair powers by Newton identities over the prime field; all divisions used are permissible.

~~~sage
p = 349871
assert is_prime(p)
k = GF(p)
R = PolynomialRing(k, 'z')
z = R.gen()
for g in range(3, 18):
    A = prod(z + 2*j-g-1 for j in range(1,g+1)) - 2**g
    M = g*(g-1)//2
    s, t, C = [k(g)], [k(M)], [k(1)]
    for i in range(1,M+1):
        s.append(-sum(A[g-j]*(i if j == i else s[i-j])
                      for j in range(1,min(g,i)+1)))
        t.append((sum(binomial(i,j)*s[j]*s[i-j]
                      for j in range(i+1)) - 2**i*s[i])/2)
        C.append(-sum(C[i-j]*t[j] for j in range(1,i+1))/i)
    m = M-g//2 if g%2 == 0 else M
    assert all(c == 0 for c in C[m+1:])
    U = sum(C[j]*z**(m-j)/k(2)**j for j in range(m+1))
    assert gcd(U, U.derivative()) == 1
    assert gcd(U, power_mod(z,p,U)-z) == 1
~~~

Here \(A\) has roots \(2\alpha_i\). Its power sums are \(s_i\), and \(t_i\) sums powers of their distinct unordered pair sums. The division by powers of 2 reverts to the original pair sums. The same computation was independently verified using the exterior-square additive operator and modular polynomial arithmetic.

For fixed \(g\ge3\) the actual square condition improves the two endpoints. If \(h=-p+k\), with \(k>0\), then \(p^2\mid U_g(k)\), whence \(k\ge(1-o(1))p^{2/D_g}\) by monicity and nonvanishing. If \(h=p-k\), use \(p^2\mid U_g(2p-k)\) to get
\[
 p^2\mid U_g(-k)+2pU_g'(-k).
\]
The requirement \(p\mid U_g(-k)\) forces \(k\to\infty\). For \(k=o(p)\) the last expression is asymptotic to \(2pD_g(-k)^{D_g-1}\), so it is nonzero, giving \(k\ge(1-o(1))(p/(2D_g))^{1/(D_g-1)}\). For larger \(k\) the stated bound is automatic. The lower and upper thresholds at \(g=3\) are \(p^{2/3}\) and \(\sqrt{p/6}\); at \(g=4\) they are \(\sqrt p\) and \((p/8)^{1/3}\), up to \(1-o(1)\) factors.

## Different deviations at crossing pairs

If \(n<n',\ m>m'\), write \(h=n+m-(p-1)\), \(h'=n'+m'-(p-1)\), \(g=n'-n\) and \(d=m-m'\), so \(d=g+h-h'\). For \(h\ne h'\) the polynomials in
\[
 R_{g,d}(T)=\operatorname{Res}_X(P_g(X)-1,\ P_d(X-T)-(-1)^d)
\]
have different degrees. In the odd \(d\) case \(P_d+1\) is also irreducible: squaring a hypothetical proper factor of degree at most \(d/2\) and subtracting 1 gives a polynomial of degree strictly less than \(d\) vanishing on the \(d\) zeros of \(P_d\). The even case is the earlier minus-one case. Thus \(R_{g,d}(h)\ne0\) for every integer \(h\). The ratios at the actual contacts give \(P_g(n)\equiv1\), \(P_d(n-h-p)\equiv(-1)^d\bmod p^2\). The resultant identity gives \(p^2\mid R_{g,d}(h+p)\), so \(p\mid R_{g,d}(h)\), again with the exact first-lift test \(R_{g,d}(h)/p\equiv-R_{g,d}'(h)\bmod p\). Root proximity gives \(|R_{g,d}(h)|\le(|h|+g+d+2)^{gd}\).

Consequently the number of distinct primes in the band admitting \(h\ne h'\), \(|h|,|h'|\le H\), \(g\le G\) is \(O(H^2G(G+H)^2\log(2H+G)/\log P)\) when \(H,G\ge1\). If \(g>2H\) crossing follows automatically. For \(H=P^\eta\), \(\eta<1/5\), this rules out gaps \(2H<g\le P^{(1-2\eta)/3-\epsilon}\) for almost all primes, when the displayed interval is nonempty. The diagonal case \(h=h'=0\) is handled by the separate [mirrored factorial discriminant](factorial-global-mirrored-square-spacing.md). No recurrence or nonrecurrence for a single fixed shift follows from these four-contact restrictions.
