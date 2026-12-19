# Single factorial witnesses at every fixed split rational position

*AI-assisted partial proof, 19 December 2026. This is an alternate Gauss-sum proof of the already established [rational factorial corridor count](factorial-rational-anchor-corridors.md), whose Jacobi-sum proof also treats fixed polynomial shifts. It does not bound arbitrary square witnesses outside these windows.*

Fix an integer \(d\ge3\), a reduced fraction \(0<a/d<1\), and a nonzero integer \(c\). Let \(D=\varphi(d)\). For primes \(p\equiv1\bmod d\), put \(k=a(p-1)/d\). For each sufficiently large \(X\), and each \(1\le S\le X^\delta\) with any fixed \(\delta<1\), the number of pairs \((p,h)\) with \(X\le p\le2X\), \(|h|\le S\), and
\[
                         p\mid (k+h)!+c
\]
is
\[
   O_{d,c}\!\left((S+1)X^{1-1/D}
               \left(1+\frac{S\log(2+S)}{\log X}\right)\right).
 \tag{1}
\]
The sufficiently large lower bound on \(X\) may also depend on \(\delta\). This gives \(O_{d,c,h}(X^{1-1/D})\) at every fixed offset, and a power saving for the window \(S\le X^{1/(2D)-\epsilon}\). The same upper bound applies to prime-square witnesses because they are a subset of these actual prime divisors. No assumption on a Wilson quotient or higher lift is made.

## 1. A depth-one Gauss constraint at each split prime

