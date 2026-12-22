# Separation of two factors of a shifted factorial with small cofactor

*AI-assisted proof note, 22 December 2026. The character-sum result is unconditional; the subsequent exponential improvement assumes Dirichlet GRH. Two square-lift primes at one reflected factorial parent are covered by this ordinary-divisor restriction only when their remaining cofactor is small.*

Fix a positive integer \(c\). Suppose
\[
m!+c=kab,\qquad k\ge1,\quad a,b\text{ distinct positive odd integers}.
\]
Write \(s=(a+b)/2,\ \delta=|a-b|/2\ge1\) and \(D=k^2\delta^2+kc\). Then
\[
(ks)^2=km!+D.
\tag{1}
\]
Whenever \(D\) is nonsquare, for every fixed \(\epsilon>0\) and all sufficiently large \(m\),
\[
D>m^{4\sqrt{\mathrm e}-\epsilon},
\qquad
k|a-b|>m^{2\sqrt{\mathrm e}-\epsilon}.
\tag{2}
\]
Here \(\mathrm e=\exp(1)\), and the threshold may depend on \(c,\epsilon\). For \(c=1\) or \(2\) the nonsquare condition always holds. Under Dirichlet GRH, the stronger conclusion is
\[
\log\big(k|a-b|\big)\gg_c\sqrt m.
\tag{3}
\]

## Square exceptions

If \(D\) is a square, it is \((k\delta+j)^2\) with \(j\ge1\), and
\[
c=2\delta j+j^2/k,\qquad k\mid j^2.
\]
Consequently \(2\delta\le c-1\) and \(j\le(c-1)/(2\delta)\), so both \(k\) and \(\delta\) are bounded in terms of \(c\). There are no such exceptions for \(c=1,2\). This describes the possible square exceptions at the level of the discriminant; it does not assert that any of the corresponding factorizations actually occur for arbitrarily large \(m\).

## Unconditional bound

Suppose to the contrary that \(D\le m^B\) on an unbounded sequence, for some fixed \(B<4\sqrt{\mathrm e}\). Put \(y=m/(4B+10)\). For every prime \(\ell\le y\), for sufficiently large \(m\),
\[
v_\ell(m!)\ge v_\ell(D)+3.
\]
For \(\ell\le\sqrt m\) this follows from \(v_\ell(m!)\ge\lfloor\sqrt m\rfloor\) and \(v_\ell(D)\le B\log m/\log2\). For larger \(\ell\le y\), it follows from \(\lfloor m/\ell\rfloor\ge4B+9\) and \(v_\ell(D)\le2B\).

By (1), the valuation of \(D\) at such a prime is even, and its unit part is a local square. At 2 the valuation gap of at least three ensures that its odd unit part is a square modulo 8. Therefore the positive squarefree part \(q\) of \(D\) is an odd squarefree integer congruent to 1 modulo 8, and the nonprincipal primitive quadratic character \(\chi\) of conductor \(q\) has \(\chi(\ell)=1\) for all primes \(\ell\le y\). Here \(q>1\) since \(D\) is nonsquare. In particular \(q\) tends to infinity along the putative sequence: any fixed nonprincipal character has some prime on which it is not 1.

