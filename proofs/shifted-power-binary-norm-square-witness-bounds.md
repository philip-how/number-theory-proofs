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

## A generic inverse filter improves the exponent to \(1/4+\epsilon\)

For the cubic prime families above one can keep \(\gg_\epsilon Y^{2/3}/(\log Y)^C\) distinct represented primes in comparable ranges \(p\asymp Y\) and sharpen the bound on their actual square contacts to
\[
                         p\ll_\epsilon 2^{(1/4+\epsilon)n}.
\]
This follows from an inverse filter **before** restriction to prime values, so it requires no distribution theorem for the Fermat quotients on those primes.

Indeed set \(J=L/p^2\), with \(L\) the nonzero integer above and take \(|J|\ge1\). For the first form (where \(D>0\)), \(J>0\) for large \(p\) and reduction modulo \(a\) gives \(J\equiv p^{-1}\equiv (D b^3)^{-1}\). For the second form, \(J\equiv-2p^{-1}\equiv-2(D^2b^3)^{-1}\pmod a\). Allow both signs when filtering its absolute representative. On the chosen progression \(a\equiv5\bmod24\), the constants \(\pm2\) are units, and \(p>a\) is prime in the balance box. Thus if \(|J|<Y^{(1-\eta)/3}\) for fixed \(\eta>0\), there is a positive integer \(g=|J|\ll H^{1-\eta}\), \(H\asymp a\asymp b\asymp Y^{1/3}\), such that
\[
                      C_1\,g\,b^3\equiv C_2\pmod a
\]
for one of the indicated fixed choices \(C_1=D,D^2\), \(C_2=1,\pm2\). For any such solution the coefficients in the congruence are units modulo \(a\). At fixed \(a,g\) the number of unit cube-root classes modulo \(a\) is at most \(3^{\omega(a)}\), by the structure of prime-power unit groups. Since \(b\) runs through an interval of length \(O(a)\), the total number of discarded parameter pairs is \(O(H^{2-\eta+o(1)})\). This is negligible beside the \(\gg H^2/(\log H)^C\) distinct prime values given by Theorem 2 of Heath-Brown–Moroz in its positive box. For each retained prime choose its clean representation. Any actual square then satisfies \(|J|\gg p^{(1-\eta)/3}\), whereas \(|L|\ll p(x+1)\). Consequently \(p\ll (x+1)^{3/(4-\eta)}\), yielding the stated bound by choosing \(\eta\) sufficiently small. The retained families remain sparse among all primes.

The threshold can be written with the **literal exponent \(1/4\)** and a fixed logarithmic loss in prime height. Sum the root bound \(3^{\omega(a)}\le\tau_3(a)\) over \(a\asymp H\), using \(\sum_{a\le 2H}\tau_3(a)\ll H\log^2 H\). Taking \(g\le H/(\log H)^L\), the discarded pairs are \(O(H^2/(\log H)^{L-2})\); choose fixed \(L>C+2\) compared with the prime-count loss in the parameter box. Then \(|J|\gg p^{1/3}/(\log p)^L\), and
\[
 p^{4/3}\ll(x+1)(\log p)^L,\qquad
 p\ll 2^{n/4}(n+1)^{3L/4};
\]
the final implication uses the first size bound in the note to bound \(\log p=O(n+1)\). These filters can use the exact larger moduli \(J\equiv p^{-1}\bmod a^2\) for the first cubic form and \(J\equiv p^{-1}\bmod b^2\) for the second (before taking the absolute value). The above proof only needs their reductions modulo \(a\) and \(b\), respectively. A stronger generic inverse bound at the larger modulus would improve the exponent; no such bound is assumed here.

## A separate thin-family route for \(2^n+1\), conditional on a congruence refinement

There is a matched thin family for the Fermat side, with a different prime-supply input. Suppose that the thin boxes \(a\asymp H,\ b\asymp H^{1-\gamma}\) for \(a^3+2b^3\) contain \(\gg H^{2-\gamma}/(\log H)^C\) distinct primes **with \(p\equiv2\bmod3\)**. Li's [thin-variable theorem](https://arxiv.org/abs/2111.05403) supplies the corresponding unrestricted prime count for \(0<\gamma<5/67\); we do not use it as a proof of this extra congruence assertion.

For \(n\equiv1\bmod3\), set \(x=2^{(n+2)/3}\), so \(x^3+4=4(2^n+1)\). At an actual square contact with \(p=a^3+2b^3\) in the specified congruence class, the cube map gives \(ax\equiv 2b\bmod p\). Expanding \((ax)^3+4a^3\) about \(2b\) gives
\[
       p^2\mid L=p+3b^2(ax-2b),\qquad L\ne0,\qquad
       L/p^2\equiv p^{-1}\pmod{b^2}.
\]
The integer \(L\) is \(p\bmod3\) and greater than \(-2p\), hence positive. Filter the low positive inverses modulo \(b\) as before, now counting \(a\) in an interval of length \(O(H)\), so each cube-root class contributes \(O(H/b)\) choices. Deleting the pairs with inverse \(\ll H^{1-\gamma}/(\log H)^A\) costs \(O(H^{2-\gamma}/(\log H)^{A-2})\), with \(A\) fixed large. On the remaining primes \(L/p^2\gg H^{1-\gamma}/(\log H)^A\). Since \(p\asymp H^3\) and \(L\ll H^{3-2\gamma}x+p\), this yields
\[
                       p\ll 2^{n/(4+\gamma)}(n+1)^{C'}.
\]
The algebra and inverse filter are unconditional. The strict improvement over exponent \(1/4\) for this thin prime family requires the stated prime-supply refinement; it is still not an exclusion for all prime families.
