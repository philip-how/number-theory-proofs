# Sharp sparse-factor ranks and two positive-term lift obstructions

*AI-assisted proof note. The conclusions concern actual repeated divisors with jointly sparse signed digit formats, not arbitrary square witnesses.*

Use the [elementary signed-digit Laurent identity and Newton support bound](dyadic-elementary-signed-digits-and-trinomials.md), and its [comparable-exponent box counting consequence](dyadic-sparse-witnesses-low-dimensional-exponents.md). Write \(w_\pm\) for the least number of terms in a signed base expansion.

## Equality at the square threshold

Let \(F=G^2 H\) be a characteristic-zero Laurent polynomial of affine support rank \(r\), with \(G\) a nonunit. Suppose \(F\) has exactly \(3r\) terms and its coefficients are signed powers of an integer base \(b\). In a separated signed exponential row this is also the number of original terms, so each character coefficient is a singleton. If \(s=\dim\operatorname{Newt}(G)\), the proof of the Newton bound gave
\[
    \#\operatorname{supp}(F)\ge (r-s+1)(s+1)(s+2)/2.
\]
Equality at \(3r\) is possible only for \(s=1\) or \(s=r=2\).

- For \(s=1\), there are exactly \(r\) parallel one-dimensional fibers, each with three terms and each divisible by \(G^2\) after clearing a unit. The rank-one trinomial calculation forces each fiber to be a Laurent unit times a binomial square and requires \(4=b^j\) with positive integer \(j\), so \(b=2\) or \(4\).
- For \(s=r=2\), the Newton polygons are triangles with corresponding exposed edges. The support consists of the three vertices and exactly one interior point on each edge. Each edge polynomial is a repeated trinomial, forcing \(b=2\) or \(4\) as well as the edge midpoint exponents and coefficient relation. In fact \(b=4\) is impossible in this triangle case: write the vertex coefficient magnitudes \(4^{E_i}\), then each edge requires \(2E_{\rm mid}=E_i+E_j+1\), which forces opposite parity at all three endpoint pairs. For \(b=2\), the exponent midpoint relations put the three vertex differences in twice the Laurent lattice. After a monomial factor and monomial substitution, the six-term polynomial is a quadratic on \(1,U,V\), with its three diagonal coefficients of equal sign and each mixed coefficient equal, up to sign, to twice the associated geometric mean. The edge magnitude relations give rational powers of 2 as the geometric means and as square roots after normalizing by the first vertex coefficient. The three mixed signs must have product \(+1\) after this normalization: otherwise the resulting symmetric \(3\times3\) coefficient matrix has determinant \(-4\) after scaling, so the conic is nonsingular and has no repeated factor. Full-rank monomial pullback preserves multiplicities. The compatible signs therefore make the polynomial a Laurent unit times the square of a trinomial.

In the segment case applied with \(G\) the entire lifted divisor, every irreducible factor of that divisor of positive multiplicity divides every fiber's binomial after passing to the coefficient field. At the actual specialization this means the integer divisor \(D\), coprime to \(b\), divides every evaluated binomial after clearing powers of \(b\). For this precise integral statement, work for each \(p\mid D\) in \(\mathbb Z_{(p)}[\mathbf T^{\pm1}]\). The singleton coefficients are all \(p\)-units, so \(p\) cannot divide the lifted divisor as a Laurent scalar. Every nonconstant irreducible of that divisor is prime after localizing to the rational Laurent ring, and formally divides each binomial with at least the same multiplicity (square divisibility of each fiber). The binomials have coefficients in \(\mathbb Z[1/b]\) after the stated vertex normalization, and the Laurent factor divisibilities descend in the UFD by localization away from \(p\). Evaluation preserves the inequalities of positive valuations, proving the common arithmetic divisor condition. In particular for \(b=2,4\) the evaluated binomials have the form \(1\pm 2^j\) up to powers of 2, with \(j\) half the corresponding absolute difference of the evaluated endpoint exponents in powers of 2.

A consequence when there are \(t=3r\) original terms and \(b\ne2,4\): in comparable distinct-exponent boxes \(n_i\ge X^\theta\), the sparse square-divisor count from the preceding note improves to \(O(X^{r-1+\eta})\) for every \(\eta>0\) with sufficiently small digit-format constant \(\kappa\). If formal rank \(r\) occurred with a repeated divisor, equality at \(3r\) would apply. The high-rank Laurent-unit alternative is excluded by the low-digit mask bound for the actual cofactor. This argument applies equally to a composite \(D>1\) coprime to the base.

## Four positive terms: no formal cube

