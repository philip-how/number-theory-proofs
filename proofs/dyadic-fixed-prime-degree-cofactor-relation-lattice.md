# Sharp actual cofactor relation lattices in fixed odd prime degree

AI-assisted unconditional partial theorem, 29 December 2026. This extends the [sharp cubic cofactor dual-lattice calculation](dyadic-plus3-cubic-cofactor-homogeneous-profile.md) to every fixed odd prime degree for which the indicated radical has full degree. An elementary selected-residue geometry-of-numbers construction replaces class-principal generators and unit balancing. It identifies the exact scales and number of small coefficient relations at an actual square owner; in particular it explains why merely finding short relations is not a contradiction. No generic owner exclusion or fixed-shift squarefree-infinitude theorem is asserted.

## 1. Actual selected component and elementary balanced cofactor

Fix an odd prime integer \(d\), a nonzero integer shift \(c\), and a residue \(r\in\{0,\ldots,d-1\}\). Write
\[
 n=dk+r,\quad X=2^{k+r},\quad B=c\,2^{(d-1)r},
 \qquad \beta^d=B,\quad E=\mathbb Q(\beta),
\]
using the real root. Assume \(B\) is not a rational \(d\)-th power, so \(Z^d-B\) is irreducible over \(\mathbb Q\) and \([E:\mathbb Q]=d\). This is the usual irreducibility criterion for a binomial of odd prime degree. Then \(\alpha=X+\beta\) has norm
\[
 N_E(\alpha)=X^d+B=2^{(d-1)r}(2^n+c).
\]
All constants below may depend on the fixed \(d,B\); there is no uniform growing-degree assertion. Let \(I=[\mathcal O_E:\mathbb Z[\beta]]\), a fixed positive integer.

Take an actual odd prime \(p\) with \(p^2\mid2^n+c\), outside the fixed support of \(2dBI\), and sufficiently large in terms of \(d,B\). The polynomial \(Z^d-B\) is separable modulo \(p\); it has the selected simple root \(t=-X\bmod p^2\). Its local algebra modulo \(p^2\) decomposes into the selected linear component \(\mathbb Z/p^2\) and unselected unramified factors of total degree \(d-1\). More explicitly each coprime irreducible factor modulo \(p\) Hensel lifts modulo \(p^2\), and the selected factor is \(Z-t\). The prime above the linear factor is denoted \(P\).

In \(\mathbb Z^d\) consider the integer coefficient vectors of polynomials \(\gamma=\sum_{j=0}^{d-1} C_j\beta^j\) that vanish in every unselected factor modulo \(p^2\). This is a full sublattice of index \(p^{2(d-1)}\), because the whole coefficient algebra modulo \(p^2\) has \(p^{2d}\) elements and the selected factor has \(p^2\). Minkowski's convex body theorem, applied to the coefficient cube of radius \(2p^{2-2/d}\), supplies a nonzero \(\gamma\) of this kind with
\[
              \max_j |C_j|\ll_{d,B}p^{2-2/d}.
\]
Its rational integer norm has absolute value divisible by \(p^{2(d-1)}\): \(p\) is unramified, and all unselected primes of total residue degree \(d-1\) have valuation at least two. The upper bound from the fixed field embeddings is \(|N_E\gamma|\ll_{d,B}p^{2d-2}\). Put
\[
       A=|N_E\gamma|/p^{2(d-1)}\in\mathbb Z_{>0}.
\]
Thus \(1\le A\ll_{d,B}1\). For sufficiently large \(p\), this bound ensures \(p\nmid A\); therefore the norm divisibility accounts for exactly the valuations two at all unselected primes and zero at the selected prime. Each embedding of \(\gamma\) has magnitude \(\asymp_{d,B}p^{2-2/d}\): the coefficient bound gives the uniform upper bound, and the norm lower bound gives the lower bound on each factor of their product.

Define
\[
           \rho=A p^2/\gamma,\qquad
           \delta=\alpha\gamma/p^2 .
\]
Both are integral. For \(\rho\), its valuation at \(P\) is two and at other primes over \(p\) is zero. At a prime over a rational \(q\ne p\), the rational integer \(A\) clears every negative valuation of \(1/\gamma\), since \(v_q(A)=v_q(N_E\gamma)\) is a sum of the nonnegative local valuations of \(\gamma\), weighted by residue degrees. Multiplication by a rational \(q\) multiplies its valuation by the ramification index, so it suffices. Hence \(\rho\in\mathcal O_E\), with all embedding magnitudes \(\asymp_{d,B}p^{2/d}\). For \(\delta\), the product \(\alpha\gamma\) is zero in the whole coefficient algebra modulo \(p^2\): \(\alpha\) kills the selected component, while \(\gamma\) kills the others. In particular \(\delta\in\mathbb Z[\beta]\) itself, and this is an exactly integral cofactor with
\[
          \rho\delta=A\alpha,\qquad
          |N_E\delta|=A\,|N_E\alpha|/p^2 .
\]
The norm may include the bounded extra integer \(A\); no assumption about its squarefreeness is made. This construction does not require the selected prime ideal to be principal.

