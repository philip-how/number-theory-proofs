# Resultant bounds for actual factorial squares with restricted Wilson defects

*AI-assisted proof note. The result does not assume that the square owners are close to a rational multiple of the prime. It restricts their Wilson defects instead.*

Let \(c\ne0\) be fixed and \(Q\in\mathbb Z[T]\) a fixed polynomial. For \(X\ge2\), take any finite set \(\mathcal P\) of \(M\) primes \(p\ge P_0\ge X\), \(p\nmid c\). At each prime choose an arbitrary center \(b_p\in\mathbb F_p\) and an arbitrary integer interval \(I_p\) of length at most \(L\), taken modulo \(p\). For an actual pair \(X\le n<2X\), \(n<p\), \(p^2\mid n!+c\), write \(H_n=\sum_{j\le n}1/j\bmod p\), \(W_p=((p-1)!+1)/p\bmod p\). Count only pairs with
\[
                         W_p-H_n\in Q(n)+b_p+I_p .
\]
For integers \(D\) with \(\max(2,1+\deg Q)\le D\le X\), their count is at most
\[
 O_Q\!\left(
 M(1+X/D)+\frac{(2L+1)[D^3\log(2D)+D^2\log(2L+2)]}{\log P_0}
             \right).
\]
For a linear prime band \(p\asymp X\), and \(L\le X^{O(1)}\), optimizing \(D\) gives \(O_Q(M+(MX)^{3/4}(L+1)^{1/4})\) when that choice is in range (with the constant also depending on the degree bound in \(L\le X^{O(1)}\)). For example \(L=0\) gives \(O_Q(X^{3/2}/(\log X)^{3/4})\) incidences there. This improves a multiplicity bound in the stated defect region, but is not density zero among exponent rows for the full prime band.

## A nonzero integer resultant for every allowed gap

