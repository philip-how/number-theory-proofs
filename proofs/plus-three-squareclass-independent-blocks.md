# Squareclass independence in short and dispersed blocks of \(2^n+3\)

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. An odd valuation need not be one; the result does not exclude square divisors.*

**Theorem.** Let \(n_i=N+j_i\), \(1\le i\le k\), be distinct integers, with \(0\le j_i\le J\). If \(N\ge100k(J+2)\), then \(\prod_i(2^{n_i}+3)\) is not a square. In particular, a sufficiently short block of \(c\sqrt N\) consecutive exponents at \(N\) has linearly independent rational squareclasses.

There is also a dispersed version. Write distinct \(n_i=Mr_i+a_i\) with \(0\le a_i\le A<M\), and \(R\le r_i\le\rho R\), where \(R\ge1\), \(\rho\ge1\). The same conclusion holds if \(M\ge100(A+2)(\rho+1)k\), even when the ordinary span of the exponents is comparable to their size.

## Short blocks

Suppose the product is a square. Put \(E=\sum n_i\). Modulo 3 the product is \(2^E\), so \(E\) is even. Define
\[
F(t)=\prod_i(1+3\,2^{-j_i}t),\qquad
\sqrt{F(t)}=\sum_{m\ge0}c_mt^m,\quad c_0=1.
\]
The positive square root of the product is \(2^{E/2}\sqrt{F(2^{-N})}\). The branch is analytic on \(|t|\le1/6\), with absolute value at most \((3/2)^{k/2}\), hence \(|c_m|\le(3/2)^{k/2}6^m\).

Let \(J_0=\max j_i\). The half-binomial coefficients have \(2\)-adic valuation \(v_2\binom{1/2}{h}=-2h+s_2(h)\), where \(s_2\) is the binary digit sum. In \(c_m\), the contribution allocating all \(m\) to the unique factor with offset \(J_0\) has valuation \(-(J_0+2)m+s_2(m)\). Every other allocation \(m=\sum m_i\) has strictly larger valuation: the difference is
\[
\sum_i(J_0-j_i)m_i+\sum_i s_2(m_i)-s_2(m)>0.
\]
So each \(c_m\) is nonzero and has denominator dividing \(2^{(J+2)m}\).

Put \(D=\lfloor k/2\rfloor\). The scaled truncation through \(D\) lies in the lattice \(2^{-(J+2)D}\mathbb Z\). For \(m<k/2\) the scaled summands are even integers, since \(E/2-mN\ge N/2\) and this exceeds the denominator exponent. The potential term with \(m=k/2\) requires at most the stated lattice denominator.

Write the scaled error as \(R_0=2^{E/2}\sum_{m>D}c_m2^{-mN}\). The Cauchy estimate and a geometric sum give \(|R_0|\le 2^{-N/2+kJ/2+4k+5}\). The term with \(m=D+1\) dominates the later terms: their ratio to it in absolute value is at most \(2^{-N+(J+2)(D+1)+4k+8}<1/2\). Thus \(R_0\ne0\), and \(|R_0|<2^{-(J+2)D}\). A nonzero displacement smaller than the spacing from a point in that lattice cannot land on an integer. This is the required contradiction.

The same argument, using a simple-root polynomial in place of the exact coefficient valuation, works for a fixed finite menu of nonzero integer shifts \(c_i\) if \(E\) is even and the numbers \(c_i2^{-j_i}\) are pairwise distinct. The constant then depends on \(\max|c_i|\). In detail, use Cauchy's bound on the circle of radius \(1/(2\max(1,|c_i|))\), and the same dyadic denominator estimate. At least one tail coefficient through degree \(k\) is nonzero, or else \(F\) would be the square of its polynomial truncation. Its dyadic lower bound gives the same dominance argument with a larger constant. In particular one may use all even exponents and a menu with no two shifts related by multiplication by an integer power of two.

## Dispersed blocks

