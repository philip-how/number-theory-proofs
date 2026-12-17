# An exact local index amplifier for actual \(2^n+3\) prime powers

*AI-assisted proof note. This is an algebraic reformulation, not a square-divisor exclusion.* It treats every prime \(p>\max(n,3)\), ordinary or not. At depth two a single actual square supplies a large local order index, rather than supplying a second exponent row.

Fix \(1\le m\le n\), write \(A=2^n+3\), and take
\[
 F_{n,m}(T)=T^n+3\sum_{j=0}^{m-1}\binom n j((T-2)/2)^j\ \in \mathbb Z[1/2][T].
\]
This is monic. If \(3\nmid\binom{n-1}{m-1}\), it is Eisenstein at 3; the constant term is \(3(-1)^{m-1}\binom{n-1}{m-1}\), by the alternating partial binomial sum. In particular \(m=n\) always qualifies. Without irreducibility the local assertions apply to the product of the corresponding separable number fields. The polynomial is separable by the derivative identity below.

For \(p>\max(n,3)\), \(k=v_p(A)>0\), put \(g=(m,k)\). The exponent of \(p\) in the polynomial discriminant is \((m-1)k\). Its exponent in the discriminant of the maximal order of \(\mathbb Q[T]/(F_{n,m})\) is \(m-g\), and the local index exponent is
\[
 \frac{(m-1)(k-1)+g-1}{2}.
\]
Thus at exact valuation \(k=2\), the index gains \(p^{\lfloor m/2\rfloor}\), whereas at \(k=1\) it is prime to \(p\). For \(m=2\), the nontrivial cluster at an exact square is unramified (possibly split); its residue splitting is given by the quadratic character of \(-A/(p^2 2^{n-2}\binom n2)\).

## Exact discriminant

Set \(t=3/2^n\) and \(G(Z)= F_{n,m}(2+2Z)/2^n=(1+Z)^n+t\sum_{j<m}\binom n j Z^j\). Direct cancellation of consecutive binomial coefficients gives
\[
 (1+Z)G'-nG=-t\,n\binom{n-1}{m-1} Z^{m-1}.
\]
In particular \(G\) can't share a root with \(G'\), since neither 0 nor \(-1\) is a root. In the product of derivatives at the roots use \(G(0)=1+t\), \(G(-1)=t(-1)^{m-1}\binom{n-1}{m-1}\). Taking absolute values and scaling the root differences by 2 gives the explicit discriminant in \(\mathbb Z[1/2]\)
\[
 |\operatorname{disc}F_{n,m}|
 =3^{n-1}n^n\binom{n-1}{m-1}^{\,n-1}(1+3/2^n)^{m-1}.
\]
All prefactors except \(A^{m-1}\) are \(p\)-units for \(p>n,3\). Modulo this \(p\), the same differential identity shows all roots outside the \(T=2\) residue cluster are simple: \(Z=-1\) remains excluded and away from \(Z=0\) the derivative is nonzero. The cluster at \(T=2\) has exactly size \(m\), counted with multiplicity, as the degree-\(m\) binomial coefficient is a \(p\)-unit.

## Pure-binomial local change of variable

Write \(W=T-2\). Expanding gives
\[
 F_{n,m}(2+W)=A\,S(W)+W^m Q(W),
 \quad S(0)=1,\quad Q(0)=2^{n-m}\binom n m,
\]
where \(S,Q\in\mathbb Z_p[W]\) and \(Q(0)\) is a unit. For a cluster root \(W\) of positive \(p\)-adic valuation, its equation is
\[
 W^m=\zeta\,U(W),\qquad
 \zeta=-A/Q(0),\qquad U(W)=Q(0)S(W)/Q(W)\in1+W\mathbb Z_p[[W]] .
\]
Since \(m\) is a \(p\)-unit, \(U(W)\) has a unique \(m\)-th root \(V(W)\in1+W\mathbb Z_p[[W]]\), obtained recursively by division by \(m\). The series \(Z=W/V(W)\) has an integral compositional inverse (linear coefficient 1). On positive valuation arguments they converge, identify the cluster equivariantly with the roots of \(Z^m=\zeta\), and preserve the generated local fields (each finite extension of \(\mathbb Q_p\) is closed). Every cluster root has valuation \(k/m\).

Write \(m=g m_0,\ k=g k_0\). Put \(\xi=Z^{m_0}/p^{k_0}\); then \(\xi^g=\zeta/p^k\). The unit polynomial for \(\xi\) has separable reduction since \(p\nmid g\), so its factors give unramified fields with residue degrees adding to \(g\). In each such field \(Z^{m_0}=p^{k_0}\xi\). Choose integers \(u,v\) with \(u k_0+v m_0=1\); \(Z^u p^v\) satisfies the Eisenstein equation \(Y^{m_0}=p\,\xi^u\) and generates the same field over \(\mathbb Q_p(\xi)\) as \(Z\) (invert \(u\bmod m_0\)). Thus each cluster field has ramification index \(m_0\), tame because \(p\nmid m\). The discriminant exponent over \(\mathbb Q_p\) is the residue degree times \(m_0-1\), by the tame different formula. Summing gives \(g(m_0-1)=m-g\). The external factors are étale and add zero. Comparing polynomial and maximal-order discriminants proves the index formula above.

## Scope

This encodes each actual singleton square in the local index of many uniform monic truncated-binomial orders, especially the nontrivial cases \(1<m<n\) (including irreducible choices). It does not yet bound the possible primes: using just the exact polynomial discriminant or global discriminant lower bounds allows index contributions of this size. The case \(m=n\) reduces globally to a pure Kummer equation via the fractional linear change \(W=T/(T-2)\), which gives \(W^n=3/(2^n+3)\); for smaller \(m\), the local pure-binomial reduction is still exact. One would need a genuine new upper restriction on index primes for this sequence of explicit sparse polynomials, not merely its discriminant identity.

The same local proof actually needs only \(p\nmid 6n\binom{n-1}{m-1}\), not \(p>n\): the identity \(m\binom n m=n\binom{n-1}{m-1}\) then guarantees the required two units. In particular at \(m=2\), the single trinomial \(F_{n,2}(T)=T^n+(3n/2)T+3(1-n)\) has local index \(p^{\lfloor v_p(2^n+3)/2\rfloor}\) at every \(p\nmid6n(n-1)\), interpreting the exponent as zero if \(p\nmid 2^n+3\). Thus outside this explicit exceptional set its index is exactly the square root of the largest square divisor of the row. This is an exact arithmetic equivalent of the tail, not a new bound.

The algebraic identity works verbatim for \(b^n+c\) by expanding at \(T=b\) and taking \(t=c/b^n\), with the local version requiring \(p\nmid bcn\binom{n-1}{m-1}\). The +3 version is the intended application.


## Exact sample

For \(n=395\), the actual early square prime \(p=937\) satisfies \(2^{395}+3\equiv434\cdot 937^2\bmod 937^3\); in particular the valuation is exactly two. At \(m=2\), \(Q(0)\equiv904\bmod937\), and \(-434/904\equiv723\bmod937\) is a square, since \(723^{468}\equiv1\bmod937\). The two roots of the cluster therefore split over \(\mathbb Q_{937}\) and the local index is \(937\). At \(m=244\) the same square produces local index \(937^{122}\). This larger polynomial is Eisenstein at 3, since the leading base-3 digit of \(394\) is 1 and Lucas's congruence gives \(3\nmid\binom{394}{243}\). The square witness is the one in the [early-hit census](plus-three-early-square-hits.md); the residues here also follow by direct modular exponentiation.