Write \(P_h(T)=\prod_{j=1}^h(T+j)\) and \(F_h=P_h-1\). If two selected rows are \(n,n+h\) at the same prime, dividing their factorial congruences gives \(F_h(n)\equiv0\bmod p^2\). Their harmonic difference gives
\[
            P_h'(n)+Q(n+h)-Q(n)+e\equiv0\bmod p,\qquad |e|\le L,
\]
since \(P_h'/P_h=\sum_{j=1}^h(T+j)^{-1}\) and \(P_h(n)\equiv1\bmod p\).

For every \(h\ge1\), \(F_h\) is irreducible over \(\mathbb Q\). In fact, if it has a nonconstant factor \(A\in\mathbb Z[T]\) of degree at most \(h/2\), monic up to sign, then \(A(-j)=\pm1\) for each \(1\le j\le h\), because \(F_h(-j)=-1\). Thus \(A^2-1\) has \(h\) roots. It either has degree less than \(h\), impossible, or equals the monic polynomial \(P_h\). In that case \(A\) would divide \(F_h=A^2-2\), also impossible. For \(h\ge\max(2,\deg Q+1)\), the second polynomial
\[
                    G_{h,e}=P_h'+Q(T+h)-Q(T)+e
\]
has degree \(h-1\) and leading coefficient \(h\), so \(R_{h,e}=\operatorname{Res}(F_h,G_{h,e})\) is nonzero.

Every complex root \(z\) of \(F_h\) satisfies \(|z|\le h+1\); beyond that radius all \(|z+j|>1\). Hence \(|P_h'(z)|\le h(2h+1)^{h-1}\), and the fixed \(Q\) gives a polynomial bound for its translated difference at \(z\). From the monic resultant product,
\[
                  \log|R_{h,e}|\le h^2\log h+O_Q(h^2+h\log(2+|e|)).
\]
The number of distinct common roots modulo \(p\) is at most \(v_p(R_{h,e})\). Indeed the modular image of the Sylvester map vanishes at every common root. Evaluation at these distinct points gives independent linear conditions by Vandermonde; the modular matrix nullity is at least the number of roots, so its determinant has at least that valuation.

## Summing and the exact-critical gap

Partition selected rows at each \(p\) by residue class modulo \(g=\max(2,\deg Q+1)\), and order each class. The terminal points cost at most \(g\) per prime, and consecutive gaps \(>D\) cost \(O_Q(X/D)\) per prime. Each remaining gap \((h,e)\) charges one common root modulo \(p\), and distinct starts are distinct modulo \(p\) because \(n<p\). Sum the charges over \(p\ge P_0\) using the logarithmic resultant bound, then over \(h\le D\) and \(|e|\le L\). This yields the displayed count. Balancing the two terms that depend on \(D\) gives the linear-band bound.

Also, any two selected contacts with \(h\ge g\) and \(|e|\le(\log p)^A\) for fixed \(A\) must have
\[
                      h\ge(\sqrt2-o(1))\sqrt{\log p/\log\log p}.
\]
This follows from \(\log p\le\log|R_{h,e}|\) and the leading coefficient 1 in \(h^2\log h\). The exclusion of finitely many gaps \(h<g\) is relevant for general \(Q\).

For **exactly equal defects** (\(Q\) constant, \(L=0\)), the gap constant improves to \(2-o(1)\). This case uses \(p^2\mid F_h(n)\), not only the tame root. Factor \(F_h\) over \(\mathbb Z_p\) into the Hensel factors for its distinct residue roots and a coprime remainder. The factor at the shared root \(n\bmod p\) has multiplicity \(r\ge2\) after reduction and value divisible by \(p^2\) at \(n\). When \(r=2\), translate by \(n\): the quadratic has linear coefficient divisible by \(p\) and constant coefficient divisible by \(p^2\), so its discriminant is divisible by \(p^2\). When \(r\ge3\), the reduction alone gives discriminant valuation at least \(r-1\ge2\) by the same Sylvester nullity argument with the derivative. Resultants between distinct Hensel factors are units. Thus each residue root from an actual start charges at least 2 to \(v_p(\operatorname{Disc}F_h)\), giving \(2\log p\le h^2\log h+O(h^2)\). Gap 1 is impossible directly, since \(P_1(n)=n+1<p\) for two such starts. At very large \(p\) one also has the direct gap bound from \(p^2\le |P_h(n)-1|\ll(2X)^h\).

## Reflected contacts

At an exactly reflected pair \(m=p-1-n>n\), the gap \(h=m-n\) is even. Centering every pair of factors at \(p/2\), using \(j(p-j)\equiv-(j-p/2)^2\bmod p^2\), gives the exact residue
\[
      P_h(n)\equiv(-1)^{h/2}\big[(h-1)!!\big]^2/2^h \pmod{p^2}.
\]
For compatible \(\pm1\) shifts on both rows this requires \(p^2\) to divide the fixed integer \([(h-1)!!]^2\pm 2^h\) with the appropriate sign. It is nonzero by parity. Thus in a linear prime band, pairs with \(h\le H\) cost \(O(H^2\log(2H)/\log X)\) by summing this integer supply of prime squares. This is \(o(X)\) for \(H=o(\sqrt X)\).

For nonexact reflection \(m=p-1-n+d\), \(d\ne0\), true tame contacts with fixed shifts give a short-product polynomial in \(n\) of degree \(|d|\) equal to a nonzero constant, by Wilson at the exact mirror and then transfer by \(d\). There are at most \(2|d|\) starts for each \(p,d\) (allowing both parity signs); hence \(1\le |d|\le D\) costs \(O(D^2X/\log X)\) in a linear band. When additionally the two defects are equal, \(h=m-n\ge|d|\), the symmetric inverse summands cancel and the remaining necessary congruence is
\[
                  \sum_{j=1}^{|d|}\frac1{h-|d|-1+2j}\equiv0\bmod p .
\]
This is impossible for \(|d|=1,2\), and for fixed \(|d|\ge3\) impossible at \(h=o(p^{1/(|d|-1)})\), by the nonzero positive integer numerator after clearing the displayed denominators. These statements and the resultant bound do not control isolated owners with arbitrary defects.
