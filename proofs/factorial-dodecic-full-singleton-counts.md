# Full-coordinate factorial divisor bounds at the split twelfths

*AI-assisted proof note. These estimates are for actual prime divisors of the fixed translates, in four bands of \(n/p\). They do not require a second contact or a restriction on the norm coordinates.*

Fix \(c\ne0\) and an integer offset \(t\). For \(p=12m+1\) prime and \(X\le n<2X\), count the pairs \((n,p)\) with \(p\mid n!+c\) and \(n=jm+t\). For \(j=5,7\), the count is
\[
                        O_{c,t,\varepsilon}(X^{17/18+\varepsilon}).
\]
For \(j=1,11\), it is \(O_{c,t}(X^{1-\delta})\) for an absolute \(\delta>0\). The same bounds hold automatically for actual \(p^2\)-divisors.

The [dodecic Jacobi identities and short-product transfer](factorial-dodecic-clipped-singleton-counts.md) give corresponding coordinates
\[
 p=a^2+b^2,\qquad 4p=U^2+3v^2,\qquad p\asymp X.
\]
For \(j=5,7\) an actual contact implies \(p\mid A b^3\pm Bv^2\) with \(A=8E^6,B=3G^6\); for \(j=1,11\) it implies \(p\mid A b^3v^2\pm C\) with \(A=24E^6,C=G^6\). The nonzero integers \(E,G\) depend only on \(c,t,j\) up to signs. It suffices to count candidates for these necessary conditions.

## The fifth and seventh twelfths: a square sieve on a smooth floor

Write \(Y=\sqrt X\). Work with \(a,b>0\) by allowing both signs in the condition. Restrict to \(a^2+b^2\asymp Y^2\). Discard \(a<Y^{8/9}\), \(b<Y^{8/9}\) and \(|\sqrt3a-b|<Y^{8/9}\) at a total cost \(O(Y^{17/9})\). Define \(f_b(a)=A b^3/(a^2+b^2)\). Since \(3v^2\le4p\), the integer \(k=(A b^3\pm Bv^2)/p\) belongs to \(\lfloor f_b(a)\rfloor+\mathcal R\), for a fixed finite set of shifts \(\mathcal R\). For a fixed choice \(r\in\mathcal R\) and sign, an actual contact requires
\[
 W(a,b)=\pm B\,[A b^3-(\lfloor f_b(a)\rfloor+r)(a^2+b^2)]
\]
to be a nonzero square. It has magnitude \(O_B(Y^2)\) for all the candidate pairs, and the true \(v\) is nonzero since \(4p=U^2+3v^2\) and \(p\) is prime.

For the square sieve take primes \(\ell\asymp Y^{1/9}\), \(\ell\nmid B\). A nonzero square of magnitude \(O_B(Y^2)\) is divisible by at most \(O_B(1)\) of them, so its average quadratic symbol is at least \(1/2\) for large \(Y\). Squaring and expanding the symbol average bounds the square count by the diagonal \(O(Y^{17/9}\log Y)\) plus a constant times the largest absolute sum with the Jacobi character \(\chi_q\), \(q=\ell_1\ell_2\asymp Y^{2/9}\) for two distinct selected primes. Pairs with \(\gcd(a^2+b^2,q)>1\) contribute \(O(Y^{17/9})\), by counting roots in \(a\) modulo either prime for each \(b\).

