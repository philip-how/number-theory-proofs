# Paired factorial power classes in wider short windows

These are divisibility and rank results, not squarefreeness results. They refine the [previous short-window power-class argument](factorial-short-window-power-class-matching.md), which in turn builds on the [short-block squareclass proof](factorial-short-block-squareclass-independence.md).

Fix integers \(b\ge2\), \(r\ge1\), and \(C\ge1\). At each row \(X<n\le X+H\) take at most \(r\) distinct positive integers \(c_{ni}\le C\), allowed to vary with \(n\), and put
\[
M_{ni}=(n!)^b-c_{ni}^b .
\]

* For fixed \(0<\varepsilon<1\) and \(H\le(1-\varepsilon)\sqrt{2X/r}\), these labels are independent modulo rational \(b\)-th powers for sufficiently large \(X\).
* For prime \(b\), all the labels in this range can be assigned distinct primes \(p>n\) of valuation nonzero modulo \(b\). The wider range \(H\le(1-\varepsilon)\sqrt{2bX/(r(b-1))}\) has at most \(O_{b,C,\varepsilon}(1)\) unmatched labels.
* In particular when \(b=2\), one sign of **each** opposite-shift pair in **every** row gets an odd-valuation prime, all distinct across rows and pairs, at the smaller cutoff. The signs are chosen by the matching, not prescribed. The wider cutoff allows only the stated bounded number of exceptions.

## A support-sensitive power exclusion

Suppose there is a relation with support \(s>0\) and exponents \(a_{ni}\in\{0,\ldots,b-1\}\). Replacing it by its negative if necessary gives \(A=\sum a_{ni}\le bs/2\). We prove this impossible whenever \(sH\le 2(1-\delta)X\) for any fixed \(\delta>0\), in windows \(H=O(\sqrt X)\). Put \(x_{ni}=(c_{ni}/n!)^b\) and
\[
P(z)=\prod (1-x_{ni}z)^{a_{ni}/b}.
\]
The power assumption makes \(P(1)\) rational, with denominator dividing \(\prod(n!)^{a_{ni}}\). If \(d=\lceil A/b\rceil\), then
\[
D=b^d d!\,((X+H)!)^{bd}
\]
clears both that denominator and all coefficients through degree \(d\). The important choice is the ceiling: the first omitted term then has factorial exponent \(b(d+1)\), exceeding the cleared exponent \(bd\) by the full \(b\), even when \(A\) is not a multiple of \(b\).

The absolute binomial coefficients are at most one, and \(\sum x_{ni}\le C_1/((X+1)!)^b\), with \(C_1\) fixed. Hence the omitted tail at \(z=1\), multiplied by \(D\), has log magnitude at most
\[
-b\log((X+1)!)+bdH\log(X+H)+O_{b,C}(d\log(d+2)).
\]
Here \(dH\le sH/2+H\le(1-\delta/2)X\) for large \(X\). The cleared tail would be an integer of magnitude below one.

To show it is nonzero, let \(n_0\) be the earliest active row and set \(x_0=\max_i x_{n_0i}\) over active labels there. The largest value is unique by distinctness within that row. After normalizing the variable by \(x_0\), the earliest row has series \((1-z)^\beta G(z)\), with \(0<\beta\le1-1/b\) and \(G\) analytic in a disk of radius greater than one and positive at 1. Its degree-\(j\) coefficient is asymptotic to \(G(1)(-1)^j\binom\beta j\): the coefficient convolution gives this by geometric decay of the coefficients of \(G\), splitting at \(j/2\). This holds uniformly over the finite set of first-row shift and exponent choices. If needed, raise \(d\) to a fixed menu-dependent minimum before truncating; this adds only \(O(H)\) to the product \(dH\).

The earliest-row coefficient at \(j=d+1\) has magnitude \(\gg_{b,C} j^{-1-\beta}\) on the normalized scale. The normalized arguments in all later rows sum to \(O_{b,C}(X^{-b})\). Since the earliest-row series has bounded sum of absolute coefficients, convolution with the other rows changes the coefficient by \(O_{b,C}(X^{-b})\), smaller than the leading term for \(j=O(\sqrt X)\). After undoing the normalization, the first omitted term has magnitude \(\gg x_0^j j^{-1-\beta}\); subsequent terms together are \(O((C_2 x_0)^{j+1})\) by a geometric majorant and are negligible. Thus the cleared tail cannot vanish. This proves the support exclusion.

## Rank and actual prime witnesses

At the smaller cutoff \(s\le rH\) makes the exclusion universal. For prime \(b\), at the wider cutoff the kernel of the valuation map modulo \(b\) has bounded dimension. Indeed its nonzero words have weight more than \(2(1-\delta)X/H\), exceeding \((1-1/b)rH\) by a fixed relative margin if \(\delta\) is chosen sufficiently small. The ordered-pair distance sum in any length-\(N\) code over \(b\) symbols is at most \(M^2N(1-1/b)\), where \(M\) is the number of words: per coordinate apply Cauchy–Schwarz to the symbol populations. It is at least \(M(M-1)\) times the minimum distance. These bounds force \(M=O_{b,\varepsilon}(1)\) here.

