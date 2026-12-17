# Exact affine root distances at actual shifted-power contacts

*AI-assisted proof note. This separates exact local arithmetic of actual contacts from a comparison model. It gives necessary tests on actual high prime powers, not a count of all actual squares.*

Let \(p>3\), \(\sigma\in\{1,-1\}\), and suppose \(2^n+\sigma3\equiv0\bmod p\). Let \(\xi,\eta\) be the Teichmüller roots of unity lifting 2 and 3, let \(\Delta=\xi+1-\eta\), and set \(L=v_p(\Delta)\). Except at \(p=7\), \(L\) is finite: under a complex embedding, \(|\xi|=|1+\xi|=1\) would require \(\xi^2+\xi+1=0\), so \(p\mid7\). Conversely \(\Delta=0\) at 7 by that cubic identity.

## Exact distances and depth

Put \(F_{n,\sigma}(A)=A^n+\sigma(A+1)\) on the disk \(A\equiv2\bmod p\). If \(p\nmid3n-2\), this has a unique root \(R_{n,\sigma}\) on that disk, by Hensel's lemma. Its derivative there is a unit, since its residue is \(\sigma(1-3n/2)\). In fact the divided difference of any two disk points is a unit as well, giving the exact equation
\[
                        v_p(F_{n,\sigma}(A))=v_p(A-R_{n,\sigma}).
\]
As \(F_{n,\sigma}(\xi)=\sigma\Delta\), one has \(v_p(R_{n,\sigma}-\xi)=L\), and its first nonzero normalized digit is
\[
          \frac{R_{n,\sigma}-\xi}{\Delta}\equiv\frac{2}{3n-2}\pmod p.
\]
Moreover \((R_{n,\sigma}+1)/\eta=(R_{n,\sigma}/\xi)^n\), giving the exact second depth \(v_p(R_{n,\sigma}+1-\eta)=L+v_p(n)\).

For two distinct tame entries \((n,\sigma),(m,\tau)\) with unit derivatives, evaluate the second polynomial at the first root. Up to a unit its value is \(R_{n,\sigma}^{m-n}-\tau/\sigma\), where \(\xi^{m-n}=\tau/\sigma\). LTE on \(R_{n,\sigma}/\xi\) therefore gives
\[
             v_p(R_{n,\sigma}-R_{m,\tau})=L+v_p(m-n).
\]
Hence the root neighborhoods at depth \(E>L\) can meet exactly when \(m\equiv n\bmod p^{E-L}\), among tame entries. These formulas do not presume any randomness of the root digits as \(p\) varies.

## A fixed rational invariant and actual square owners

The exact identity
\[
    \frac{(A+1)^3}{A^2}-\frac{27}4
                   =\frac{(A-2)^2(4A+1)}{4A^2}
\]
shows that the valuation of the difference is exactly \(2v_p(A-2)\) on the disk. Put \(h_2=v_p(2-\xi)\), \(h_3=v_p(3-\eta)\), \(w=v_p((27/4)^{p-1}-1)\). Since \(\eta^3/\xi^2\) is the Teichmüller lift of \(27/4\), comparison at \(A=\xi\) gives
\[
 L<2h_2\ \Longrightarrow\ w=L,\qquad
 L>2h_2\ \Longrightarrow\ w=2h_2,\qquad
 L=2h_2\ \Longrightarrow\ w\ge2h_2.
\]
In particular, when \(p>n\), any actual contact of valuation greater than \(h_2\) must have \(h_2=h_3=L=w\), as long as the derivative is a unit. Indeed \(A=2\) is then closer to the Hensel root than that root is to either Teichmüller lift, and \(p\nmid n\).

The unit-derivative hypothesis holds for **every actual square owner with \(p>n\)**. To see this, write \(s=-\sigma3\). A tangent exception would give \(3n-2=j p\), \(j=1,2\), and \(p\mid s^3-2^{j+2}\) by Fermat's theorem. For \(s=-3\) the candidates are \(5,7,43\); for \(s=3\) they are \(19,11\). Testing \(n=(jp+2)/3\) against the tame congruence leaves only \(n=8,p=11,s=3\), an exact first-power divisor. At \(p=7\) the actual tame entries with \(n<p\) are \(n=2,5\) for \(s=-3\), also simple. For a general tangent contact with \(p>27\), the same nonzero integer \(s^3-2^{j+2}\) implies \(n\ge(p/3)(\log_2(p-27)-2)\).

This gives an actual necessary exclusion: if \(p>n\) is ordinary for base 2, then it cannot square-divide either signed row if it is Wieferich for \(27/4\). Common Wieferich square owners above their intrinsic depth have the same genuine depth at bases \(2,3,27/4\) and at the affine defect. There is also an exact formulation without the derivative hypothesis. At a tame entry, with \(e=v_p(2^n+\sigma3)\), take the ordinary \(p\)-adic logarithm on \(1+p\mathbb Z_p\); then
\[
 v_p\!\left(\log((27/4)^{p-1})-(3n-2)\log(2^{p-1})\right)=e.
\]
This follows because the expression is three times the logarithm of \((3/2^n)^{p-1}\), and the sign disappears in the exponent. If the two terms have different depths \(w\) and \(h_2+v_p(3n-2)\), the smaller depth is the exact valuation of the actual row.

