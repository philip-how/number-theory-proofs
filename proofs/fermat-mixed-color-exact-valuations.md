# Exact mixed-color valuations on dyadic prime-power ranks

*AI-assisted proof note. All factors and multiplicities below are for the actual base 2. The identities constrain complete factor lists; they do not rule out unrestricted Wieferich square witnesses.*

Let \(q\ge7\) be a prime, \(j\ge1\), \(m=q^{j-1}\) and
\[
 \chi=(2/q),\quad B=\chi\,2^{(q-1)/2},\quad
 w=v_q(2^{q-1}-1),\quad a=(m-1)/(q-1).
\]
For an odd \(u\) define \(A_\sigma(u)=2^u+1+\sigma 2^{(u+1)/2}\), for \(\sigma=\pm1\). The relabeled Aurifeuilian factors are
\[
 C_\sigma=\frac{A_{\sigma\chi^{a+m}}(qm)}{A_{\sigma\chi^a}(m)}
 =\frac{f_\sigma(B^{a+m})}{f_\sigma(B^a)},\qquad
 f_\pm(y)=1+2y^2\pm2y.
\]
They are coprime positive integers with product \(\Phi_{4q^j}(2)\). To see divisibility in each quotient, write \(Z=2^m\) and \(T=\sigma\chi^a 2^{(m+1)/2}\). Modulo \(1+Z+T\) we have \(Z^2=-1,\ T=-1-Z\). The numerator is \(1+Z^q+\chi T Z^{(q-1)/2}\). By \(q\bmod8\) this is congruent to one of \(1+Z+T,\ 1-Z-TZ\), both zero. The numerator halves have power-of-two difference and are odd, giving coprimality. This agrees with the [cross-rank limb identity](fermat-cross-rank-limb-reciprocity.md).

For a whole color \(s\ge0\) put
\[
 D_s=\Phi_{2^{s+1}q^j}(2)
 =\frac{2^{2^s qm}+1}{2^{2^s m}+1}
 =\frac{g_s(B^{a+m})}{g_s(B^a)},\qquad
 g_s(y)=1+2^{2^s}y^{2^{s+1}}.
\]
Here \(D_1=C_+C_-\). Whenever \(q\nmid g_s(1)\), all prime factors of \(D_s\) have actual base-2 order \(2^{s+1}q^j\). This follows from the cyclotomic order and lifting calculation: the only possible imprimitive odd prime at such an index is \(q\), which can occur only if its order is \(2^{s+1}\), and then \(q\mid g_s(1)\). Thus the halves always have exact-order factors for \(q\ge7\), since \(g_1(1)=5\).

## Explicit second and third depths

One has the exact identities
\[
 \begin{aligned}
 v_q(C_+-1)&=v_q(C_--1)=j-1+w,\\
 v_q(C_+^5-C_-^3)&=j-1+2w,\\
 v_q(C_+^{25}C_-^9-D_0^{36})&=j-1+3w\qquad(q\ne17).
 \end{aligned}
\]
For the first line use \(f_+'(1)/f_+(1)=6/5\), \(f_-'(1)/f_-(1)=2\). For the second, the Taylor expansion of \(f_+^5/f_-^3\), normalized at \(y=1\), has first nonconstant term \(-\tfrac85(y-1)^2\). For the third use \(f_+^{25}f_-^9/g_0^{36}\); its normalized Taylor expansion starts \(1-\tfrac{272}{45}(y-1)^3\). The linear and quadratic coefficients vanish. These deepen the earlier [first-digit sibling relation](fermat-mixed-rank-wieferich-semiprimes.md).

Here is the calculation converting any such Taylor order to an exact valuation. Write \(x=B^{a+m}-1,\ y=B^a-1\). Euler's criterion gives \(B\equiv1\bmod q\) and \(v_q(B-1)=w\). LTE gives \(v_q(x-y)=j-1+w\). For \(j=1\), \(y=0\) and \(v_q(x)=w\). For \(j\ge2\), \(a\equiv1\bmod q\) and \(q\mid m\), so both \(x,y\) have valuation \(w\) and \(x/q^w\equiv y/q^w\ne0\bmod q\). If the first Taylor coefficient is \(c_h\) at degree \(h\), all coefficients are \(q\)-integral, and \(q\nmid h c_h\) (meaning \(c_h\) is a \(q\)-adic unit), the leading difference has valuation
\[
 v_q(x^h-y^h)=j-1+hw.
\]
For \(j\ge2\) this follows by factoring out \(x-y\), since the remaining \(h\) terms agree modulo \(q\) after division by \(q^{(h-1)w}\). Every higher Taylor difference has valuation at least \(j-1+(h+1)w\). Ratios and differences of the named unit products therefore have the same stated depth.

## Arbitrarily high mixed depths with a fixed menu

Take \(K+1\) distinct whole colors, or a menu of \(K+1\) of the polynomials above in which the two halves replace the whole color 1 rather than duplicate it. These polynomials are pairwise coprime over \(\mathbb Q\): at a root of \(g_s\), every \(g_{s+r}\) with \(r\ge1\) has value 2, while \(f_+,f_-\) are coprime factors of \(g_1\). Write the selected polynomials as \(G_i\), and their corresponding quotients as \(C_i\).