For sufficiently large \(n\), the valuations of \(M_{ni}\) at primes \(p\le n\) are either zero or \(b\,v_p(c_{ni})\), since the shift is bounded. Thus every nonzero coordinate modulo \(b\) really represents a prime above that label's row. Choose a maximal independent set of valuation vectors, then apply Hall since every subset of those vectors has at least its size in nonzero prime coordinates. For \(b=2\), such a prime divides at most one factor of \((n!-c_{ni})(n!+c_{ni})\), since \(p>n>2C\). This proves the claimed sign selection and distinctness.

## Polynomially growing moving magnitudes

With \(b,r\) fixed, the same conclusions hold if the row menus instead have distinct magnitudes \(1\le c_{ni}\le X^\alpha\) for any fixed \(\alpha<1/2\). They also hold for any \(\alpha<1\) under a fixed multiplicative separation within each row (whenever \(a<a'\) in the same menu, \(a/a'\le1-\eta\) for fixed \(\eta>0\)); for one magnitude per row this separation is vacuous. These are moving-shift results, not fixed-shift squarefreeness results.

It suffices to revisit coefficient dominance. With \(x_0\) the largest argument in the first active row, normalize the first-row series as
\[
A(z)=(1-z)^\beta G(z),\qquad
G(z)=\prod_i(1-\rho_i z)^{\beta_i},
\]
where \(0<\rho_i\le 1-\Delta\), the exponents are positive multiples of \(1/b\) below 1, and \(\Delta\gg_{b,r} X^{-\alpha}\) by distinct integral magnitudes. Under multiplicative separation \(\Delta\) is bounded below. For \(m\Delta\gg(\log X)^2\), with \(m\) growing, one has uniformly
\[
[z^m]A(z)=(-1)^m\binom{\beta}{m}G(1)\bigl(1+O_{b,r}((m\Delta)^{-1})+o(1)\bigr).
\tag{4}
\]
Here and below in the separated case, a sufficiently large fixed minimum degree suffices for uniform bounded relative error.

To see (4), deform the coefficient contour to the cut \([1,\infty)\); the integral at infinity vanishes for \(m>r\) because the growth exponent of the product is at most \(r\). On \(t=1+v\) for \(0<v\le\Delta/2\), the jump of the first factor is a fixed imaginary constant times \(v^\beta\), while \(G(1+v)=G(1)(1+O_r(v/\Delta))\) by differentiating the product on this interval. The main integral is the same beta integral as for the coefficient of \((1-z)^\beta\); inserting an extra \(v\) costs \(O_b(1/m)\) relative to it. The rest of the cut contributes \(O_r((1+\Delta/2)^{-m+r}/(m-r))\), by bounding the absolute product by \((2t)^r\). This is negligible relative to \(G(1)m^{-1-\beta}\) since \(G(1)\ge \Delta^r\). This proves the uniform estimate. If there are no smaller arguments, the binomial coefficient formula is exact.

In the unseparated case raise the truncation degree \(d\) to at least \(2X^\alpha(\log X)^2\); this is \(o(\sqrt X)\) and does not harm the tail exponent. The largest absolute \(x_{ni}\) is at most \(X^{b\alpha}/((X+1)!)^b\), costing \(O_{b,r}((d+1)\log X)\) in the log tail estimate, also harmless. Formula (4) gives a uniform constant bound on \(|[z^{m-j}]A/[z^m]A|\) for \(m=d+1,\ 0\le j\le m/2\), by the binomial coefficients and the same factor \(G(1)\). The later rows have normalized arguments of total size \(O_{b,r}(X^{-b(1-\alpha)})\), since each later step loses at least a factor \(X^b\) and the first active magnitude is at least one. Hence the terms of convolution with \(j\le m/2\) perturb the leading coefficient by \(O_{b,r}(X^{-b(1-\alpha)})\) relative to it. For larger \(j\), the later coefficient bounds are geometric in \(X^{-b(1-\alpha)}\) and beat the possible inverse polynomial factor in \(G(1)m^{-1-\beta}\). For separated menus the same argument uses \(G(1)\gg_{b,r,\eta}1\), so a fixed large minimum cutoff works uniformly. Subsequent terms at \(z=1\) are again negligible by the factorial smallness of \(x_0\). This replaces the only bounded-magnitude step of the proof. Finally, for every prime dividing \(c_{ni}\le X^\alpha\), \(v_p(n!)\ge\lfloor X/p\rfloor\) exceeds \(v_p(c_{ni})\) when \(\alpha<1\), so the prime witness interpretation is unchanged.
