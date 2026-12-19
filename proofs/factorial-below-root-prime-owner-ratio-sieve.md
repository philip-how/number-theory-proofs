# A local-image sieve below the factorial cube-root scale

*AI-assisted proof note. Unconditional. This counts collisions between actual square divisors; it does not exclude an isolated owner.*

Fix a finite set of nonzero shifts, and write \(F=n!\). For \(0<\beta<2/3\) and fixed \(\epsilon>0\), almost every row \(n\) has the following property: if two distinct primes \(p<p+h\), with \(p\ge F^{1/3}/n^\beta\), own square divisors of shifts from the set, then
\[
                  h>n^{1/3-\beta/2-\epsilon}(p^4/F)^{1/3}.
\]
Here “almost every” means that the exceptional indices have natural density zero. More precisely, for \(X\le n\le2X\), the number of exceptional rows with a gap at most \(C(p^4/F)^{1/3}\) is \(O((1+C)^3 X^{3\beta/2}(\log X)^3)\) for \(1\le C\le X^A\) and fixed \(A,\beta\). This doubles the permissible range of \(\beta\) compared with counting all candidate integer ratios in the preceding argument.

## The local value set

We use the [adaptive spacing identities](factorial-one-owner-matching-root-windows.md#density-one-square-spacing-above-the-cube-root-threshold). For the two shifts \(c,c'\), put \(d=c'-c,\ m=(c+c')/2,\ Z=2p+h\), and \(b=(F+c)/p^2-(F+c')/(p+h)^2\). At the stated factorial scales, \(h\) must be factorial-scale by the unconditional small-constant gap; the centered integer \(D\) is \(O(1+C^3)\), and \(D\ne0,\ d\ne0\) as in that earlier proof. Recall
\[
 D Z=bh^2+4d,\quad 16h(F+m)=bZ(Z^2-3h^2)+D(Z^2+h^2),\quad
 K=16d^2(4bd+D^2)/h\in\mathbb Z .
\]
Here \(b/h\ll F/p^3\ll X^{3\beta}\), giving \(|K|\ll X^{3\beta}\). For each fixed \((D,K)\), substitute \(b=Kh/(64d^3)-D^2/(4d)\); the resulting degree-nine (or degree-five when \(K=0\)) polynomial has polynomially bounded height after clearing denominators, and the uniform polynomial-factorial estimate gives \(O((\log X)^2)\) rows per pair.

Let \(\ell\le X\) be a test prime not dividing \(2dD\); both owners exceed it. Work modulo \(\ell\), where \(F=0\). If \(h=0\), the degree-nine substitution just used, expanded after dividing by \(h\) as a polynomial identity over \(\mathbb Z[1/(2d)]\), gives
\[
               16D^3F=K-16mD^3+5D^4h+h^2 V(h),
               \qquad V\in\mathbb Z[1/(2d)][h].
\]
Thus \(K/D^3=16m\bmod\ell\). For \(h\ne0\), put \(u=Z/h\), so \(u\ne\pm1\), and
\[
 J(u)=-d(u^2+1)+4mu,\quad H(u)=d(u^3-3u)+4m,\quad L(u)=(u^2-1)^2.
\]
The original quotients give \(b h^2=4J(u)/L(u)\); the first identity and \(J+dL=uH\) show \(D h=4H(u)/L(u)\) if \(u\ne0\). At \(u=0\) the second identity gives the same formula directly. Consequently \(H(u)\ne0\) and \(K/D^3\) belongs to the value set of the fixed rational function
\[
                         R(u)=4d^2 L(u)\,
                          \frac{d J(u)L(u)+H(u)^2}{H(u)^3}.
\]
This follows by writing \(K/D^3=16d^2(4d b h^2+(Dh)^2)/(Dh)^3\).

## Sieve on the ratio integer

The cubic \(H\) is separable: its two critical points are \(\pm1\), where its values \(4c,4c'\) are nonzero. At an \(H\)-root, \(J=-dL\ne0\), so the numerator never cancels a pole. Its degree is at most nine because the degree-six terms in \(dJL+H^2\) cancel. The map \(R\) has degree nine, and its pole divisor consists of three triple poles. Thus tame geometric inertia at infinity has cycle type \((3)(3)(3)\), a derangement.

Take the positive-density set of rational primes splitting completely in the fixed constant field of the Galois closure of this rational map, omitting the finitely many primes of bad reduction. The reduced cover at these primes has arithmetic group equal to its geometric group: one may spread out the geometrically connected Galois closure over its constant field. Finite-field Chebotarev for this fixed cover, or the Weil bound on its twists, then shows that a fixed positive proportion of residues have this derangement conjugacy class and thus are not values of \(R\). The \(O(\sqrt\ell)\) error and the one extra class above still give a uniform bound \(\nu_\ell\le(1-\delta)\ell\) on occupied residues for some \(\delta>0\).

For fixed \(D\), let \(\mathcal A\subset[-Y,Y]\) be the occurring values of \(K\), with \(Y\asymp X^{3\beta}\) and \(Q\asymp\sqrt Y\). Because \(\beta<2/3\), \(Q\le X\) for all sufficiently large \(X\). Use the above set of primes in \([Q/2,Q]\), omitting divisors of \(D\). There are \(\gg Q/\log Q\) such primes by Chebotarev, since the omission costs only \(O(\log|D|/\log Q)\) primes. By Cauchy and additive orthogonality,
\[
 \sum_{a=1}^{\ell-1}
    \left|\sum_{k\in\mathcal A}e^{2\pi iak/\ell}\right|^2
       \ge (\ell/\nu_\ell-1)|\mathcal A|^2
       \gg |\mathcal A|^2 .
\]
Summing over the tested primes and applying the ordinary additive large sieve (the reduced test fractions are \(Q^{-2}\)-separated) gives
\[
        (Q/\log Q)|\mathcal A|^2
            \ll (Y+Q^2)|\mathcal A|,\qquad
         |\mathcal A|\ll X^{3\beta/2}\log X .
\]
There are \(O((1+C)^3)\) choices of \(D\). Together with the polynomial-factorial row bound this proves the claimed exception estimate and hence the density-one result.

The displayed integer lift also gives a separate divisibility restriction without the lower cutoff on \(p\). For any prime \(\ell\mid h\) not dividing \(2d\), the identity \(DZ=bh^2+4d\) gives \(\ell\nmid D\), and \(K-16mD^3\) is divisible by \(\gcd(h,F)\) at \(\ell\). If also \(\ell\ne5\) and \(v_\ell(h)<v_\ell(F)\), then \(v_\ell(K-16mD^3)=v_\ell(h)\). This does not by itself bound the number of gaps below all the polynomially widened cube-root scales.