Let \(\mathbf C=(C_0,\ldots,C_{d-1})\) and let \(\mathbf U\in\mathbb Z^d\) be the coefficient vector of \(\delta\). Write \(S\) for the fixed integer matrix of multiplication by \(\beta\) on the power basis. Then the exact actual identities and size bounds are
\[
 \mathbf U=(X\mathbf C+S\mathbf C)/p^2,\qquad
 \|\mathbf C\|\asymp_{d,B}p^{2-2/d},\quad
 \|\mathbf U\|\asymp_{d,B}X p^{-2/d}.                        \tag{1}
\]
Here and below norms of coefficient vectors are Euclidean. The last bound follows either from the fixed-basis norm equivalence and all embeddings of \(\delta\), or from the first identity once \(X\) is large.

## 2. Full-depth short-direction obstruction and its optimal scale

In the coefficient algebra modulo \(p^2\), the selected component is supported precisely on multiples of
\[
      \frac{Z^d-B}{Z-t}
            =Z^{d-1}+tZ^{d-2}+\cdots+t^{d-1}.
\]
Indeed this polynomial vanishes at all unselected factors, and its value at the selected root is \(d t^{d-1}\), a unit modulo \(p\). Since \(\gamma\) is a unit on the selected component, there is some \(p\)-unit residue \(a\) with
\[
                  C_j\equiv a\, t^{d-1-j}\pmod{p^2}.        \tag{2}
\]
If a nonzero integer vector \(\mathbf v=(v_0,\ldots,v_{d-1})\) satisfies \(\mathbf v\cdot\mathbf C\equiv0\bmod p^2\), equation (2) says that the nonzero algebraic integer \(\eta=\sum_j v_j\beta^{d-1-j}\) vanishes at the selected prime to depth at least two. Its nonzero norm is divisible by \(p^2\) and is bounded in magnitude by a fixed constant times \(\|\mathbf v\|^d\). Thus
\[
          \mathbf v\ne0,\ \mathbf v\cdot\mathbf C\equiv0
                    \pmod{p^2}
                 \quad\Longrightarrow\quad
                    \|\mathbf v\|\gg_{d,B}p^{2/d}.           \tag{3}
\]

Consider the rank \(d-2\) integer lattice
\[
  \Lambda_0=\{\mathbf v\in\mathbb Z^d:
                   \mathbf v\cdot\mathbf C
                   =\mathbf v\cdot S\mathbf C=0\}.
\]
It has this rank since \(\gamma\ne0\) and multiplication by \(\beta\notin\mathbb Q\) cannot carry \(\gamma\) into a rational scalar multiple of \(\gamma\). Every nonzero lattice vector has the lower bound (3). There are also **explicitly** \(d-2\) independent lattice vectors with the same upper scale. For \(j=0,\ldots,d-3\), take \(\mathbf v_j\) to be the reversed power-basis coefficient vector of \(I\rho\,\beta^j\in\mathbb Z[\beta]\). These vectors are independent because the powers \(1,\beta,\ldots,\beta^{d-3}\) are independent and \(\rho\ne0\). They have norms \(O_{d,B}(p^{2/d})\) by the embedding bounds on \(\rho\).

To see that they are actual normal vectors, for a reversed coefficient vector \(\mathbf v\) of \(\eta\in E\) the scalar product \(\mathbf v\cdot\mathbf C\) is the coefficient of \(\beta^{d-1}\) in \(\gamma\eta\). The reason is that the product before reduction has degree at most \(2d-2\), so no term of degree at least \(d\) can reduce to \(\beta^{d-1}\). Similarly \(\mathbf v\cdot S\mathbf C\) is the coefficient of \(\beta^{d-1}\) in \(\beta\gamma\eta\), i.e. the coefficient of \(\beta^{d-2}\) in \(\gamma\eta\). For \(\eta=I\rho\beta^j\) the product is \(IA p^2\beta^j\), which has both top coefficients zero for \(0\le j\le d-3\). This proves membership in \(\Lambda_0\).

