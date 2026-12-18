# All-height exclusions in selected actual order families

*AI-assisted proof note. These results restrict genuine \(p^2\) witnesses of \(2^n+c\) for fixed \(|c|>1\) with \(2,|c|\) multiplicatively independent (in particular \(c=\pm3\)). They restrict the order, rather than assuming an upper bound for the witness prime itself.*

Let \(s=-c\), \(d=\operatorname{ord}_p2\), and write \(f(d)=\sqrt{\log_3d/\log_2d}\) with logs truncated at fixed lower cutoffs. At actual support, every \(p\) of exact rank \(d\) divides
\[
                           G_d=\gcd(2^d-1,\ s^d-1).
\]
Every actual square witness at a base-2 Wieferich prime satisfies \(p^2\mid G_d\), since the order has not grown modulo \(p^2\) and \(s\) lies in the lifted subgroup. The [effective two-unit gcd bound](effective-gcd-many-generators.md), applied at fixed prime support, gives
\[
            \log G_d\ll_c d f(d).
\]
In particular the sum of \(\log p\) over common-Wieferich witnesses at exact rank \(d\), without any cutoff on \(p\), is effectively \(o(d)\). More generally if the target has exact order \(e\mid d\), use \(\gcd(2^d-1,s^e-1)\); the bound is the geometric mean of the heights times the same iterated-log factor at their maximum.

## Ordinary smooth orders