## What the affine comparison model does not preserve

Combine the exact neighborhoods with the [global tame matching](shifted-powers-canonical-phase-rank-matching.md). For any finite batch of selected rows with distinct designated primes above \(3n\), one can pick a single integer \(A\) by CRT so that \(A^n+\sigma(A+1)\) has any prescribed exact positive valuation at its assigned prime, all while preserving \(A\equiv2\bmod p\) at those primes. At each prime choose a point at the prescribed exact distance from \(R_{n,\sigma}\). This recovers the earlier affine comparison with arbitrary exact depth, without requiring a nondegenerate first Teichmüller digit. But prescribing depth above \(L\) fixes the lifted intrinsic depths at \(L\) (here \(p>n\)), so it generally changes genuine higher-depth data. In particular it cannot be used to plant squares for the fixed integer base \(2\).

## Actual singleton exclusion in a transformed low-order range

Set \(R=(27/4)^2\). If \(p^2\mid4^n-9\), then \(R\equiv4^{\,3n-2}\bmod p^2\). In particular, if \(d_p=\operatorname{ord}_p(4)\), then
\[
           \operatorname{ord}_p(R)=d_p/\gcd(d_p,3n-2).
\]
For \(X\le n<2X\), restrict to \(p>2X\) with \(\operatorname{ord}_{p^2}(4)>2X\), and suppose the displayed transformed order is at most \(D\). Every such \(p\) divides the product of the cleared numerators of \(R^j-1\) for \(1\le j\le D\), a nonzero integer of logarithmic size \(O(D^2)\). There are therefore \(O(D^2/\log X)\) candidate primes. Their lifted periods allow at most one contact per prime across both signs in the block. Thus this actual singleton range affects \(o(X)\) integer rows for \(D=o(\sqrt{X\log X})\), and \(o(X/\log X)\) prime rows for \(D=o(\sqrt X)\). Ordinary primes above \(2X\) automatically meet the lifted-period condition. The screen can allow an arbitrarily high original lifted order; it restricts the rank after the affine transformation, not the generic singleton.

## Counting the high-prime tangent cone

Fix a positive integer \(r\). On \(X\le n<2X\), suppose \(p^r\mid3n-2\) and there is an actual tame contact \(2^n\equiv s\bmod p\) with \(s=\pm3\). Write \(j=(3n-2)/p^r\). Since \(2^{p^r}\equiv2\bmod p\), one has \(p\mid s^3-2^{j+2}\), a nonzero integer. In a prime band \(P\le p<2P\) the quotient \(j\) is at most \(6X/P^r\). The sum of \(\log|s^3-2^{j+2}|\) up to that cutoff is \(O((X/P^r)^2)\), and each pair \((p,j)\) determines \(n\). Thus the number of these tame pairs, and hence of squares in this cone, is
\[
                      O\!\left(\frac{(X/P^r)^2}{\log P}\right).
\]
In particular \(p>X^{1/(2r)+\varepsilon}\) gives \(O_\varepsilon(X^{1-2r\varepsilon}/\log X)\) such rows after summing the dyadic bands. This is an actual density-zero shape bound, not a claim about the large majority of nontangent contacts.

## Short affine remainders at actual isolated owners

There is a second low-complexity screen that does not require the transformed order itself to be small. Fix a choice \(s=\pm3\). For an actual \(p^2\mid2^n-s\), put \(d=\operatorname{ord}_p(2)\). Suppose that for some integers \(a,b\), \(0<|a|\le H\), \(|b|\le H\),
\[
                         \operatorname{dist}(an+b,d\mathbb Z)\le Y .
\]
Modulo \(p\), \(2^{an}\equiv s^a\). Thus for some \(|j|\le Y+H\), \(p\) divides the cleared numerator of \(2^j-s^a\): take the signed nearest remainder of \(an+b\) and subtract \(b\). None of these numerators vanishes, and their combined log height over the menu is \(O(H(Y+H+1)^2)\). On \(X\le n<2X\), impose \(p\ge P_0>2X\) and \(\operatorname{ord}_{p^2}(2)>2X\). Each eligible prime gives at most one row per sign, so the total number of actual owners passing the screen is
\[
                            O\big(H(Y+H+1)^2/\log P_0\big).
\]
For a fixed menu this clears \(Y=o(\sqrt X)\) on almost all prime rows. If \(P_0\ge\exp(X^\alpha)\) for fixed \(\alpha>0\), the same estimate allows \(Y=X^{(1+\alpha)/2-\varepsilon}\) on those rows. In contrast to the transformed-order test, the affine remainder need only be short, not a divisor of the order. A generic high singleton need not satisfy a short-remainder condition.
