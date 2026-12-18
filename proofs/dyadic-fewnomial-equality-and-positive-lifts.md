# Sharp sparse-factor ranks and a positive fewnomial lift obstruction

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

## Any number of positive terms: the maximal multiplicity obstruction

There is a short uniform proof of the positive four- and five-term restrictions, and it handles every fixed \(t\ge4\). Suppose a rank-one polynomial with \(t\) distinct terms and positive coefficients that are powers of 2 has a nonzero root of multiplicity \(t-1\). Shift off the smallest exponent and divide the exponent gcd. The Vandermonde kernel has dimension one and is spanned by rational coefficients with alternating signs in exponent order. Therefore the coefficient values at the root have rational ratios and alternate in sign. As before the primitive root is a rational of the form \(-2^u\) with \(u\in\mathbb Z\), by Bézout and the rational-root theorem. In particular positive coefficient values occur at even exponents and negative ones at odd exponents, with at most \(\lceil t/2\rceil\) values on either side. Normalize magnitudes by their smallest power of 2; they are now nonnegative integral powers of 2, at least one equal to 1.

The root condition says that the signed weighted sum of any rational polynomial in the exponents of degree at most \(d=t-2\) is zero. Apply it to the polynomial
\[
                       P_d(x)=\sum_{j=1}^{d}(-1)^{j-1}2^{j-1}\binom{x}{j}.
\]
For every nonnegative integral \(x\), the full binomial expansion of \((1-(-1)^x)/2\) gives \(P_d(x)\equiv 1_{\{x\ {\rm odd}\}}\bmod 2^d\); the omitted binomial coefficients are integers and their multipliers are divisible by \(2^d\). Thus the total magnitude of the odd-exponent side, and by the constant moment also of the even-exponent side, is a multiple of \(2^d\). Consider the side containing a weight 1. A sum of \(r\) powers of 2 containing a 1 has valuation at most \(r-1\): in the usual carry process that starting leaf can advance by at most one at each merge and there are at most \(r-1\) merges. Here \(r\le\lceil t/2\rceil\), so \(v_2(\text{common total})\le \lceil t/2\rceil-1<t-2=d\), a contradiction. This argument also applies to positive coefficients that are powers of any fixed power-of-two base, since their rational primitive root and normalized coefficient values are still powers of 2.

Hence no formal Laurent \((t-1)\)-fold divisor occurs for \(t\ge4\) positive distinct dyadic terms: formal rank at least two is excluded by the Newton term bound, rank one with \(t\) terms by this parity argument, and rank one after monomial collisions by the univariate Vandermonde multiplicity bound. Rank zero gives only a nonzero constant.

## Actual digit conclusion

Let \(V=1+\sum_{i=1}^{t-1}2^{n_i}\) with the \(n_i\) distinct positive integers and any fixed \(t\ge4\). For every odd integer \(D>1\) with \(D^{t-1}\mid V\),
\[
             w_\pm(D)+w_\pm(V/D^{t-1})\gg_t \log(2+\min_i n_i).
\]
Indeed the elementary anchors have exponent sizes \(E\le\exp(O_t(w+1))\) for combined signed weight \(w\). The formal argument above allows no \((t-1)\)-fold nonunit Laurent factor in characteristic zero. The lifted divisor is therefore a Laurent unit and its actual specialization implies \(D^{t-1}\) divides every grouped coefficient numerator after clearing powers of 2. At least one grouped numerator is nonzero and each has magnitude \(O_t(2^{2E})\), so \(\log D\ll_t E+1\). Meanwhile the low mask \(V\equiv1\bmod2^{\min_i n_i}\) bounds each gap in the quotient's signed expansion by \(O_t(1+\log D)\): a nonzero prefix difference \(D^{t-1}Q_{\le j}-1\) is divisible by the power of two at the next occupied position (or the mask endpoint) and has magnitude \(O_t(D^{t-1}2^j)\). Thus \(\min_i n_i\ll_t w(1+\log D)\ll_t\exp(O_t(w+1))\). This absorbs the nonprimitive scalar case without assuming any extra condition at the odd primes dividing \(D\). It does not rule out arbitrary values containing these repeated prime powers.