Choose a small fixed \(\eta>0\) and \(x=q^{1/4+\eta}\). Since \(q\le D\le m^B\), we may choose \(\eta\) so that \(\log y/\log x>1/\sqrt{\mathrm e}+\nu\) for a fixed \(\nu>0\) and all sufficiently large \(m\). Every \(y\)-smooth integer at most \(x\) has character 1. If \(x>y\), the number of the other integers is at most
\[
x\sum_{y<\ell\le x}\frac1\ell
=x\left(\log\frac{\log x}{\log y}+o(1)\right)
\le(1/2-\rho)x
\]
for fixed \(\rho>0\), by Mertens' theorem for primes. If \(x\le y\), all integers at most \(x\) have character 1. In either case the character sum up to \(x\) is bounded below by a fixed positive multiple of \(x\). Burgess's character-sum bound for primitive characters of cube-free modulus gives \(o(x)\) when \(x=q^{1/4+\eta}\), a contradiction. This is the classical argument yielding the exponent \(1/(4\sqrt{\mathrm e})\) in the least quadratic nonresidue problem; see Granville and Soundararajan, [Large character sums, pretentious characters, Burgess's theorem and the location of zeros](https://dms.umontreal.ca/~andrew/PDFpre/burgess.pdf), introduction. The conductor here is squarefree, as required for the indicated Burgess range.

This proves the bound on \(D\). Since \(k,\delta\ge1\) and \(c\) is fixed, \(D\le(1+c)(k\delta)^2\), so the stated slightly slack exponent for \(k|a-b|\) follows, by first using a smaller exponent slack for \(D\).

## Exponential bound under Dirichlet GRH

Let \(q>1\) now denote the fundamental discriminant of the positive nonsquare \(D\), so \(q\le4D\). Let \(\chi\) be its primitive quadratic character. For every odd prime \(\ell\le m\) not dividing \(D\), (1) implies \(\chi(\ell)=1\). The prime divisors of \(2D\) have total log weight at most \(\log(2D)\).

Use the fixed smooth weight \(w(t)=t(1-t)^2\) on \(0\le t\le1\) and zero for \(t>1\). Its Mellin transform is
\[
\widehat w(z)=\frac{2}{(z+1)(z+2)(z+3)} .
\]
The prime number theorem gives \(\sum_{\ell\le m}\log\ell\,w(\ell/m)=(\int_0^1 w(t)\,dt+o(1))m\). The prime powers with exponent at least two contribute \(o(m)\), and all primes for which the character may differ from 1 cost \(O(\log(2D))\). Thus
\[
\sum_{n\le m}\Lambda(n)\chi(n)w(n/m)
\ge(1/12-o(1))m-O(\log(2D)).
\tag{4}
\]
Under Dirichlet GRH the same sum is \(O(\sqrt m\log(2q))\). Indeed, integrate \(-L'/L(z,\chi)\,m^z\widehat w(z)\) on a line to the right of 1 and shift to \(\Re z=-1/2\). The primitive nonprincipal character has no pole at 1. On GRH each nontrivial zero contributes \(O(\sqrt m/(1+|\gamma|)^3)\); the standard unit-height zero count is \(O(\log(q(2+|\gamma|)))\), making the total \(O(\sqrt m\log(2q))\). The trivial zero at zero, if present, has bounded contribution, and the left-line integral is \(O(m^{-1/2}\log(2q))\) by the functional equation and the decay of the Mellin transform. Contour shifts can be taken at heights away from zeros before passing to the limit.

If \(\log D\) is already a fixed positive multiple of \(m\), (3) follows immediately. Otherwise comparing (4) with this upper bound, using \(q\le4D\), yields \(\log D\gg\sqrt m\). The elementary inequality between \(D\) and \((k\delta)^2\) then gives (3).

## Scope for Erdős #1102

Both prime factors attached to a common reflected factorial parent divide the parent's ordinary shifted factorial, so they obey this bound. For intermediate primes, however, the remaining cofactor \(k\) can be far larger than either bound requires. This proves no scarcity of double-lift parents in the relevant unrestricted range, and no fixed-shift squarefreeness result.

## Almost all rows exclude every polynomial gap and multiplier

There is a broader unconditional counting result. For each fixed \(A>0\), among \(X\le m\le2X\) only \(O_A((\log X)^{B_A})\) rows, for a constant \(B_A\), can have
\[
z^2=k m!+D,\qquad 1\le k,D\le X^A,\quad z\in\mathbb Z.
\tag{5}
\]
In particular, for each fixed \(A_1>0\) almost every sufficiently large \(m\) has no factorization \(m!+c=kab\) into distinct positive odd \(a,b\) with \(k|a-b|\le m^{A_1}\); the number of exceptional rows in a dyad is polylogarithmic. This includes square residuals \(D\).

Here is an extension of the [near-square Gram argument](factorial-exponential-near-square-count.md) to varying multipliers. We count rows, choosing just one triple \((z,k,D)\) per eligible row, with \(z>0\).

### Common inventory

By (5) the local-square argument works on every prime up to \(X/(4A+10)\), for every row in the dyad. Thus \(t=\operatorname{sf}(D)\), the positive squarefree kernel of \(D\), is either 1 or a fundamental discriminant of an even-character quadratic field in which all those primes split (in particular \(t\equiv1\bmod8\)). There are only polylogarithmically many possible \(t\), by the [residual kernel inventory method](factorial-residual-kernel-inventory.md). Explicitly choose a fixed \(0<a<1\) and fixed integer \(r>2A/a\). Take all products of \(r\) distinct primes in \([X^a,2X^a]\), and set \(a_v=1\) for these products and zero elsewhere. They are distinct by unique factorization; their count \(M\) satisfies \(M\gg_A X^{ar}/(\log X)^r\). Their greatest possible size is \(N=(2X^a)^r\). For every nontrivial eligible primitive quadratic character of conductor \(t\le X^A\), all the products have character 1. By the classical multiplicative large sieve,
\[
\#\{t\ne1\} \, M^2
 \ll (X^{2A}+N)\sum_v |a_v|^2
 =O(NM).
\]
Hence the number of kernels including \(t=1\) is \(O_A((\log X)^r)\).

### Weighted signs and nonvanishing

Fix a kernel \(t\) and split the dyad into windows \([M_0,M_0+H]\), with \(H=\lfloor \sigma X/\log(2X)\rfloor\) for a small absolute constant \(\sigma>0\). Let \(W_0=\log(M_0!)\), \(e_\ell=v_\ell(M_0!)\), and write \(D_i=t w_i^2\) on row \(i\).

For \(t\ne1\), work in \(\mathbb Q(\sqrt t)\) and retain the \(\ell\le M_0\) splitting there. At an inert prime, conjugation fixes the unique place and hence the valuations of \(z_i\pm w_i\sqrt t\) agree. Their difference bounds these valuations by \(v_\ell(w_i)\) (the prime is odd), so \(e_\ell\le v_\ell(D_i)\). At ramified primes the different parities of \(v_\ell(z_i^2)\) and \(v_\ell(D_i)\) likewise imply \(e_\ell\le v_\ell(D_i)\). The prime 2 splits from the common inventory argument. Thus the omitted log mass is at most \(\log D_i\le A\log X\), and the retained mass \(W=\sum_{\ell\text{ retained}}e_\ell\log\ell\) differs from \(W_0\) by \(O_A(\log X)\). For \(t=1\), retain all primes and work directly in the rationals.

Choose one prime above each retained prime, or use the rational place for \(t=1\). Give row \(i\) the sign of the higher valuation among \(z_i-w_i\sqrt t,z_i+w_i\sqrt t\). Since their product is \(k_i i!\) and their difference has valuation \(v_\ell(2w_i)\), the higher valuation is at least \(e_\ell-v_\ell(2w_i)\). These signs, with coordinate weights \(\sqrt{e_\ell\log\ell/W}\), form unit vectors.

Group rows having the same normalized ratio \(k_i i!/D_i\) and take one representative per group. If \(i<j\) have equal ratios then \(j!/i!=k_iD_j/(k_jD_i)\le X^{2A}\), so \(j-i\le2A\). Thus each group contains at most \(\lfloor2A\rfloor+1\) rows.

For distinct representatives \(i<j\) put \(P=j!/i!\) and consider
\[
E_{\alpha\beta}
=k_i(z_j-\beta w_j\sqrt t)^2
 -k_j P(z_i-\alpha w_i\sqrt t)^2,\qquad
\alpha,\beta\in\{1,-1\}.
\]
All four expressions are nonzero. If \(t\ne1\) and equality held, the square root of the positive rational \(k_j P/k_i\) would lie in \(\mathbb Q(\sqrt t)\). If rational, comparing coefficients up to sign gives \(D_j=(k_j P/k_i)D_i\), which is the removed equality of normalized ratios. Otherwise the square root is a rational multiple of \(\sqrt t\), and swapping coefficients gives \(z_j=\sqrt{k_j P/k_i}\,w_i\sqrt t\) in absolute value. This is impossible: the right-hand side has log size \(O(H\log X+A\log X)\) whereas \(\log z_j\ge W_0/2\). If \(t=1\), all \(z_i\pm w_i\) are positive for large \(X\). Equality scales one factor by \(\sqrt{k_jP/k_i}\), and their products \(k_\ell\ell!\) force the other factor to scale by the same amount. Taking their half-differences again yields equal normalized ratios.

### Gram bound

Expanding \(E_{\alpha\beta}\) cancels the factorial terms \(k_i k_j j!\). At either embedding,
\[
\log|E_{\alpha\beta}|\le W_0/2+O(H\log X+A\log X+1).
\]
For example \(\log z_j\le W_0/2+O(H\log X+A\log X)\) and \(\log(w_i\sqrt t)\le A\log X/2\); all the remaining terms are polynomial or a polynomial times \(Pz_i\) or \(z_j\).

If the two chosen signs at a prime coincide, then a corresponding place divides \(E_{++}\) to order at least \(2e_\ell-2\max(v_\ell(2w_i),v_\ell(2w_j))\), using its conjugate place for the minus-minus choice. If the signs differ use \(E_{+-}\) and its conjugate. Since the total lost valuation weight is \(O_A(\log X)\), the respective norms bound both agreeing and disagreeing log masses by
\[
W/2+O(H\log X+A\log X+1).
\]
When \(t=1\), instead use the product of the two rational expressions for each of the two groups of signs, with the same size bound. Thus the absolute pairwise inner products are \(O((H\log X+A\log X+1)/W)\).

The coordinate at 2 has squared weight \(w_2=e_2\log2/W\asymp1/\log X\). Choose \(\sigma\) sufficiently small; for all sufficiently large \(X\) the absolute pairwise inner products are at most \(w_2/2\). For \(J\) representatives the largest Gram eigenvalue is at least \(Jw_2\), from the rank-one contribution of this coordinate, and at most \(1+(J-1)w_2/2\), by absolute row sums. Hence \(J=O(\log X)\). Restoring the bounded group sizes, the \(O(\log X)\) windows and the polylogarithmic inventory proves (5).

For the factorization consequence, both \(k\) and \(D=k^2\delta^2+kc\) are at most a fixed power of \(X\) if \(k|a-b|\le m^{A_1}\). Apply (5) with \(z=ks\). This concerns very small cofactors of very close factors. It neither excludes most pairs of intermediate factors nor proves the desired fixed-shift squarefree infinitude.

## More generally: exponentially sized coefficients with small kernels

The same proof in fact gives an inventory of normalized classes, not merely a row count. There is a small absolute constant \(\tau>0\) such that, for each fixed \(A>0\), the number of distinct pairs
\[
\left(t,\frac{k m!}{D}\right),\qquad
 X\le m\le 2X,\quad z^2=k m!+D,\quad
 \log(kD)\le\tau X,\quad t=\operatorname{sf}(D)\le X^A,
\tag{6}
\]
with positive integral \(k,D,z\), is \(O_A((\log X)^{B_A})\). In particular if the logarithmic height is restricted further to \(S\le\tau X\), the number of rows admitting such a triple is
\[
O_A\big((1+S/\log X)(\log X)^{B_A}\big).
\tag{7}
\]
This includes \(S=X^\gamma\) for every fixed \(0<\gamma<1\), with density-one exclusion of this small-kernel class.

To check the extension, the common polylogarithmic inventory of \(t\) for exponentially wide residuals follows from the prime-shell argument in the [exponential near-square note](factorial-exponential-near-square-count.md). The local-square condition here still holds modulo \(m!\), independently of \(k\), and the same shells can be used throughout the dyad since \(m\ge X\). Choosing \(\tau\) small ensures \(v_2(D)+3<v_2(m!)\), so the prime 2 is retained. The omitted weighted prime mass and the valuation comparison losses are now \(O(\tau X)\) instead of \(O_A(\log X)\). Expanding \(E_{\alpha\beta}\) gives the same factorial cancellation and replaces the embedding error by \(O(H\log X+\tau X+1)\), since \(\log(k_iD_i),\log(k_jD_j)\le\tau X\). Its nonvanishing proof works for two different representatives at the same row too, using \(P=1\). Choosing \(\tau,\sigma\) sufficiently small, the Gram proof therefore bounds the number of distinct normalized classes per kernel per window by \(O(\log X)\), even when all triples rather than one per row are used. Restoring the polylogarithmic inventory and windows proves (6).

Two rows \(i<j\) in the same class obey \(j!/i!=k_iD_j/(k_jD_i)\le e^{2S}\), hence differ by at most \(2S/\log X\). This proves (7). On each individual row, with \(D=t w^2\), a class fixes \(z/w\). If \(z/w=u/v\) in lowest positive terms, then every triple on that row and class has \(z=\lambda u,w=\lambda v,k=\lambda^2(u^2-tv^2)/m!\). The least positive \(\lambda_0\) making \(k\) integral is obtained by taking, at each prime in the denominator of \((u^2-tv^2)/m!\) in lowest terms, half its valuation rounded up. All allowed \(\lambda\) are multiples of \(\lambda_0\). Thus (7) also bounds the number of row-specific primitive triples, meaning those which are not proper integral dilates \((z,w,k)\mapsto(jz,jw,j^2k)\) of another triple.

For original factorizations \(m!+c=kab\), fix \(c>0\) and require distinct odd **coprime** positive factors \(a,b\). The normalized ratio \(\rho=k m!/D=m!/(k\delta^2+c)\) determines \(k\delta^2=m!/\rho-c\). Since \(ks^2=m!+c+k\delta^2\), it determines the positive ratio \(\delta/s\), and hence the reduced ratio of the two ordered factors \((s-\delta)/(s+\delta)\). Coprimality makes the ordered pair unique; \(k\) is then determined. Consequently (7) counts all such coprime pairs (including all distinct odd prime pairs), not merely their rows. In the polynomial case no kernel restriction is needed and the total number of coprime pairs with \(k|a-b|\le m^{A_1}\), for any fixed \(A_1\), is polylogarithmic per dyad.

These are strong restrictions on near-square discriminants from small cofactors and close factors. They still allow arbitrary intermediate square owners on factorial rows.

## Growing residual kernels: biased smooth-number packing

A stronger version of (6) allows a superpolynomial kernel. Fix \(C>0,\epsilon>0\), put
\[
Q=\exp(C(\log X)^2/\log\log X),
\]
and replace \(t\le X^A\) in (6) by \(t\le Q\). If the absolute exponential height constant \(\tau>0\) is taken sufficiently small in terms of \(C,\epsilon\), the number of normalized classes is
\[
O_{C,\epsilon}(X^{C/2+\epsilon}).
\tag{8}
\]
With logarithmic height \(S\le\tau X\), the number of rows, primitive triples, or fixed-shift coprime factor pairs is at most
\[
O_{C,\epsilon}((1+S/\log X)X^{C/2+\epsilon}).
\tag{9}
\]
In particular \(S=X^\gamma\), \(0<\gamma<1\), gives density-one exclusion whenever \(C<2(1-\gamma)\). If the multiplier \(k\) is fixed, or belongs to a fixed squarefree class (so that the ratio of any two multipliers is a rational square), the row multiplicity of a normalized class is at most two. Indeed the factorial ratio between its rows would be a rational square, and a product of two or more consecutive integers cannot be a perfect square by the Erdős–Selfridge theorem. For these multiplier classes the factor \(1+S/\log X\) can be omitted for row counts.

Here the following variant of the [Burgess packing argument](factorial-squares-polylogarithmic-count.md#an-explicit-exponent-from-burgess-packing) permits a small proportion of nonsplitting primes, rather than requiring all small primes to split.

For an eligible kernel \(t\) take its primitive quadratic character \(\chi_t\), including the principal character for \(t=1\). As before \(t\equiv1\bmod8\). For odd primes \(\ell\le X\) with \(\chi_t(\ell)\ne1\), (5) implies \(v_\ell(D)\ge v_\ell(m!)\). Since \(v_\ell(m!)\ge\lfloor m/\ell\rfloor\ge X/(2\ell)\), 
\[
\sum_{\ell\le X,\ \chi_t(\ell)\ne1}\frac{\log\ell}{\ell}\le2\tau.
\tag{10}
\]
The prime 2 is not exceptional. No common bad-prime set is assumed between different characters.

Fix a small positive \(\eta\) and take \(L=\lfloor Q^{1/2+\eta}\rfloor\), \(y=X\), \(u=\log L/\log y\), and let \(\mathcal S\) be the set of \(y\)-smooth integers up to \(L\). Write \(\Psi(L,y)=|\mathcal S|\). The uniform smooth-number asymptotic and the Dickman ratio bound in Hildebrand–Tenenbaum, [Integers without large prime factors](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf), Theorem 1.1 and Corollary 2.4, imply uniformly for primes \(\ell\le y\)
\[
\frac{\Psi(L/\ell,y)}{\Psi(L,y)}
\ll \ell^{-1}\exp\!\left(\frac{\log\ell}{\log y}\xi(u)\right),
\quad e^{\xi(u)}=1+u\xi(u).
\]
The required smooth-number range holds here since \(u\asymp_C \log X/\log\log X\). Also \(\xi(u)=\log u+\log\log u+O(1)\), hence \(e^{\xi(u)}=O_{C,\eta}(\log X)\). The function \(\exp(v\xi(u)/\log y)/v\) has its maximum on \([\log2,\log y]\) at an endpoint, since its logarithm is convex. This maximum is \(O_{C,\eta}(1)\). Therefore, by (10), the fraction of \(\mathcal S\) divisible by any bad prime of a given character is \(O_{C,\eta}(\tau)\). Every other smooth integer has character value 1. Taking \(\tau\) sufficiently small makes each character sum on \(\mathcal S\) at least \(\Psi(L,y)/2\).

Let \(B\) be the number of distinct eligible characters. By Cauchy–Schwarz on \(\mathcal S\),
\[
 \sum_{n\le L}\left|\sum_t\chi_t(n)\right|^2
 \ge B^2\Psi(L,y)/4 .
\]
Meanwhile distinct characters have product a nonprincipal primitive quadratic character of odd squarefree conductor at most \(Q^2\), with the additional condition that \(n\) be coprime to their common squarefree factor \(g\). By inclusion–exclusion and Burgess on that squarefree conductor, for fixed integer \(r>1/\eta\) and sufficiently small \(\nu>0\), each off-diagonal product sum is at most
\[
O_{r,\nu}\!\left(L^{1-1/r}Q^{(r+1)/(2r^2)+2\nu}
 \prod_{\ell\mid g}(1+\ell^{-1+1/r})\right)
=O_{C,\eta}(LQ^{-\lambda})
\]
for some \(\lambda>0\). In the last step use \(\prod_{\ell\mid g}(1+\ell^{-1+1/r})\le 2^{\omega(g)}=Q^{o(1)}\), even though the primes of \(g\) need not all be large. Diagonal terms cost at most \(LB\). The Dickman asymptotic gives \(L/\Psi(L,y)=X^{(1/2+\eta)C+o(1)}=Q^{o(1)}\). The off-diagonal term is thus absorbed into the smooth lower bound, giving \(B\ll L/\Psi(L,y)\). Taking \(\eta\) small in terms of \(\epsilon\) yields the claimed \(X^{C/2+\epsilon}\) bound after the polylogarithmic Gram and window factors.

This inventory and normalized-class result treats genuine varying multipliers and exponential residual heights. It agrees with, but is not claimed to improve, the earlier \(b<2\) fixed-shift parity-kernel bound. Intermediate isolated square divisors leaving much larger residual kernels are still unrestricted.