Fix \(b\) and \(a\equiv\alpha\bmod q\) with \(\alpha^2+b^2\) a unit modulo \(q\). Write \(S_h=\sum_a \exp(2\pi i h f_b(a)/q)\) in this line on the retained intervals. Direct differentiation gives
\[
 f_b''(a)=\frac{2A b^3(3a^2-b^2)}{(a^2+b^2)^3},
 \qquad Y^{-4/3}\ll_A |f_b''(a)|\ll_A Y^{-1}.
\]
For the lower bound, small \(b/Y\) forces \(a\asymp Y\) away from the inflection, giving \(b^3/Y^4\gg Y^{-4/3}\); for \(b\asymp Y\) use the discarded inflection interval. Split into \(O(\log Y)\) dyadic derivative ranges, with \(O(1)\) intervals per range by bounded-degree polynomial inequalities. On \(a=\alpha+qj\), the second derivative of the Fourier phase is \(hq f_b''(a)\). The classical second-derivative bound gives, for \(1\le h\le H=\lfloor Y^{1/3}\rfloor\),
\[
 |S_h|\ll_A q^{-1/2}\log Y\left(Y^{1/2}\sqrt h+Y^{2/3}/\sqrt h\right).
\]

We use the Fourier cancellation of the square-sieve character, not a separate discrepancy bound on each output residue. In this line the summand is a periodic step function \(g(x)\) at \(x=f_b(a)/q\), with values \(g_k=\chi_q(C_1-D_1 k)\) on \([k/q,(k+1)/q)\); \(D_1\) is a unit. Here \(C_1,D_1\) absorb \(B,r,\alpha,b\) and the sign. The discrete mean is zero and every discrete Fourier coefficient, in the sum convention, has magnitude at most \(\sqrt q\) by CRT and the quadratic Gauss sum. Write the step function as a sum of translated sawtooths whose coefficients are the jumps of \(g\). [Vaaler's sawtooth approximation, Theorem 18](https://doi.org/10.1090/S0273-0979-1985-15349-2) gives a degree-\(H\) approximation to the sawtooth with Fourier coefficients \(O(1/|h|)\), and pointwise error \(O(K_H(x)/H)\), where \(K_H\) is the normalized Fejér kernel with constant term 1. At the jump points the half-open convention changes the bound by at most an absolute factor. The main coefficient for \(g\) is therefore \(O(\sqrt q\min(1/q,1/|h|))\), since the Fourier transform of the jumps has the extra factor \(1-e^{2\pi i h/q}\). The total error is bounded by a constant times
\[
                  H^{-1}\sum_{k<q}K_H(x-k/q).
\]
The sum over the grid of translates retains only the frequencies divisible by \(q\).

Consequently the line sum in absolute value is bounded by
\[
 \ll \sqrt q\sum_{1\le h\le H}\min(1/q,1/h)|S_h|
       +\frac qH\left(Y/q+\sum_{1\le d\le H/q}|S_{dq}|\right)
 \ll_A \log Y\left(\frac YH+Y^{1/2}\sqrt H+\frac{Y^{2/3}}{\sqrt q}\right).
\]
Summing over the \(O(Yq)\) lines gives \(O_A(Y^{17/9}\log Y)\). Including the diagonal and discarded pairs proves the claimed fixed-offset bound. If \(|t|\le\eta\log X/\log\log X\) for sufficiently small fixed \(\eta>0\), the \(O(B)\) shift choices, the derivative losses in \(A\) and the prime divisors of \(B\) can all be absorbed at a smaller positive power saving: \(A,B\le X^{6\eta+o(1)}\), and the excluded sieve primes dividing \(B\) are \(O_\eta(1)\). Summing the resulting bound over this offset window also preserves a power saving.

## The first and eleventh twelfths: a real quadratic lattice

Here the necessary condition is
\[
             \left\|A b^3v^2/(a^2+b^2)\right\|\ll_C Y^{-2}.
\]
Take a small absolute \(\delta_0>0\), fixed below. Discard rows with any of \(|a|,|b|,|v|\) less than \(Y^{1-\delta_0}\). The Gaussian and Eisenstein norm-pair boxes count these losses by \(O(Y^{2-\delta_0})\). Choose the sign of \(U\) so \(s=U-2a\) has \(|s|\ge2|a|\). Write \(w_1=U+2a\), so
\[
 s w_1=4b^2-3v^2,\qquad a=(w_1-s)/4 .
\]
In \(\mathbb Z[\sqrt3]\), the norm of \(2b+v\sqrt3\) is divisible by \(|s|\). Select an ideal divisor \(I\) of \((2b+v\sqrt3)\) by taking at each split \(\ell^e\Vert |s|\) exponents summing to \(e\), at each ramified prime its exponent \(e\), and at each inert prime its exponent \(\lceil e/2\rceil\). The available valuations always suffice. There are at most \(\tau(|s|)\) possible ideals for that \(s\), and \(S'=\operatorname{N}I\ge|s|\). The ring has class number one by the real quadratic Minkowski bound \(\sqrt{12}/2<2\). Using powers of \(2+\sqrt3\), choose a generator \(\alpha\) of \(I\) with both embeddings of size \(\asymp\sqrt{S'}\). Therefore
\[
 2b+v\sqrt3=\alpha(u+w\sqrt3),\qquad |u|,|w|\ll N:=Y/\sqrt{S'}.
\]
The generator and the coordinates determine \(a,b,v\), and hence \(p\). Ideals with \(S'>Y^{1+\delta_0}\) contribute at most \(O_\varepsilon(Y^{2-\delta_0+\varepsilon})\) by the box bound \(O(1+Y^2/S')\) summed over \(O(Y)\) values of \(s\) and \(\tau(|s|)\) ideals. Otherwise \(Y^{(1-\delta_0)/2}\le N\le Y^{(1+\delta_0)/2}\).