Consequently **all** rank \(d-2\) successive Euclidean minima of \(\Lambda_0\) are \(\asymp_{d,B}p^{2/d}\). By Minkowski's second theorem its determinant in its real span is \(\asymp_{d,B}p^{2(d-2)/d}\), so the displayed actual normals generate a sublattice of bounded index. The two directions \(\mathbf C,S\mathbf C\) thus have a sharp actual normal scale, not just a one-sided lower bound.

## 3. Full relation lattice of the exact cofactor

Define \(\Lambda=\{\mathbf v\in\mathbb Z^d:\mathbf v\cdot\mathbf U=0\}\), rank \(d-1\). The lattice \(\Lambda_0\) is contained in \(\Lambda\) by (1). If \(\mathbf v\in\Lambda\setminus\Lambda_0\), then \(\mathbf v\cdot\mathbf C\ne0\) is an integer, because otherwise (1) forces \(\mathbf v\cdot S\mathbf C=0\). Consequently
\[
       X\le |X\mathbf v\cdot\mathbf C|
       =|\mathbf v\cdot S\mathbf C|
       \ll_{d,B}\|\mathbf v\|p^{2-2/d},
       \qquad
       \|\mathbf v\|\gg_{d,B} X p^{-2+2/d}.                   \tag{4}
\]

The coefficient gcd of \(\mathbf U\) is bounded **without** needing any cofactor prime-factor hypothesis. If \(g\) divides every coefficient of \(\delta\), then \(\delta/g\in\mathcal O_E\). Thus \(I\rho(\delta/g)=IA\alpha/g\in\mathbb Z[\beta]\). Its coefficient of \(\beta\) is \(IA/g\), which is an integer, proving \(g\mid IA\). Since \(I,A\) are bounded in our fixed field, this gives the claimed uniform bound.

The determinant of \(\Lambda\) in its real span is the Euclidean length of the primitive integer vector obtained from \(\mathbf U\): if that primitive vector is \(\mathbf U_0\), choose an integer vector with scalar product one with \(\mathbf U_0\); adjoining it to any integer basis of \(\Lambda\) gives a unimodular basis, whose height perpendicular to \(\Lambda\) is \(1/\|\mathbf U_0\|\). Therefore (1) and the bounded gcd give
\[
                   \det \Lambda\asymp_{d,B} X p^{-2/d}.
\]
If \(p\le c_0\sqrt X\) for a sufficiently small fixed \(c_0>0\), the lower bound (4) exceeds the largest among the \(d-2\) short normals just constructed. Hence the first \(d-2\) successive minima of \(\Lambda\) occur in \(\Lambda_0\), and Minkowski's second theorem for \(\Lambda\) gives the complete two-scale statement
\[
 \boxed{\quad
 \lambda_1,\ldots,\lambda_{d-2}\asymp_{d,B}p^{2/d},
       \qquad
 \lambda_{d-1}\asymp_{d,B} X p^{-2+2/d}.
 \quad}                                                        \tag{5}
\]
The cutoff is precisely the natural scale comparison \(p^{2/d}\) versus \(Xp^{-2+2/d}\). For \(d=3\) this recovers the sharp two-dimensional relation geometry of a cubic cofactor, though the elementary constructed cofactor here may differ by bounded ideal factors from the actual principal-ideal generator used in the earlier special note. For higher fixed odd prime degrees it shows that there are already \(d-2\) independent genuine short linear relations at a true square contact. A proposed universal contradiction based only on producing such short relations would therefore be using a property that actually holds at any owner.

This gives neither the existence nor the impossibility of arbitrarily large square owners, and it does not supply a linear or homogeneous profile for a generic actual owner beyond the derived normal lattice. No fixed-shift squarefree-infinitude claim follows.


## 4. Simultaneous full-depth normal lattice for an arbitrary actual square bank

The same elementary construction also works for a product of true repeated prime powers on the very same physical row, with no need for the primes to be individually large. More precisely, take any nonempty finite set of distinct odd primes \(p\) outside the fixed support of \(2dBI\), integers \(e_p\ge2\), and put
\[
                 M=\prod_p p^{e_p},\qquad M\mid2^n+c .
\]
This may be the full repeated part outside the omitted finite support. All primes and depths are actual, and the following constants are still uniform in them for fixed \(d,B\).

