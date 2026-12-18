# Actual square witnesses on binary norm primes

*AI-assisted proof note. A pointwise size obstruction at every witness depth at least two, on a restricted prime family. No squarefree-infinitude conclusion.*

Let \(m\ge3\) be odd, \(D\ne0\) fixed, and \(x,a,b\) positive integers. Suppose \(p\nmid mD\) is prime, \(\gcd(m,p-1)=1\), and \(p^2\mid x^m+D\). If
\[
                    p=a^m+D^{m-1}b^m,
\]
then
\[
 p\ \le\ \left(\frac{(m-1)^{m-1}}{|D|}\right)^{1/m}x+(m-1).
\]
If \(D>0\) and \(p=a^m+D b^m\), the same leading constant holds and the final additive constant may be replaced by \(1\) for \(p>m-1\).

In particular, for each of the three exponent classes \(n\bmod3\) and either fixed sign of the shift \(3\), there is an infinite family of primes \(p\equiv5\bmod24\) such that every actual \(p^2\mid2^n\pm3\) in that class has \(p\ll2^{n/3}\). The implicit constant is absolute for these six choices. The family is a prescribed binary cubic representation family, not the set of all primes. The bound uses no abc input and no restriction on the complementary factor. For other fixed nonzero integer shifts it applies in each class for which the corresponding \(D\) is not a rational cube (so the binary cubic is irreducible).

## A direct Hensel height obstruction

In the first form, \(a^m\equiv-D^{m-1}b^m\bmod p\) and \(x^m\equiv-D\bmod p\), so \((ax)^m\equiv(Db)^m\bmod p\). The \(m\)-power map on nonzero residues is bijective, and hence \(ax\equiv Db\bmod p\). The binomial expansion around \(Db\), using \(p^2\mid (ax)^m+D a^m\), gives
\[
 p^2\mid Dp+mD^{m-1}b^{m-1}(ax-Db).
\]
After dividing by \(D\), the integer on the right is
\[
 L=mD^{m-2}a b^{m-1}x+a^m-(m-1)D^{m-1}b^m\equiv p\pmod m.
\]
Here \(D^{m-1}>0\) even if \(D<0\). In particular \(L\ne0\), and its absolute value is at most \(m|D|^{m-2}a b^{m-1}x+(m-1)p\). Weighted AM–GM with \(a^m/p+D^{m-1}b^m/p=1\) shows that the coefficient of \(x\) is at most \(p((m-1)^{m-1}/|D|)^{1/m}\). Compare with \(|L|\ge p^2\).

For the second form, \(bx\equiv a\bmod p\). Expand \((bx)^m+D b^m\) about \(a\) to get the nonzero multiple of \(p^2\)
\[
 m a^{m-1}b x-(m-1)a^m+D b^m .
\]
It is again \(p\bmod m\). For \(p>m-1\) it is \(>-p^2\), hence is positive and at least \(p^2\). Its upper bound is the displayed positive term plus \(p\); the same AM–GM estimate applies.

## The cubic prime families

Write the original fixed shift as \(c\), choose \(j\in\{0,1,2\}\) so that \(3\mid n+j\), and put \(x=2^{(n+j)/3}\), \(D=2^j c\); then \(x^3+D=2^j(2^n+c)\). For \(c=\pm3\), \(|D|\) is \(3,6\), or \(12\), never a cube. Use the positive form \(a^3+D^2b^3\) with \(a\equiv5\bmod24,\ b\equiv0\bmod24\). It is irreducible, has no fixed prime divisor on this progression (take \(b=0\) and \(a=5,29\)), and gives \(p\equiv5\bmod24\), hence a bijective cube map. The positive-square version of [Heath-Brown–Moroz, Theorem 2](https://ora.ox.ac.uk/objects/uuid%3Af9bbed32-c170-427e-b683-8fd72a426827/files/m98f5c889f0f41496bdbd5f3cfca2b711) gives infinitely many primes with both coordinates positive. Thus the bound applies without any assumption on primes in shrinking angular sectors. It controls only those represented primes; it does not control an arbitrary large ordinary or Wieferich square owner.
