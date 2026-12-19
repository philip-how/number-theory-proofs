# Growing squareclass independence next to the factorial square part

*AI-assisted proof note. Unconditional. This constrains neighboring residuals at an actual square part. It does not assert that the original shifted value is squarefree.*

Let \(N=n!/|c|\), \(s=\operatorname{sgn}(c)\), and \(N+s=D y^2\) with \(D>1\) squarefree, for a fixed nonzero integer shift \(c\). For a positive square step \(j\), define the residual
\[
                         R_j=N-D(y-j)^2=Dj(2y-j)-s .
\]
These are actual neighboring residuals at the square ordinate \(y\), with no assumed roughness. In particular \(y=p\) if the normalized quotient after dividing out an actual prime square \(p^2\) is squarefree.

Fix an integer \(k\ge2\). Let \(M\) be the product of the first \(\lceil\log_2 k\rceil\) primes, and choose any \(k\) distinct divisors \(i\) of \(M\), using the steps \(j=i^2\). There is an absolute constant \(C_0\) such that, if
\[
                            \log y>C_0 k\log(2DM),
\]
no nonempty even subcollection of the \(R_j\)'s has square product. Consequently the \(k\) positive residuals have squareclass rank at least \(k-1\) together. The logarithm of \(M\) is \(O(\log(2k)\log\log(3k))\); this use of divisors of a common primorial is what permits \(k\) to grow.

In particular, for any fixed \(B>0\), when
\[
                    \log D\le B(\log n)^2/\log\log n,
\]
one may take \(k\gg_B n\log\log n/\log n\) for large \(n\). For some positive \(c_B\), at least \(c_B n\log\log n/\log n\) of the residuals can be matched to distinct primes exceeding \(c_B n\log\log n\), each occurring to odd valuation in its assigned residual. This counts primes of the residuals, not of the original shifted factorial.

## Rational truncation at the large ordinate

For a subcollection of \(2u\) steps, let \(P(T)=\prod_j(Dj(2T-j)-s)\). Its square leading coefficient is \(A^2\) with \(A=(2D)^u\prod_i i\). Its roots
\[
                          \alpha_j=j/2+s/(2Dj)
\]
are distinct, since \(D>1\); they have absolute value at most \(M^2\) and denominators dividing \(L=2D M^2\). Consider the analytic germ
\[
       G(z)=\prod_j(1-\alpha_j z)^{1/2}=\sum_{m\ge0} a_m z^m,\qquad G(0)=1.
\]
On \(|z|\le1/(2M^2)\), its absolute value is at most \((3/2)^u\), so \(|a_m|\le(3/2)^u(2M^2)^m\). Also \(a_m\) has denominator dividing \((4L)^m\), by expanding the factors and using that \(\binom{1/2}{m}\) has denominator dividing \(4^m\). The degree-\(u\) polynomial
\[
                          Q(T)=A\sum_{m=0}^u a_m T^{u-m}
\]
therefore takes rational values at integer \(T\) in the lattice \((4L)^{-u}\mathbb Z\). The series tail for \(y>4M^2\) gives
\[
   |\sqrt{P(y)}-Q(y)|\le \exp(O(k\log(2DM)))/y.
\]
Taking \(C_0\) sufficiently large makes this smaller than \((4L)^{-u}\). If \(P(y)\) were a square then its square root and \(Q(y)\) would coincide. But \(P-Q^2\) is not identically zero because \(P\) has simple roots. After clearing its denominator \((4L)^{2u}\), its integer coefficients have size at most \(\exp(O(k\log(2DM)))\), by the same coefficient estimates. Cauchy's root bound contradicts its having the root \(y\) when \(C_0\) is sufficiently large. The argument is uniform in the entire even subcollection.

The kernel of the map from subsets to squareclasses consequently meets the even-weight subspace only at zero. Its dimension is at most one, proving the rank bound. In the stated factorial range, \(\log y=(1/2+o(1))n\log n\), so a sufficiently small constant times \(n\log\log n/\log n\) steps meets the height condition. Removing the coordinates indexed by primes at most \(c_B n\log\log n\) loses at most the number of those primes in rank. Choosing \(c_B\) small enough leaves the asserted rank on larger primes by the prime number theorem. A nonzero square minor of the resulting parity matrix contains a nonzero permutation term, giving the claimed matching.

If the actual square ordinate is a prime \(y=p\), none of these neighboring prime factors equals \(p\): each \(R_j\equiv-Dj^2-s\pmod p\), with \(0<|Dj^2+s|\le DM^4+1<p\) under the height condition. The matching therefore witnesses new primes of the neighboring residuals, distinct from the original owner.

## A pair result farther from the square root

For the two steps \(j=1,4\), the squareclasses are already distinct whenever \(y\ge10D\). In fact
\[
                    4R_1-R_4=12D-3s>0 .
\]
If \(R_1=e a^2,\ R_4=e b^2\) with the same positive squarefree \(e\), then \(2a>b\), and this difference is at least \(e(2b+1)\ge 2\sqrt{R_4}+1>12D-3s\) when \(D>1,\ y\ge10D\), a contradiction. In particular this applies for \(D=o(N^{1/3})\) without assuming the cofactor is in the much smaller polylogarithmic-exponent range. It is a restriction on neighboring squareclasses, not an existence or exclusion result for an isolated owner.