The first \(K\) coefficients of \(\sum_i u_i\log(G_i(1+z)/G_i(1))\), with formal logarithms over \(\mathbb Q\), are \(K\) rational linear conditions on \(K+1\) weights. Choose a nonzero integer solution. Pairwise coprimality ensures that the rational function \(\prod_i G_i^{u_i}\) is nonconstant, hence its normalized expansion has a first nonconstant coefficient \(c_h\ne0\) at some finite \(h\ge K+1\). Exclude the fixed finite set of primes dividing the values \(G_i(1)\), the numerator or denominator of \(c_h\), or \(h\). The preceding calculation then gives, for every \(j\ge1\),
\[
 v_q\left(\prod_i C_i^{u_i}-1\right)=j-1+hw .
\]
Only existence of \(h\ge K+1\) is asserted; the exact value depends on the menu and chosen weights.

For each factor list write \(p=1+\kappa_i q^j k_p\), where \(\kappa_i=2^{s+1}\) on color \(s\) and \(\kappa_i=4\) on either half. The normalized \(q\)-adic logarithmic sum has exact valuation \(hw-1\), and the first digit of each normalized log satisfies
\[
 \frac{\log_q C_i}{q^j}\equiv
 \kappa_i \sum_{p\mid C_i} v_p(C_i) k_p\pmod{q^j}.
\]
Here \(\log_q\) denotes the \(q\)-adic logarithm, not a real logarithm of base \(q\). Thus for \(j\ge hw\), the signed integer sum \(\sum_i u_i\kappa_i\sum_p v_p(C_i)k_p\) itself has exact valuation \(hw-1\). No weight is attached only to repeated factors; this is an identity for the actual complete factor lists.

## A companion constraint on a square witness

If \(q\) itself is base-2 Wieferich, then \(w\ge2\), and the first identity on each half implies
\[
 \sum_{p\mid C_\sigma} v_p(C_\sigma) k_p\equiv0\pmod q.
\]
Indeed the exact depth is at least \(j+1\), so expand the product modulo \(q^{j+1}\). If a square witness \(p\) has \(q\nmid k_p v_p(C_\sigma)\), there must therefore be a distinct companion prime in that half with the same nonvanishing property. This includes an exact square witness with \(q\nmid k_p\) at any level, and at \(j=1\) every exponent \(v_p(C_\sigma)\) is less than \(q\) by the size of the numerator and \(p\ge4q+1\). The conclusion places an exact arithmetic obligation on the companions regardless of how large their cofactors are. It does not exclude such companions or settle an unrestricted cover.

## Exact depths one through thirteen for a single menu

Use the sector order \(f_+,f_-,g_0,g_2,\ldots,g_{11}\), covering colors \(0,\ldots,11\) with color 1 split in two. For \(k=1,\ldots,13\), form the square matrix of the degree \(1,\ldots,k\) log coefficients for the first \(k\) sectors. The leading determinants are nonzero modulo \(10^9+7\), as certified below. The first \(k-1\) columns therefore admit a nonzero integer annihilator on these \(k\) sectors, and that same vector cannot annihilate the last column. Consequently the depth in the preceding section is **exactly** \(j-1+kw\), outside the finite exceptional set associated with the rational coefficient and the selected sector values. No guess about the first nonzero coefficient is needed for this menu.

~~~python
from math import comb

P, K = 1000000007, 13

def log_coeffs(f):
    # Coefficients of f'/f, then termwise integration.
    h = []
    for j in range(K):
        h.append(((j+1)*f[j+1] -
                  sum(f[i]*h[j-i] for i in range(1, j+1)))
                 * pow(f[0], -1, P) % P)
    return [x * pow(j+1, -1, P) % P for j,x in enumerate(h)]

def det(a):
    a = [r[:] for r in a]
    result = 1
    for i in range(len(a)):
        j = next((j for j in range(i,len(a)) if a[j][i]), None)
        if j is None:
            return 0
        if j != i:
            a[j],a[i] = a[i],a[j]
            result = -result
        pivot = a[i][i]
        result = result * pivot % P
        for j in range(i+1, len(a)):
            c = a[j][i] * pow(pivot, -1, P) % P
            for t in range(i+1, len(a)):
                a[j][t] = (a[j][t] - c*a[i][t]) % P
    return result

f = [[((j==0)+2*comb(2,j)+2*sig*comb(1,j)) % P
      for j in range(K+1)] for sig in (1,-1)]
for s in [0, *range(2,12)]:
    f.append([((j==0)+pow(2,2**s,P)*comb(2**(s+1),j)) % P
              for j in range(K+1)])
A = [log_coeffs(g) for g in f]
D = [det([row[:k] for row in A[:k]]) for k in range(1,K+1)]
assert D == [400000004,480000004,522567905,592553071,21644752,
             51420293,345538721,635035059,304451009,812970047,
             304065019,95088533,560139625]
~~~

For the associated tame splitting test at exact-rank primes and its distinction from a child's own Wieferich condition, see [prime ranks and wild splitting in Kummer extensions](fermat-kummer-rank-and-wild-splitting.md).