For four distinct rank-one terms with signed power-of-2 coefficients and a nonzero triple root, strip off a Laurent monomial and divide the exponent gaps by their gcd; the exponents are \(0<a<b<c\) with \(\gcd(a,b,c)=1\). Vandermonde orthogonality for the first three powers of the exponents shows the coefficient values at the root have alternating signs and rational ratios: its one-dimensional kernel is spanned by \(1/\prod_{i\ne j}(a_j-a_i)\). The root itself is rational by Bézout applied to its \(a,b,c\) powers. The rational-root theorem gives root \(\pm 2^\lambda\) for integer \(\lambda\). The four magnitudes are thus powers of 2, two entering with positive and two with negative sign. A sum of two powers of 2 determines the unordered pair uniquely, including the case of equal powers. Matching adjacent magnitudes is inconsistent with the first moment since the exponents strictly increase. Hence the endpoint magnitudes equal \(K\) and the inner magnitudes equal \(L\). The first two moment equations give
\[
              (b-a)L=cK,\qquad (b^2-a^2)L=c^2 K .
\]
It follows \(c=a+b\) and \(L/K=2^j\) with \(j\ge1\). The gcd normalization then gives \(a=2^j-1,\ b=2^j+1,\ c=2^{j+1}\). Up to an overall Laurent unit and a signed dyadic scaling of the parameter, the exact shape is
\[
                   1-2^j Z^{2^j-1}+2^j Z^{2^j+1}-Z^{2^{j+1}}.
\]
In particular this cannot arise with all coefficients positive: a positive root gives no cancellations, and a negative root gives signs \(+,-,-,+\), not alternating, since both inner exponents are odd and the last is even.

Thus a positive sum of four distinct powers of 2 has no formal triple root on any Laurent lift: rank at least two is impossible by the Newton term bound, rank one with four surviving terms is covered above, and rank one with at most three surviving terms is covered by the univariate Vandermonde multiplicity bound. Rank zero has a nonzero constant. The comparisons are of **formal** factor multiplicities; a purely scalar factor outside the base could still appear from grouping.

## Five positive terms: no formal fourth power

The same rational-root and Vandermonde argument at a nonzero quadruple root of five distinct positive dyadic singleton terms requires a negative dyadic root. In primitive exponent order, positive coefficient values occur at three even exponents, negative values at two odd exponents. The magnitudes are powers of 2. Equal sums of three and two powers require two equal powers on the three-term side; after carrying them, the resulting unordered pair is the unique two-term representation of the same sum. Thus the positive magnitudes are \(\{K,K,L\}\) at even exponents \(u,v,s\), and negative magnitudes \(\{2K,L\}\) at odd exponents \(x,y\), in the indicated assignment. The first moment gives
\[
               u+v-2x+(L/K)(s-y)=0.
\]
Since \(u,v,s\) are even, \(x,y\) are odd and \(L/K\) is a power of 2, its exponent is positive. The second moment reduced modulo 4 forces that exponent to be exactly one. The moments through degree three now say the multisets \(\{u,v,s,s\}\) and \(\{x,x,y,y\}\) have the same first three power sums. Their monic quartic polynomials therefore differ by a constant. The first has zero derivative at \(s\), so the derivative of \((T-x)^2(T-y)^2\) vanishes there. Distinct support exponents give \(s=(x+y)/2\). Center at \(s\) and put \(h=(y-x)/2\ne0\). The second quartic is \((T^2-h^2)^2\), while the first has zero constant term and hence is \(T^2(T^2-2h^2)\). Its other two roots cannot be integers, contradiction.

Hence no formal Laurent fourth-power divisor occurs for a positive sum of five distinct powers of 2: the lower-rank and collision caveats are the same as for four terms (four or fewer terms have nonzero-root multiplicity at most three).

## Actual digit conclusion

Let \(V=1+\sum_{i=1}^{t-1}2^{n_i}\) with the \(n_i\) distinct positive integers, and \(t=4\) or \(5\). For every odd integer \(D>1\) with \(D^{t-1}\mid V\),
\[
             w_\pm(D)+w_\pm(V/D^{t-1})\gg_t \log(2+\min_i n_i).
\]
Indeed the elementary anchors have exponent sizes \(E\le\exp(O_t(w+1))\) for combined signed weight \(w\). The formal equations in the two cases above allow no \((t-1)\)-fold nonunit Laurent factor in characteristic zero. The lifted divisor is therefore a Laurent unit and its actual specialization implies \(D^{t-1}\) divides every grouped coefficient numerator after clearing powers of 2. At least one grouped numerator is nonzero and each has magnitude \(O_t(2^{2E})\), so \(\log D\ll_t E+1\). Meanwhile the low mask \(V\equiv1\bmod2^{\min_i n_i}\) bounds each gap in the quotient's signed expansion by \(O_t(1+\log D)\): a nonzero prefix difference \(D^{t-1}Q_{\le j}-1\) is divisible by the power of two at the next occupied position (or the mask endpoint) and has magnitude \(O_t(D^{t-1}2^j)\). Thus \(\min_i n_i\ll_t w(1+\log D)\ll_t\exp(O_t(w+1))\). This absorbs the nonprimitive scalar case without assuming any extra condition at the odd primes dividing \(D\). It does not rule out arbitrary cube-containing or fourth-power-containing values.