Use \(K=\mathbb Q(\zeta_d)\). Choose one prime \(\mathfrak p\) over \(p\), identify its residue field with \(\mathbb F_p\), and use the character \(\chi=\omega^{-(p-1)/d}\) with \(\omega\) the Teichmüller character in this embedding. For the standard Gauss sum, put
\[
             T_a=\frac{g(\chi^a)^d}{p}.
\]
This belongs to \(K\), since changing the additive root of unity multiplies the Gauss sum by a \(d\)-th root of unity. The [Gross–Koblitz formula](https://annals.math.princeton.edu/1979/109-3/p06) gives
\[
 T_a=(-1)^{d+a}p^{a-1}\Gamma_p(a/d)^d .
\]
At \(\mathfrak p\) we have \(a/d\equiv-k\bmod p\) and
\(\Gamma_p(-k)\equiv1/k!\bmod p\). The latter follows by evaluating Morita's gamma function at the integer \(p-k\) and applying Wilson; the gamma function modulo \(p\) depends only on the residue. Consequently a contact at \(k+h\) forces
\[
    v_{\mathfrak p}(T_a-\theta p^{a-1})\ge a,\qquad
    \theta=(-1)^{d+a}\left(\frac{C_h}{-c}\right)^d ,
 \tag{2}
\]
where \(C_h=\prod_{j=1}^h(j-a/d)\) for \(h\ge0\) and is the reciprocal of \(\prod_{j=h+1}^0(j-a/d)\) for \(h<0\). This is the factorial transfer reduced modulo \(p\). For the stated offsets the rational transfer is a \(p\)-unit for large \(X\), since every unreduced numerator \(dj-a\) has absolute value less than \(p\). The numerator and denominator of \(\theta\) have log height \(O_{d,c}((|h|+1)\log(2+|h|))\).

Index the conjugate primes of \(K\) by \(\sigma\in\operatorname{Gal}(K/\mathbb Q)\), writing \(m_\sigma=v_{\sigma\mathfrak p}(T_a)\). By the same formula in the other embeddings, the list \(m_\sigma\) is a permutation of \(j-1\) for \(1\le j<d\) coprime to \(d\). In particular the values are not all equal and \(\sum_\sigma m_\sigma=D(d-2)/2\). At other primes \(T_a\) is integral, being an algebraic integer divided by \(p\); all its archimedean conjugates have absolute value \(p^{(d-2)/2}\).

## 2. Normalize the norm before applying a geometric sieve

Choose a fixed integral ideal \(\mathfrak b\) in the inverse class of \(\mathfrak p\), from a finite list of ideal class representatives. Choose a generator \(\xi\) of \(\mathfrak p\mathfrak b\), balanced by a unit so that every \(|\sigma\xi|\asymp_d p^{1/D}\). This follows from the full lattice of logarithms of units in the hyperplane of fixed total \(\log\) size. The balanced generator has integer coordinates \(O_d(X^{1/D})\) in a fixed integral basis. We may take \(p\) outside the finite collection of primes dividing the representative ideals.

The ideal factorizations and archimedean bounds give an identity
\[
 T_a=\eta\prod_\sigma (\sigma\xi)^{m_\sigma},
 \tag{3}
\]
where, for each representative and each ordering, \(\eta\) belongs to a fixed finite set. Indeed its fractional ideal is then fixed, and all its archimedean sizes are bounded above (the powers on the right have total degree \(D(d-2)/2\)); bounded elements in a fixed fractional lattice are finite.

In symbolic coordinates for \(\xi\), let \(x_\sigma=\sigma\xi\) and \(N=\prod_\sigma x_\sigma\) be its field norm polynomial. The \(x_\sigma\) are independent complex linear forms by the embedding matrix. Put \(N_b=\operatorname{Norm}(\mathfrak b)\), \(m=a-1\), and
\(M=\sum_\sigma\min(m_\sigma,m)\). Consider the rational polynomial
\[
 F=\frac{\operatorname{Norm}_{K/\mathbb Q}
       \left(\eta\prod_\sigma x_\sigma^{m_\sigma}
                  -\theta(N/N_b)^m\right)}{N^M}.
 \tag{4}
\]
To see that this is a polynomial, expand the numerator as the product of its \(D\) conjugate binomials. Extract the minimum of the two monomial exponents in each variable from each factor. Across all conjugates the total minimum exponent of each variable is \(M\). This proves divisibility by \(N^M\), and conjugation invariance gives rational coefficients.

Crucially \(F\) and \(N\) are coprime over \(\mathbb C\). In each remaining factor after extracting the monomial, setting any \(x_\sigma=0\) leaves either one nonzero monomial or two different surviving monomials. In the latter case their exponents in that variable were equal, so their differing exponents elsewhere did not disappear. The exponent lists differ because the \(m_\sigma\)'s are not all equal. Hence none of the normalized factors is divisible by any \(x_\sigma\). The polynomial \(F\), after clearing denominators, has degree bounded in terms of \(d\), and coefficients of log height \(O_{d,c}((|h|+1)\log(2+|h|))\). Its denominators can be cleared using only primes from fixed field data and the denominators of the transfer (and \(c\)), all prime to the eligible \(p\) for large \(X\).

At the actual generator \(N=pN_b\). The \(p\)-valuation of the numerator of (4) is the sum of the valuations at the \(D\) split primes, at least \(M+1\) by (2) and the minima at all other primes. Thus a contact gives \(p\mid N,F\) at the generator coordinates. This uses an additional local valuation at just one selected prime; no shared contact is being assumed.

## 3. Count the common large prime factors

Use an integral basis containing \(1\) so that \(N\) is monic of degree \(D\) in its coordinate, say \(X_D\). The fixed-degree resultant of \(N,F\) in this variable is a nonzero polynomial in the other \(D-1\) coordinates; coprimality and monicity justify this elimination. Write \(B=X^{1/D}\). At \(O_d(B^{D-2})\) base coordinate tuples the resultant is zero, giving \(O_d(B^{D-1})\) full tuples even if every last coordinate is counted. This is the elementary polynomial zero count on a box, uniform in coefficients at fixed degree.

At every other base tuple the resultant is a nonzero integer, after clearing denominators, of log absolute value \(O_{d,c}(\log X+(|h|+1)\log(2+|h|))\). Hence it has only
\(O_{d,c}(1+(|h|+1)\log(2+|h|)/\log X)\) prime divisors in \([X,2X]\). Each such prime permits at most \(D\) last-coordinate residues by the monic norm polynomial, and at most one integer per residue in our \(O_d(B)\)-wide interval for large \(X\). This proves the individual-offset bound upon summing over base tuples and the finite choices in (3). Summing over offsets proves (1).

This argument uses the full norm and its forced powers of \(p\); taking the norm without first removing the common monomial would make the large-prime sieve vacuous. It gives a direct norm normalization for the earlier corridor theorem, not a better exponent. Separate work gives stronger bounds at special small denominators or in particular lifted phases. The bound does not cover general \(n/p\) in the absence of a fixed denominator and a short offset window.