Fix \(s,I,w\). Set \(R=u/N\), \(W=w/N\), \(\sigma=s/Y\). Write \(B_0=b/Y,V_0=v/Y\) as linear forms in \(R,W\), with their matrix and inverse uniformly bounded by the balanced embeddings. Let
\[
 L_0=\frac{(\operatorname{sgn}\operatorname{N}\alpha)(R^2-3W^2)-\sigma^2}{4},
 \qquad D=L_0^2+\sigma^2 B_0^2,\qquad P=B_0^3V_0^2 .
\]
Then \(L_0=as/Y^2\), \(D\asymp\sigma^2\) on the physical sector, and the phase is \(A Y^3\sigma^2 P(R)/D(R)\).

For \(\sigma\ne0\) and \(B_0,V_0\) not identically zero on the line, \(P/D\) is not a polynomial. Indeed \(D\) has degree four. All prospective common roots of \(D\) and \(P\) are real, because \(P\) is a product of real linear factors. At a zero of \(V_0\), either \(B_0\ne0\) and \(D>0\), or invertibility forces \(R=W=0\), again with \(D>0\). At a zero of \(B_0\) where \(D=0\), \(D\) has multiplicity exactly two (the square of a nonzero-slope linear term plus a real square). This cannot account for four roots counting multiplicities. This reasoning also covers constant nonzero linear factors on the line.