## Unsigned digit product: linear in the least gap

There is a stronger unsigned conclusion at \(t=e+1\). Let \(0=E_0<E_1<\cdots<E_e\), \(\Delta=\min_j(E_j-E_{j-1})\), \(V=\sum_{j=0}^e 2^{E_j}\), and let \(D>1\) and \(Q>0\) be integers with \(D^eQ=V\). If \(e\ge3\), then
\[
                         s_2(D)^e s_2(Q)\ge \Delta/(e+2).                 \tag{5}
\]
At depth \(2\), the only exception to this same inequality is the exact square \(Q=1,\ D=1+2^a,\ (E_1,E_2)=(a+1,2a)\). Replacing \(V\) by \(\sum_j B^{E_j}\), the base-\(B\) statement remains true for the product of unsigned digit **sums** \(M=s_B(D)^e s_B(Q)\), except for the exact binomial powers with \((e,B)=(2,2),(2,4),(3,3)\). At fixed base, digit sums and counts of nonzero digits differ by a bounded factor.

To see this, expand all ordinary digits as nonnegative unit-power terms before any carries, giving \(M\) terms. Carry operations send every original leaf at exponent \(k\) to one final bit at \(E_j\ge k\), with at most \(M-1\) exponent increases along its path. The base-\(B\) version groups \(B\) identical terms per carry and the same bound still holds. Assume \(M<\Delta/(e+2)\). Since \(V\equiv1\bmod B\), both \(D,Q\) have positive units digits. Set \(a=\lfloor\log_B D\rfloor\); terms \(0,a,2a,\dots,ea\) all occur in the product expansion. As \(a>0\), its final bit cannot be \(0\), so \(a\ge E_1-M+1>M\). Therefore those \(e+1\) terms reach distinct ordered final bits, and \(j a\in[E_j-M+1,E_j]\). Any positive occupied exponent \(q\) of \(Q\) satisfies \(ea+q\le E_e\) (it also occurs in the product), hence \(q<M\). But \(q\) itself is an input term and would need to be at least \(E_1-M+1>M\). Thus \(Q\) has only its units digit \(q_0\). Every positive digit position of \(D\) is at most \(a\), so lies within \(M-1\) below \(E_1\) and in particular within \(M\) below \(a\).

Write \(D=d_0+D_1\) for its positive units digit and remaining digits. All leaves of the \(j\)-th binomial piece \(q_0\binom ej d_0^{e-j}D_1^j\) have exponents between \(ja-jM\) and \(ja\). These lie strictly above \(E_{j-1}\) when \(j\ge1\) by the gap assumption and at most \(E_j\); the next bit exceeds them by more than \(M-1\). Thus exactly those leaves end at \(E_j\), and their contribution equals \(B^{E_j}\). At \(j=0\) this yields \(q_0d_0^e=1\), so \(Q=d_0=1\). At \(j=e\) it yields \(D_1^e=B^{E_e}\). In base two, \(D_1\) is consequently a power of two and all \(\binom ej\) must be powers of two. For \(e\ge3\), either \(e\) is not a power of two or \(e(e-1)/2\) has a nontrivial odd factor, impossible. Depth \(2\) gives the displayed exact square.

More generally \(e\) and \(e(e-1)/2\) must both be *rational* \(B\)-powers. For \(e\ge4\) the latter contains a prime not dividing \(e\), impossible. For \(e=2\), necessarily \(B=2^h,D_1=2^u\), and \(h\mid u+1\) and \(h\mid2u\) imply \(h=1\) or \(2\). For \(e=3\), necessarily \(B=3^h,D_1=3^u\), and \(h\mid u+1,2u+1,3u\) implies \(h=1\). All exceptional cases are the resulting exact binomial-power expansions; no statement on signed weights follows from this carry argument.