At each \(p\mid M\) the selected root \(t_p=-X\bmod p^{e_p}\) is simple. By Hensel decomposition and the Chinese remainder theorem, the coefficient lattice of vectors supported on just the selected components modulo their respective \(p^{e_p}\) has index \(M^{d-1}\). Minkowski supplies a nonzero \(\gamma=\sum_j C_j\beta^j\) of size \(O_{d,B}(M^{1-1/d})\) in that lattice. Its integer norm is divisible by \(M^{d-1}\), and
\[
             A=|N_E\gamma|/M^{d-1}\in\mathbb Z_{>0},
                       \qquad A\ll_{d,B}1 .
\]
All embeddings of \(\gamma\) again have size \(\asymp M^{1-1/d}\), by the upper bound and the norm lower bound.

Unlike the single sufficiently large prime case, \(A\) may share primes with \(M\). This causes only a bounded loss. At any \(p\mid M\) let \(a_p\ge0\) be the valuation of \(\gamma\) at its selected prime, and write its valuations at the unselected primes \(\mathfrak q\) as \(e_p+b_{\mathfrak q}\), with \(b_{\mathfrak q}\ge0\). Since \(p\) is unramified with the selected residue degree one, the exact norm identity gives
\[
                v_p(A)=a_p+\sum_{\mathfrak q\ne P_p}
                                       f_{\mathfrak q} b_{\mathfrak q}.
                                                               \tag{6}
\]
In particular \(a_p,b_{\mathfrak q}\le v_p(A)\), and \(\prod_{p\mid M}p^{a_p}\mid A\).

Put \(\rho=AM/\gamma\) and \(\delta=\alpha\gamma/M\). The element \(\rho\) is integral at each \(p\mid M\) by (6): its selected valuation is \(e_p+v_p(A)-a_p\ge e_p\), and each unselected valuation \(v_p(A)-b_{\mathfrak q}\ge0\). At primes outside \(M\), the rational norm factor \(A\) clears the reciprocal valuations exactly as before. The element \(\delta\) belongs to \(\mathbb Z[\beta]\) since \(\alpha\gamma\) is zero in the coefficient algebra modulo every \(p^{e_p}\). Thus
\[
 \rho\delta=A\alpha,\quad |N_E\delta|=A|N_E\alpha|/M,\quad
 \mathbf U=(X\mathbf C+S\mathbf C)/M,\quad
 \|\mathbf U\|\asymp_{d,B}X M^{-1/d}.
\]
The embedding sizes of \(\rho\) are \(\asymp M^{1/d}\), and the coordinate gcd of \(\mathbf U\) still divides \(IA\) by the coefficient-\(\beta\) argument in Section 3.

If \(\mathbf v\ne0\), \(\mathbf v\cdot\mathbf C\equiv0\bmod M\), at \(p\mid M\) one has
\(C_j\equiv a\,t_p^{d-1-j}\pmod {p^{e_p}}\) with a common scalar residue \(a\) of truncated valuation \(\min(a_p,e_p)\). Indeed the selected component is a multiple of the same quotient polynomial, whose selected value \(d t_p^{d-1}\) is a unit. Consequently \(\eta=\sum_j v_j\beta^{d-1-j}\) vanishes at the selected prime to depth at least \(\max(e_p-a_p,0)\). Its nonzero norm is divisible by
\[
         \prod_{p\mid M}p^{\max(e_p-a_p,0)}\ \ge\ M/A ,
\]
the inequality following from (6). The bounded loss in the norm lower bound therefore gives \(\|\mathbf v\|\gg_{d,B}M^{1/d}\).

As before the reversed coefficient vectors of \(I\rho\beta^j\), \(0\le j\le d-3\), give \(d-2\) independent exact normals to \(\mathbf C,S\mathbf C\), now of size \(O_{d,B}(M^{1/d})\), by the identity \(\gamma I\rho\beta^j=IA M\beta^j\). Their lattice \(\Lambda_0\) has all its successive minima \(\asymp M^{1/d}\), and the explicit normals span a bounded-index sublattice. Every independent relation to \(\mathbf U\) outside this lattice has size \(\gg X M^{-1+1/d}\), by the same nonzero integer scalar product as in (4). Since the determinant of the full relation lattice \(\Lambda\) is \(\asymp X M^{-1/d}\), whenever \(M\le c_0 X\) for a sufficiently small fixed \(c_0>0\) the resulting exact two-scale bounds are
\[
        \lambda_1,\ldots,\lambda_{d-2}\asymp_{d,B}M^{1/d},
             \qquad
        \lambda_{d-1}\asymp_{d,B}X M^{-1+1/d}.
\]
For a single prime at any actual depth \(e\ge2\) this specializes to \(M=p^e\), with constants independent of \(e\); it also handles any collection of actual repeated owners jointly. It imposes no global restriction that \(M\) is small enough for this regime, and says nothing that forces an individual owner to be absent.