In particular \((P/D)^{(7)}=T/D^8\) has a nonzero numerator polynomial \(T\) of bounded degree. Its coefficients depend polynomially on parameters in fixed compact boxes, with the matrix uniformly invertible. The compact [semialgebraic Łojasiewicz inequality](https://mate.dm.uba.ar/~psolerno/Solerno%2C%20Effective%20Lojasiewicz%20Inequalities%20in%20semialgebraic.pdf) applied to the coefficient norms implies
\[
 \|T\|_{\mathrm{coef}}\gg
       (|\sigma|^2\|B_0\|_{\mathrm{coef}}^2\|V_0\|_{\mathrm{coef}}^2)^{C_2}
       \gg Y^{-C_3\delta_0}
\]
for fixed constants \(C_2,C_3\). The last inequality uses an admissible point on the line, where \(|s|,|b|,|v|\ge Y^{1-\delta_0}\); discard the line if none exists. For a sufficiently large fixed \(C_4\), the sublevel set \(|T|\le Y^{-C_4\delta_0}\) has total length \(O(Y^{-2\delta_0})\) in \(R\) and \(O(1)\) components. To see the length bound, interpolate at degree-plus-one points in the sublevel set separated by a constant times its measure; the coefficient bound just obtained rules out greater measure. Remove these intervals at cost \(O(NY^{-2\delta_0}+1)\) per line.

For the remaining intervals, the seventh derivative of the phase multiplied by \(1\le h\le Y^{\delta_0}\) has magnitude between \(Y^{-1/2-O(\delta_0)}\) and \(Y^{-1/2+O(\delta_0)}\), by differentiating \(R=u/N\). Divide into \(O(\log Y)\) dyadic derivative ranges with \(O(1)\) connected components each, since the inequalities are of bounded degree. The classical seventh-derivative bound, [Heath-Brown, equation (1)](https://arxiv.org/pdf/1601.04493), gives \(O(N\lambda^{1/126}+N^{31/32}\lambda^{-1/126})\) for a derivative of fixed sign and magnitude comparable to \(\lambda\). Both terms have a power saving at \(N\asymp Y^{1/2}\), \(\lambda\asymp Y^{-1/2}\). Choose \(\delta_0\) sufficiently small so that the summed exponential bound is \(O(NY^{-2\delta_0})\), uniformly in \(h\) in the stated range. Erdős–Turán for the target interval now gives \(O(NY^{-\delta_0})\) admissible \(u\) per line including the removed points. There are \(O(N)\) choices of \(w\). Summing over the ideals and \(s\) costs at most
\[
 Y^{2-\delta_0}\sum_{1\le|s|\ll Y}\tau(|s|)/|s|
 \ll_\varepsilon Y^{2-\delta_0+\varepsilon}.
\]
This and the discarded regions give the claimed power saving in \(X\).

### Wider logarithmic offsets and the split octic analogue

The same lattice proof gives a power saving uniformly for \(|t|\le\eta\log X/\log\log X\) for any fixed \(\eta<1/6\) in the directions \(j=1,\ t\ge0\) and \(j=11,\ t\le0\), and for any fixed finite \(\eta>0\) in the other two directions. In the former, the short product gives \(A=X^{o(1)}\) and \(C\le X^{6\eta+o(1)}\); the test interval still has power-small length. In the latter \(C=X^{o(1)}\) and \(A\le X^{6\eta+o(1)}\). Use derivative order \(k=\lceil2(3+\log_Y A)+1\rceil\), which ranges over finitely many values depending on \(\eta\). At the central scales the derivative exponent in \(Y\) is \(3+\log_Y A-k/2\in[-1,-1/2]\). The polynomial nondegeneracy and compact sublevel argument work for these same finitely many orders. Both terms in the classical \(k\)-th derivative bound still give a power saving in this range. Taking \(\delta_0\) smaller to allow all the orders and either interval length gives a uniform saving, also after summing over the offsets.

The same argument applies to the [first and seventh split octiles](factorial-octic-singleton-owner-counts.md) with \(\mathbb Q(\sqrt2)\), \((u-a)(u+a)=b^2-2v^2\) for \(p=u^2+2v^2=a^2+b^2\), and the phase \(16E^4 b v^2/p\). The norm lattice and balanced generator work here as well, with discriminant 8 and the unit \(1+\sqrt2\). The phase has central scale \(Y\), rather than \(Y^3\), and numerator \(B_0V_0^2\), with the same nonpolynomiality argument. This gives a third-derivative proof at fixed offsets and uniform power savings in the analogous logarithmic windows (any fixed \(\eta<1/4\) at forward positive/reflected negative offsets, and any fixed finite \(\eta>0\) in the opposite directions, now replacing \(3\) by \(1\) in the formula for \(k\)). At fixed offset this lattice bound does not improve the previous octic exponent obtained by the approximate determinant method.

These estimates do not bound primes of arbitrary \(p/n\), in particular the isolated intermediate square-divisor problem for \(n!+c\) remains open.
