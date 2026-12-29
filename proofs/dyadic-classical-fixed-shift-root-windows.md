# Classical fixed-shift square-divisor gaps at every rational height in a dyadic row

AI-assisted partial theorem. The [wider root gap theorem for moving smooth integers](smooth-shifted-integer-wide-root-factor-gaps.md) used the named effective Subspace Theorem and quantitative moving-coefficient curve parametrization. Here the fixed-base, fixed-shift, fixed-scale specialization admits a **wholly classical** proof: both Subspace applications have fixed algebraic forms and fixed places, and the curve is one fixed curve. No named effective theorem, abc, or prime-distribution hypothesis is used. This excludes actual repeated divisors in specified root windows, not arbitrary square owners or fixed-shift squarefree infinitude.

Fix a nonzero integer \(c\), an integer \(e\ge2\), a fixed rational exponent \(s=a/d\) with positive integers \(a,d\) and \(0<a/d<1/e\), and a fixed positive real algebraic scale \(\lambda\). Then for any fixed \(\epsilon>0\), all sufficiently large \(n\) have **no** positive integer \(p\) satisfying
\[
 p^e\mid 2^n+c,\qquad
             |p-\lambda(2^n)^s|\le (2^n)^{e s^2-\epsilon}.    \tag{1}
\]
(In particular, no primality assumption on \(p\).) For the square-owner middle height \(e=2,\ s=1/4,\lambda=1\), this gives the wholly classical exclusion
\[
 p^2\mid 2^n+3\quad\Longrightarrow\quad
                   |p-2^{n/4}|>2^{(1/8-\epsilon)n}
\]
eventually in every residue class of \(n\), not just those where the center is an integer. The threshold may be ineffective. We use the [classical p-adic Subspace Theorem](https://doi.org/10.1515/crll.1976.288.86) for rational vectors (e.g. [Evertse's integral-vector formulation, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)).

## 1. First fixed-coefficient Subspace step

Suppose (1) holds infinitely often. Fix \(n=d m+r\), \(0\le r<d\), along a subsequence, \(U=2^m\), \(C=2^r\), \(\alpha=C^{1/d}\), and put \(b=d-ea>0\). Write \(F(Z)=C Z^d+c\), \(q=F(U)/p^e>0\), and
\[
 p=\lambda\alpha^a U^a(1+y),\quad
 w=c/(CU^d),\quad
 |y|\ll U^{-\vartheta},\quad \vartheta=ab/d+d\epsilon.
\]
The last exponent follows by dividing the width in (1) by the center. For any nonnegative integers \(i,v\),
\[
 p^i q^v=U^{ai+bv}\alpha^{ai+bv}\lambda^{i-ev}
              (1+y)^{i-ev}(1+w)^v .
\]
For each nonnegative integer \(k\) choose \((i,v)=(k,0)\), and for each negative \(k\) choose \(v=\lceil-k/e\rceil\), \(i=k+ev\). These are nonnegative pairs, with distinctly indexed \(k=i-ev\). Give them weights \(w_k=ai+bv\). Choose a large fixed integer \(J\) and retain the pairs \(w_k\le J\), totaling \(m_0\) pairs of total weight \(S\). Then
\[
 m_0=(1/a+e/b)J+O_{a,b,e}(1),\qquad
 S=\tfrac12(1/a+e/b)J^2+O_{a,b,e}(J).
\]
This follows by summing the weights \(ak\) for nonnegative \(k\), and \((b/e)|k|+O_{a,b,e}(1)\) for negative \(k\). Since \(\vartheta>ab/d=(1/a+e/b)^{-1}\), \(J\) can be fixed so that
\[
                    \vartheta\,m_0(m_0-1)/2>S .              \tag{2}
\]

Take a further large fixed integer \(H\). Use the rational integer vector of coordinates
\[
       X_{k,l}=p^i q^v U^{J+H-l-w_k},\qquad 0\le l\le H .
\]
The exponents are nonnegative. At the place 2 use coordinate forms, whose absolute-value product contributes at most the reciprocal \(U\)-powers in these coordinates. At infinity first apply, separately for each \(k\), a triangular transformation of the levels: let \(t_j\) be the coefficients through degree \(H-l\) of the fixed rational power series \((1+(c/C)Z^d)^{-v}\) at zero. The combination \(\sum_{j=0}^{H-l}t_j X_{k,l+j}\), with \(t_0=1\), is
\[
 U^{J+H-l}\alpha^{w_k}\lambda^k (1+y)^k
                    (1+O(U^{-(H-l+1)})).
\]
Divide by the displayed nonzero algebraic constants \(\alpha^{w_k}\lambda^k\). For each level, mix the \(m_0\) resulting expressions to cancel successive Taylor coefficients in \(y\), obtaining orders \(h=0,\ldots,m_0-1\). This change is invertible because the evaluation matrix \((\binom{k}{h})\) at distinct integers \(k\) is invertible (these polynomials have all distinct degrees and nonzero leading coefficients). Hence the infinite forms are independent and, crucially here, **fixed algebraic forms**, with absolute bounds
\[
 O\!\left(U^{J+H-l}(U^{-\vartheta h}+U^{-(H-l+1)})\right).
\]
The entire product of these infinite forms and the 2-adic coordinate forms, at each level, has residual cost at most the weight sum \(S\), because the finite \(U\)-powers cancel the infinite baseline \(m_0(J+H-l)\) except for \(S\). At every level with \(H-l+1\ge\vartheta(m_0-1)\), the Taylor savings sum to \(\vartheta m_0(m_0-1)/2>S\) by (2). Only a bounded number of levels fail this, with cost at most \(S\) each. Taking \(H\) sufficiently large, the full product is \(O(U^{-\delta})\) for fixed \(\delta>0\). The integer vector norm is bounded by a fixed power of \(U\), and some coordinates (\(k=0\)) are pure powers of \(U\). Thus the classical Subspace Theorem applies; if a primitive vector is required, division by its integer coordinate gcd \(g\) divides the product by \(g^D |g|_2^D\ge1\), with \(D\) the number of coordinates, and cannot increase the norm. Scaling back preserves rational subspaces.

One proper rational linear subspace consequently contains the vectors on an infinite subsequence. It gives a **fixed**, nonzero rational relation on the coordinates. Substitute \(q=F(U)/p^e\), so for each \(k\), a coordinate becomes \(p^k F(U)^v U^{J+H-l-w_k}\). Clearing negative powers of \(p\) yields a nonzero fixed rational polynomial relation \(G(p,U)=0\). Indeed distinct \(k\)'s have distinct powers of \(p\); for each fixed \(k\) the residual polynomial in \(U\) is a common factor \(F(U)^v U^{J-w_k}\) times a fixed linear combination of distinct powers \(U^{H-l}\), which cannot vanish identically unless all its coefficients vanish.

## 2. Classical fixed-curve Puiseux specialization and contradiction

An irreducible factor of the fixed polynomial \(G\) vanishes on infinitely many of the points. It cannot depend on \(U\) alone, so after setting \(z=1/U\) and \(w_1=p/U^a\) and clearing powers of \(z\) it gives a fixed algebraic curve with a branch at \(z=0\), bounded because \(w_1\to\lambda\alpha^a\). By the classical convergent Newton–Puiseux expansion of an algebraic function at a point, its finitely many branches are convergent Laurent series in \(z^{1/l_0}\) for some fixed positive integer \(l_0\), with algebraic coefficients. Along an infinite subsequence choose one branch; boundedness at zero eliminates negative powers. Thus
\[
 w_1=\sum_{i\ge0}A_i U^{-i/l_0}
\]
with fixed algebraic \(A_i\), \(A_0=\lambda\alpha^a\). This is only the classical fixed polynomial theorem, not its moving-coefficient height version. Truncate through \(i=a l_0\), giving
\[
 p=\sum_{i=0}^{a l_0} A_i U^{a-i/l_0}+O(U^{-1/l_0}).
\]
As \(U=2^m\), fix \(m\bmod l_0\) on an infinite subsequence, so \(U=R_0 V^{l_0}\) with fixed dyadic integer \(R_0\), and \(V\) an increasing dyadic integer power. Consequently
\[
 p=\sum_{i=0}^{a l_0} B_i V^{a l_0-i}+O(V^{-1})
\]
with fixed algebraic \(B_i\). Apply the classical 2-adic Subspace Theorem again to the primitive integer vector \((p,V^{a l_0},V^{a l_0-1},\ldots,1)\). The infinite forms are the approximation residual and all monomial coordinates, which are independent; at 2 use coordinate forms. The product of the monomial coordinates cancels their 2-adic product, leaving at most the residual \(O(V^{-1})\), while the vector norm is a fixed power of \(V\). A fixed rational relation holds on an infinite subsequence. Its coefficient on \(p\) cannot vanish, as otherwise a fixed nonzero polynomial in \(V\) would vanish infinitely often. Therefore
\[
                         p=P(V)
\]
for a fixed rational polynomial \(P\), of degree exactly \(a l_0\) because \(p\asymp U^a\).

Clear the fixed rational denominators to obtain an integral polynomial \(P_1\) with \(P_1(V)=D_0 p\) for a fixed positive integer \(D_0\). The actual target is
\[
                    G_1(V)=C R_0^d V^{d l_0}+c .
\]
The polynomial \(G_1\) is squarefree over \(\mathbb Q\), since \(c\ne0\) and its derivative has only zero as a root. Hence the common factor of \(P_1^e\) and \(G_1\) has degree at most \(\deg P_1=a l_0\). Write \(G_1=H_1 H_2\) with \(H_1,H_2\in\mathbb Z[Z]\), \(H_1\) of degree at most \(a l_0\) collecting the common factors, with content absorbed into a fixed multiplier. Then \(P_1^e,H_2\) are coprime over \(\mathbb Q\). The integer resultant bounds the gcd of their integer values by a fixed constant (use the polynomial Bezout identity with integer coefficients and nonzero constant). Therefore
\[
 \gcd(|P_1(V)|^e,|G_1(V)|)
       \ll |H_1(V)|\ll V^{a l_0}.
\]
But \(p^e\) divides this gcd by the actual equation, and \(p^e\asymp V^{e a l_0}\), a contradiction since \(e\ge2\). This completes the classical fixed-shift proof of (1).

The weighted monomial and Puiseux strategy is the specialization of the previously named effective moving-coefficient root-gap theorem to a genuinely fixed setting. In particular no inference about moving coefficient heights or an adjustable scale \(\lambda\) is made here; those would require the separate effective input. The result leaves almost all possible divisor heights outside its prescribed short root windows.


## 3. Elementary \(3/7\) gap at the integral fourth-root center of +3

For the special shift \(2^n+3\), \(n=4q\), an explicit elementary bound is also possible without either Subspace Theorem or Puiseux expansion. Write \(M=2^q\). For some absolute sufficiently small constant \(c_0>0\), every actual prime-square owner \(p^2\mid M^4+3\) with sufficiently large \(p\) has
\[
                         |p-M|>c_0 p^{3/7}.                 \tag{3}
\]
This is weaker asymptotically than the preceding classical \(1/2-\epsilon\) root-window exponent, but is an effective algebraic gap derived directly from the actual congruence at the integral center.

To prove it suppose \(p=M+k\), \(K_0=|k|\le c_0p^{3/7}\). The congruence modulo \(p^2\) gives \(k^4+3-4pk^3\equiv0\bmod p^2\), hence the integer
\[
 j_0=\frac{4pk^3-k^4-3}{p^2}
\]
obeys \(j_0 p^2-4k^3p+k^4+3=0\). Bounded \(k\) is impossible for large \(p\), since \(p\mid k^4+3\), a positive bounded integer. Also \(j_0\ne0\) for large \(p\) in this range: \(4pk^3=k^4+3>0\) would force \(k>0\) and \(p=(k+3/k^3)/4\), contrary to \(k=o(p)\). For the proposed range \(|j_0|\ll K_0^3/p\), so \(|j_0|\le c_1 K_0^{2/3}\) with sufficiently small absolute \(c_1\) when \(c_0\) is small. The exact discriminant identity is
\[
 D_1=(2j_0p-4k^3)^2=16K_0^6-4j_0(K_0^4+3),
\]
a nonnegative integer square. Compare its positive square root with the rational
\[
 A_1=4K_0^3-\frac{j_0K_0}{2}-\frac{j_0^2}{32K_0}.
\]
This number is positive for large \(K_0\), and direct expansion gives
\[
 A_1^2-D_1=\frac{j_0^3}{32}+12j_0+\frac{j_0^4}{1024K_0^2}.
\]
This is nonzero: upon factoring out \(j_0\ne0\), the remaining factor is \(j_0^2/32+12+j_0^3/(1024K_0^2)>0\) because \(|j_0|\le c_1K_0^{2/3}\) with small \(c_1\). On the other hand \(A_1+\sqrt{D_1}\gg K_0^3\), so
\[
 |A_1-\sqrt{D_1}|
    \ll \frac{|j_0|^3+|j_0|+j_0^4/K_0^2}{K_0^3}
    < \frac1{32K_0}
\]
for sufficiently small \(c_1\) and then large \(K_0\). But the denominator of \(A_1\) divides \(32K_0\), whereas \(\sqrt{D_1}\) is an integer, making their nonzero difference at least \(1/(32K_0)\). Contradiction, proving (3). This is a pointwise structured middle-scale gap; it does not control arbitrary divisors in a fixed-ratio middle-height band.