Put \(D=\sum r_i\), \(E=MD+\sum a_i\) and now set
\[
F(t)=\prod_i(1+3\,2^{-a_i}t^{r_i}),\qquad
\sqrt{F(t)}=\sum_{\ell\ge0}c_\ell t^\ell .
\]
Again \(E\) is even in a square case. A term of degree \(\ell\) uses at most \(\lfloor\ell/R\rfloor\) half-binomial factors, counted with multiplicity, so \(c_\ell\) has denominator at most \(2^{(A+2)\lfloor\ell/R\rfloor}\) in the dyadic sense. On the circle of radius \(6^{-1/R}\) the same argument gives \(|c_\ell|\le(3/2)^{k/2}6^{\ell/R}\).

The factors of \(F\) have disjoint simple roots. Equality of root moduli would give \((a_i\log 2-\log 3)/r_i=(a_j\log 2-\log 3)/r_j\), and multiplicative independence of 2 and 3 would force identical pairs. Thus \(F\) is not a square. Some \(c_\ell\) with \(\lfloor D/2\rfloor<\ell\le D\) is nonzero, since otherwise squaring the polynomial truncation would recover \(F\) exactly. Its dyadic denominator is at most \(2^{(A+2)\rho k}\).

The scaled truncation through \(\lfloor D/2\rfloor\) lies on the lattice \(2^{-\lceil(A+2)\rho k/2\rceil}\mathbb Z\): terms with degree less than \(D/2\) are integers, because their scaling exponent is at least \(M/2\). The remaining scaled tail has absolute value at most \(2^{-M/2+Ak/2+4(\rho+1)k+5}\), by Cauchy and the geometric ratio \(6^{1/R}2^{-M}\). The first nonzero term dominates all later terms since its unscaled coefficient is at least \(2^{-(A+2)\rho k}\). The hypothesis on \(M\) makes the nonzero tail smaller than the lattice spacing, excluding an integer square root.

## Distinct primes for the genuine rows

For an independent collection of \(H\) rows, write their parity-of-valuation matrix over \(\mathbf F_2\). Full row rank gives Hall's condition, so the rows can be matched to distinct odd-valuation primes. After deleting the columns for primes \(\le Y\), rank falls by at most \(\pi(Y)\); select independent rows in the remaining matrix and apply Hall again. Thus at least \(H-\pi(Y)\) rows admit a matching to distinct primes \(>Y\). This need not select valuation-one primes, and it is not a large-square tail estimate.

### A sparse slice with larger matched primes

Let \(z=(2\log X)^{1/40}\), \(Q=\prod_{\ell\le z,\ \ell\ {\rm prime}}\ell\), and let \(M\) be the least multiple of \(Q\) above \(C\sqrt X\) for a sufficiently large constant \(C\). Since \(Q=X^{o(1)}\), \(M\sim C\sqrt X\). All \(H\asymp\sqrt X\) multiples of \(M\) in \([X,2X]\) have independent squareclasses by the dispersed theorem with \(A=0\). In applying it one may take \(R=X/M\), \(\rho=2\); the chosen constant \(C\) makes \(M\ge100(A+2)(\rho+1)H\).

For \(Y\le X\), any prime \(p\le Y\) dividing a value on this slice must pass the [Kummer exclusion sieve](factorial-exponent-prime-support.md) for \(b=2,c=3\) at all auxiliary primes through \((\log Y)^{1/40}\), since those primes divide every exponent on the slice. The number of allowable prime coordinates \(\le Y\) is thus \(O(Y/(\log Y\log\log Y))\), even without requiring that each survivor occur. Delete just these columns in the valuation matrix. At least
\[
H-O\!\left(\frac{Y}{\log Y\log\log Y}\right)
\]
rows can be matched to distinct odd-valuation primes \(>Y\). In particular, this holds for almost all the slice at any threshold \(Y=o(\sqrt X\log X\log\log X)\); at \(Y\) a sufficiently small constant times that scale it holds for a positive proportion. None of these matchings detects whether another prime divides the term to even valuation.