For \(p>X\), an ordinary prime can own at most one exponent \(1\le n\le X\), because its true square period is \(pd>X\). For any allowed order set \(\mathcal D\) the number of rows hit by these primes is therefore at most
\[
                      \frac{1}{\log X}
                          \sum_{d\in\mathcal D} O_c(d f(d)).
\]
There is no upper restriction on \(p\). For example fix \(A>0\), put \(\sigma=\max(0,1-1/A)\), and restrict the *entire* rank \(d\) to be \((\log X)^A\)-smooth. For every fixed \(\varepsilon>0\), on a relative-density-one set of prime rows \(n\le X\) this excludes all ordinary owners \(p>X\) of such rank
\[
                          d\le X^{1/(1+\sigma)-\varepsilon}.
\]
The same bound holds for density-one integer rows. Indeed [the smooth-number counting bounds](https://jtnb.centre-mersenne.org/item/JTNB_1993__5_2_411_0.pdf) give \(D^{\sigma+o(1)}\) such ranks up to \(D=X^\lambda\) for any fixed \(\lambda>0\); their total weighted size is \(D^{1+\sigma+o(1)}\).

If the prime alphabet of the ranks is a fixed set of \(k\) primes, the weighted sum through \(D\) is \(O(D(\log D)^{k-1} f(D))\). For this, fixing \(k-1\) exponents leaves only boundedly many choices of the last one in each dyadic band, and the weighted sums over the bands converge geometrically. Thus density-one exclusion holds for
\[
              d\le D=o\!\left(\frac{X}{(\log X)^{k-1}f(X)}\right).
\]
This restriction on the order differs from the smooth restriction on the residual index \((p-1)/d\).

At a common-Wieferich prime the actual period for a square hit is \(d\) instead of \(pd\). For the same allowed order set the upper bound is therefore
\[
                 \frac{1}{\log X}\sum_{d\in\mathcal D}
                                      O_c\big((d+X) f(d)\big).
\]
In particular a bounded number of prescribed ranks \(d\to\infty\) with \(d=O(X)\) cannot cause a positive proportion of prime rows even in the common-Wieferich case. A growing unrestricted menu of ranks is not covered.

## The order-drop branch on prime exponents

Let \(n=r\) be prime in \([X,2X]\). At a tame hit, \(e=\operatorname{ord}_p(s)=d/\gcd(d,r)\). Thus either \(e=d\) or \(d=r e\). In the latter branch the prime \(p\) itself determines the only possible prime row \(r=d/e\), and satisfies \(p>r\). Since \(p\mid s^e-1\), the number of affected prime rows with \(e\le E\) is \(O_c(E^2/\log X)\). In particular \(E=o(\sqrt X)\) gives a density-one exclusion, with no upper bound on the witness prime. This keeps the order-drop branch distinct from the equal-order case, which generally contains the hard support.

For genuine common-Wieferich squares in this branch, one has \(p^2\mid s^e-1\). By the [checked effective abc bound](https://math.mit.edu/~drew/abc/), the log of the repeated-prime product of \(s^e-1\) is \(O_c(e/\log_3 e)\), giving \(O_c(E^2/(\log X\log_3 E))\) rows for large \(E\). Thus \(E=o(\sqrt{X\log_3X})\) is enough there. These are actual no-height-cap exclusions for restricted ranks, not exclusions of all ordinary or all common-Wieferich owners.

### Small primes and common-Wieferich prime-power orders

The ordinary conclusions also hold for all \(p>Z(X)\) with any \(Z(X)\to\infty\), not just for \(p>X\). For periods \(pd\le\sqrt X\), Brun–Titchmarsh on prime rows (or integer progression counting on integer rows) gives an \(o(1)\) relative loss from the summable reciprocal-totient tail over \(p>Z(X)\). This tail follows from the two-base rank count: on \(p\asymp P\), dyadic \(d\le P^{2/3}\) contributes at most \(O(d^{1/2}(\log_2P+1)/(P\log P))\) to \(\sum1/\varphi(pd)\); for larger \(d\) use \(O(P/\log P)\) primes. For periods exceeding \(\sqrt X\), \(p>X^{1/4}\), so the log-weight count still uses \(\log p\gg\log X\); the multiplicity term \(X/(pd)\) is negligible by the same tail argument. Fixed small primes may instead be handled by their exact residue classes.

For common-Wieferich primes, on prime exponents \(n\in[X,2X]\) one can allow the entire rank to be a power \(d=\ell^j\le X^{1-\varepsilon}\) of **one fixed prime** \(\ell\). Fix any \(v>0\) and count only \(p\ge X^v\), with no upper bound on \(p\). There are \(O_c(d f(d)/\log X)\) possible square witnesses at each exact rank, by the gcd bound. If the corresponding class modulo \(d\) is nonunit, no such prime row can lie in it, since \(\ell<X\). Otherwise Brun–Titchmarsh bounds its prime-row size by \(O_\varepsilon(X/(\varphi(d)\log X))\). Thus the loss relative to \(X/\log X\) is
\[
 O_{c,\varepsilon,v,\ell}\left(
        \frac1{\log X}\sum_{\ell^j\le X^{1-\varepsilon}} f(\ell^j)\right)
         =o(1),
\]
using \(d/\varphi(d)\ll_\ell1\) and Cesàro summation. This covers unit phases, which are not subject to the order-drop argument.

The last prime-power order conclusion in fact holds at **first power**, irrespective of ordinariness: replace the class for the square hit by the actual tame class and use \(p\mid G_d\). For any fixed \(0<\delta<1/2\) the order bound can be increased to
\[
 d\le X\exp\!\left[-\log X\,
             \exp\left(-(\log_2X/\log_3X)^{1/2-\delta}\right)\right]
                      =X^{1-o(1)}.
\]
In the previous loss bound replace the final \(\log X\) in the denominator of each summand by \(\log(X/d)\), keeping the exact Brun–Titchmarsh denominator. Orders below \(\sqrt X\) still cost \(o(1)\). Above \(\sqrt X\), \(f(d)\ll f(X)\), while on the equally spaced \(\log d=j\log\ell\) the sum of \(1/\log(X/d)\) is \(O_\ell(1+\log(\log X/u))\), where \(u\) is the lower bound on \(\log(X/d)\) displayed in the exponent. The product is \(O((\log_3X/\log_2X)^\delta)=o(1)\). Nonunit classes remain impossible for the prime rows in \([X,2X]\). One can also multiply \(d\) by a member of a fixed finite set of integers without changing the argument.
