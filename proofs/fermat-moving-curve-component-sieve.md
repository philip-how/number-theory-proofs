# Uniform growing graph sieve with bounded arbitrary-genus parameter certificates

*AI-assisted unconditional partial result. This permits a moving algebraic curve of arbitrary genus as a certificate for a geometric off-diagonal component, provided its equations and factor certificate satisfy a slowly growing degree/height bound, over a fixed number field. It is an effective-geometry extension of the universal fixed geometric graph theorem, not a solution for arbitrary square owners.*

Fix a number field \(k\). Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) have \(d=\deg_Y P\ge2\), irreducible in \(Y\) over \(\overline{\mathbb Q(X)}(T)\). Construct from \(P\) its monic root polynomial \(Q(T,X,Z)\) by scaling \(Y\) by the original leading coefficient, and the separated monic ordered-pair polynomial \(H(T,X,W)\) as in §1 of the [growing regular graph theorem](fermat-growing-regular-graph-sieve.md). In particular its generic roots \(z_i+bz_j\) for \(i\ne j\) are distinct for an integer \(b\le d^4+1\). These constructions have polynomial degree and log-height bounds in the complexity of \(P\); all choices satisfying the separating property can be used below.

A **curve certificate** consists of the following data:
- \(A(X,V)\in\mathcal O_k[X,V]\), absolutely irreducible, monic in \(V\), of positive \(V\)-degree \(e\), such that on the smooth projective curve with geometric function field \(\overline{\mathbb Q}(X)[V]/(A)\), the nonconstant function \(X\) is not an \(m\)-th power for any integer \(m>1\). A simple geometric zero or pole of \(X\) suffices, but is not required.
- \(G_0,G_1\in\mathcal O_k[T,X,V,W]\) and \(b_0,b_1\in\mathcal O_k[X,V]\), with the \(b_i\) nonzero in \(K=k(X)[V]/(A)\), such that
\[
    H(T,X,W)= (G_0/b_0)(G_1/b_1)\quad\text{in }K[T,W].
 \tag{2}
\]
Both displayed factors are monic in \(W\) of fixed nonnegative \(W\)-degrees, with \(G_0/b_0\) of positive \(W\)-degree and irreducible in \(W\) over \(\overline K(T)\). The quotient factor may be 1. Hence \(G_0/b_0\) realizes a geometrically integral off-diagonal component after the extension \(K/\mathbb Q(X)\).

The total degree bound \(D\ge2\) is imposed on \(P,A,G_i,b_i\), not just on the original rank graph. The log-height bound \(h\ge1\) applies to all integer coefficients, and for \(\mathcal O_k\)-coefficients it means that the maximum of their absolute values under every complex embedding of \(k\), and 2, is at most \(e^h\). The separated pair polynomial resulting from \(P\) need not itself meet the bound \(D,h\); its complexity is already of polynomial type in \(D,h\) by construction. This formulation makes every needed factor identity and height assumption explicit, rather than relying on an unstated effective bound for the defining field of a generic component.

**Theorem.** There is \(\epsilon_k>0\) such that the number of prime ranks \(r\in(R,2R]\) admitting an integer \(y\) and **any** graph/curve certificate as above with
\[
                       D,h\le(\log\log R)^{\epsilon_k},
                       \qquad P(r,2^r,y)=0
\]
is at most
\[
                  O_k\left(\frac R{\log R}
                    \exp[-(\log\log R)^{\epsilon_k}]\right).
 \tag{1}
\]
Thus for actual primitive square owners (with \(y=p\)) the entire bounded-certificate moving class has summable rank exceptions and relative density zero. No genus-zero assumption is imposed on the auxiliary curve. The theorem does not cover varying constants fields or arbitrary components with no such degree/height certificate.

## 1. Uniformly good curve and component specializations

We use the same coefficient sum norm, degree/resultant estimates and effective Noether forms as in the growing regular graph proof. We show that after excluding a number of primes uniformly polynomial in \(D,h\) at each slab, there is a good smooth open subset of the reduced auxiliary curve, with nonzero parameter \(x\), supplying the required rootless \(T\)-classes.

First, the absolute irreducibility of \(A(X,V)\) has a nonzero algebraic-integer Ruppert–Gao Noether-form witness in its coefficients. The theorem of Busé–Chèze–Najib [Theorem 1](https://arxiv.org/abs/0906.2925) gives witness degree at most the square of the bivariate total degree minus one, logarithmic coefficient sum norm \(O(D^3+D^2\log D)\), and validity of the reduction for characteristic exceeding \(D(D-1)\). Hence outside primes dividing this fixed nonzero evaluated algebraic integer's nonzero rational norm and a characteristic threshold of polynomial order in \(D\), the reduced \(A\) remains absolutely irreducible with unchanged degree. If its total degree is one, monicity in \(V\) already guarantees this and a witness of 1 suffices.

The Kummer nontriviality condition is preserved with uniform complexity. Write \(F=\overline{\mathbb Q}(X)[V]/(A)\); the function \(x=X\) has map degree \([F:\overline{\mathbb Q}(X)]=e\) on the projective normalization. If \(x=z^q\) in that field for a prime \(q\), then \(e=q\deg(z)\), so \(q\mid e\). It therefore suffices to test the finitely many primes dividing \(e\). For each such \(q\), the polynomial \(A(Z^q,V)\in\mathcal O_k[Z,V]\) is absolutely irreducible. In fact base-extending the degree-\(e\) field over \(\overline{\mathbb Q}(X)\) to \(\overline{\mathbb Q}(Z)\) via \(X=Z^q\) gives, equivalently, \(F[Z]/(Z^q-x)\); this is a field because over algebraically closed constants a prime \(q\) Kummer polynomial has degree \(q\) extension unless \(x\) is a \(q\)-th power. Thus \(A(Z^q,V)\) is irreducible over \(\overline{\mathbb Q}(Z)\) in \(V\), and by monicity it is absolutely irreducible as a bivariate polynomial. Conversely, absolute irreducibility of \(A(Z^q,V)\), for an already absolutely irreducible monic \(A\), implies precisely this Kummer nontriviality via the same field tensor product.

Each such bivariate polynomial has total degree at most \(qD\le D^2\) and logarithmic coefficient sum norm bounded polynomially in \(D,h+1\). Choose one nonzero Noether witness in \(\mathcal O_k\) on its coefficient vector and take its nonzero rational integer norm. There are at most \(\log_2 e\) witnesses, each of logarithmic absolute value of the rational norm polynomial in \(D,h+1\) with fixed \(k\) by the same degree/norm bounds. Exclude the primes dividing any of them, characteristic primes dividing \(e\), and the required Noether characteristic thresholds. At every remaining prime the reductions of \(A\) and all \(A(Z^q,V)\) remain absolutely irreducible and monic in \(V\) of degree \(e\), with no inseparability in the Kummer extension since the characteristic does not divide \(q\). The same field argument therefore shows that \(x\) is not a \(q\)-th power for any prime \(q\mid e\) in the reduced geometric function field. For \(q\nmid e\) the preserved degree \(e\) of \(x\) itself rules out such a power. Consequently \(x\) is not an \(m\)-th power for any \(m>1\) after these good reductions. The total excluded-prime count for this extra test in \((L,2L]\) is \(O_k(D^C(h+1)/\log L)\) for an absolute \(C\), provided \(L\) is beyond the polynomial characteristic thresholds, as required. This avoids any assumption that the auxiliary curve has a simple zero or pole.

Next consider the root/pair specialization. The base graph monic polynomial \(Q(T,X,Z)\) is absolutely irreducible over \(\overline{\mathbb Q(X)}\) in \((T,Z)\); choose a nonzero Noether witness \(E_Q(X)\in\mathbb Z[X]\) as in the growing regular graph theorem. Choose a nonzero coefficient \(E_A(X)\in\mathbb Z[X]\), as polynomial in \(T\), of the product of the original \(Y\)-leading coefficient, the \(Z\)-discriminant of \(Q\) and the \(W\)-discriminant of \(H\). This product is nonzero because the generic pair sums are separated. Both chosen nonzero polynomials remain nonzero in \(K\), since \(X\) is transcendental over \(k\). Their degrees and logarithmic norms are polynomial in \(D,h+1\).

The entries of the coefficient vector of \(G_0(T,X,V,W)\), as a polynomial in \(T,W\), lie in \(\mathcal O_k[X,V]\). Its image in \(K[T,W]\) is absolutely irreducible over \(\overline K\) (scaling by the nonzero \(b_0\) does not affect irreducibility, and the monic \(W\)-factor is geometrically irreducible over \(\overline K(T)\)). Choose the actual bivariate degree over \(K\) and a nonzero Noether witness \(E_G(X,V)\) evaluated on the image polynomial coefficient vector. Its image in \(K\) is nonzero. The coefficient expressions of the specified total degree can be used directly; any coefficients of higher bivariate degree in the original \(G_0\) vanish modulo \(A\) identically and may be dropped, since \(A\) is monic and their coefficient identities will reduce integrally. The witness is represented by a polynomial in \(\mathcal O_k[X,V]\) of degree and logarithmic coefficient sum norm (maximum over embeddings) polynomial in \(D,h+1\). If its degree in \(T,W\) is one, use the trivial witness \(E_G=1\), since on nonzero denominator fibers the monic factor then remains linear in \(W\). The positive \(W\)-degree is preserved whenever \(b_0\ne0\).

The reduction of the factor identity (2) is exact. Clear the denominators giving
\[
    b_0 b_1 H-G_0G_1 \in (A)\subset k[X,V,T,W],
\]
since its coefficients as a polynomial in \(T,W\) vanish in \(K\). Divisibility by \(A\) in the integral polynomial ring over \(\mathcal O_k\) also holds: division by the monic polynomial \(A\) in \(V\), with coefficients in \(\mathcal O_k[X,T,W]\), yields integral quotient and remainder, and the latter is zero in the fraction field. The same argument applies to all the leading \(W\)-coefficient identities expressing monicity after division by \(b_i\), and all the identically vanishing higher \(W\) or bivariate coefficients. Hence these identities persist under all reductions. This monic auxiliary curve requirement is used to avoid a hidden specialization denominator in the component certificate.

Put
\[
        E(X,V)=X\,A_V(X,V)\,b_0(X,V)b_1(X,V)\,
                      E_Q(X)E_A(X)E_G(X,V)
                 \in\mathcal O_k[X,V].
 \tag{3}
\]
Its image in \(K\) is nonzero: all the specified factors are nonzero there and \(A_V\) is nonzero modulo \(A\) by separability in characteristic zero. Its degree and maximum conjugate logarithmic norm are bounded by an absolute polynomial in \(D,h+1\) with constants depending at most on the fixed \(k\). Because \(A\) is irreducible over \(k(X)\) and \(E\) nonzero modulo \(A\), the polynomial \(\operatorname{Res}_V(A,E)\in\mathcal O_k[X]\) is nonzero. Choose one nonzero coefficient and take its nonzero integer norm to \(\mathbb Q\) (if \(E\) has degree zero in \(V\), the same resultant argument is just a power of \(E\)). The determinant formula and the fixed field norm bound its logarithmic absolute value by \(O_k(D^C(h+1))\) for a fixed absolute \(C\), after enlarging \(C\) as necessary.

For a prime \(\ell\) completely split in \(k\), exclude the finitely many polynomial-characteristic-threshold primes and those dividing this norm or the previously identified nonzero rational integer norms of the Noether/Kummer witnesses. On a slab \((L,2L]\), if \(L\) exceeds the polynomial characteristic thresholds, the excluded prime count is
\[
                     O_k(D^C(h+1)/\log L).
 \tag{4}
\]
Choose any fixed prime of \(k\) over \(\ell\) to reduce the certificate. At every remaining \(\ell\), \(A\) remains absolutely irreducible, \(E\) remains not identically zero on it, and all the specialization assertions hold. The affine open
\[
                   U_\ell=\{(x,v): A(x,v)=0,\ E(x,v)\ne0\}
\]
is smooth because \(A_V\ne0\) there, and geometrically integral. On it \(x\ne0\). The \(U_\ell\)-points specialize \(G_0/b_0\) to a monic \(W\)-factor of the pair polynomial, by (2); it remains absolutely irreducible as a bivariate polynomial in \((T,W)\) by the nonzero Noether witness. Likewise the specialized \(Q\) is absolutely irreducible in \((T,Z)\). At each such point the nonzero coefficient \(E_A(x)\) ensures the leading/discriminant conditions fail only at polynomially many \(T\)-residues, and the pair sums are distinct away from them. Thus §3 of the growing regular graph proof (uniform plane root and pair counts, as in (5) there) shows that at least fraction \(1/(3d)\) of the reduced rank residues modulo \(\ell\) admit no root of \(P(T,x,Y)\), uniformly when \(D^{C+1}=o(\sqrt\ell)\).

## 2. Uniform point-count weights on the parameter curve

The normalization of the projective closure of the reduced plane curve \(A=0\) is a smooth projective geometrically integral curve of genus at most \((D-1)(D-2)/2\). Its preimage of \(U_\ell\) is isomorphic to \(U_\ell\) because that affine open is already smooth. The number of geometric points omitted in passing to this open is bounded by \(D(1+\deg E)\). Indeed on the normalization the projective plane hyperplane section has degree at most \(D\), the preimage of the line at infinity is contained in its support, and the homogenization of \(E\) gives a nonzero section of the pullback of \(\mathcal O(\deg E)\), with zero divisor of degree at most \(D\deg E\). Each omitted finite point of the normalization lies at such a zero; this counts branches as necessary even above singular affine points (all singular points are excluded by \(A_V\)). These degree bounds are the ordinary intersection degree on a projective integral plane curve and its finite birational normalization. Thus the genus and number of removed points are polynomially bounded in \(D\), uniformly in the coefficients and the residue field.

For \(u\in\mathbb F_\ell^\times\) put
\[
     w_\ell(u)=\#\{v\in\mathbb F_\ell:(u,v)\in U_\ell(\mathbb F_\ell)\}.
\]
Because \(A\) is monic in \(V\) of degree \(e\le D\), every fiber has at most \(D\) points, so \(0\le w_\ell(u)\le D\). For \(w_\ell(u)>0\) the preceding rootless fraction applies at \(X=u\). The trivial and nontrivial multiplicative character sums satisfy
\[
 \sum_{u\in\mathbb F_\ell^\times} w_\ell(u)\chi(u)
 =
 \begin{cases}
      \ell+O_k(D^C\sqrt\ell),& \chi=1,\\
      O_k(D^C\sqrt\ell),& \chi\ne1 .
 \end{cases}
 \tag{5}
\]
For the trivial character use the curve Weil bound and the omitted-point count. For a nontrivial character, its sum is exactly the Kummer character sum over the smooth open \(U_\ell\) with the function \(x\). As checked in §1, on the reduced geometric function field \(x\) is not an \(m\)-th power for any \(m>1\). For a character of order \(m\mid\ell-1\), the cyclic Kummer extension given by an \(m\)-th root of \(x\) has degree \(m\) (the field contains the \(m\)-th roots of unity and no prime-order power obstruction). The pullback rank-one character thus has nontrivial geometric monodromy. The rank-one sheaf is tame everywhere, and the genus and puncture count in the Grothendieck–Ogg–Shafarevich formula are bounded by \(D^{O(1)}\), uniformly over \(\chi\) of any nontrivial order dividing \(\ell-1\). The trace formula and Deligne's degree-one weight bound give (5), by exactly the argument of §1 of the [universal geometric graph sieve](fermat-universal-geometric-rank-graph-sieve.md). Its compactly supported degrees zero and two vanish because the curve is nonproper and the sheaf is geometrically nontrivial. The finite Kummer irreducibility witnesses are what guarantee this nontrivial geometric monodromy uniformly.

## 3. Uniform shared-gcd second moment

Let \(L=c\log R\) with small fixed \(c>0\), and let \(D,h\le(\log\log R)^\epsilon\). Choose primes \(\ell\in(L,2L]\) split completely in the fixed \(k\), good for the geometry above, and with \(h_\ell=\operatorname{ord}_\ell(2)>\sqrt\ell\exp[(\log\ell)^\beta]\), \(\tau(h_\ell)\le(\log L)^4\), \(\beta=1/10\). Pappalardi's unconditional density-one theorem used in the universal sieve supplies the first bound; the divisor mean supplies the second. The excluded-prime count (4) and the characteristic and local rejection thresholds are uniform and negligible because \(D,h\) are bounded powers of \(\log L\). Hence the retained prime count \(J_L\gg_k L/\log L\).

The proof now has the exact form of §§2–4 in the universal geometric sieve and the [moving rational component sieve](fermat-moving-rational-component-sieve.md). For clarity, conditional on a reduced anchor mod \(g\) where \(g\mid h_\ell\), compatible reduced anchor residues mod \(h_\ell\) number \(\varphi(h_\ell)/\varphi(g)\). Möbius inclusion-exclusion for these unit residues, with the specified congruence modulo \(g\), expresses their image under \(a\mapsto2^a\bmod\ell\) as a signed sum of at most \(\tau(h_\ell)\) multiplicative cosets, each having Fourier coefficient sum of magnitudes one. The trivial Fourier term in (5) gives mean one up to \(O(D^C/\sqrt\ell)\); the other terms give the conditional mean estimate
\[
       \mathbb E(w_\ell(2^a)\mid a\bmod g)
       =1+O_k\left(\frac{D^C\tau(h_\ell)\sqrt\ell}
                            {\varphi(h_\ell)/\varphi(g)}\right).
\]
For a pair of auxiliary primes with \(g=\gcd(h_\ell,h_{\ell'})\le G_L=\exp[\tfrac12(\log L)^\beta]\), this error is \(O_k(\exp[-c_1(\log L)^\beta])\) uniformly in the conditioned class and the certificate, by the selected orders, totient bound and \(D\le(\log L)^\epsilon\). Their two residues are conditionally independent given the common gcd residue by exact CRT. The relative fraction of pairs with gcd exceeding \(G_L\) is \(O_k((\log L)^2/G_L)\) from the same elementary predecessor gcd count as before, and their centered product is bounded by \((D+1)^2\). Therefore the mean of the anchor weights, centered at one, has second moment \(O_k(\exp[-c_2(\log L)^\beta])\), uniformly. Outside this fraction of anchors the mean is at least \(1/2\), so at least \(J_L/(2D)\) primes have a positive weight and a rootless rank fraction \(1/(3d)\ge1/(3D)\).

For \(M=\operatorname{lcm}(\ell-1)\) over the retained primes and \(J=\prod\ell\), the slab parity argument gives \((M,J)=1\) and \(MJ\le R^{1/2}\). Conditional CRT of the rank residues for the good-weight primes now bounds the surviving reduced-class fraction by
\[
             \ll_k\exp[-c_2(\log L)^\beta]
                     +\exp[-J_L/(6D^2)]
              \ll_k\exp[-c_3(\log L)^\beta].
\]
Brun–Titchmarsh over surviving classes proves a uniform per-polynomial/certificate rank count
\[
             \ll_k\frac R{\log R}
                           \exp[-c_4(\log\log R)^\beta].
\]
For each polynomial it suffices to choose one qualifying certificate, since these constants are uniform. There are at most \(\exp[O((h+1)D^3)]\) candidate integer polynomials of total degree \(D\) and coefficient log-height \(h\); this does not count certificates separately, which is unnecessary. Taking \(D,h\le(\log\log R)^{\epsilon_k}\) with sufficiently small fixed \(4\epsilon_k<\beta\) absorbs the menu size and leaves (1). The dyadic reciprocal sum converges by the integral test, as in the earlier theorem.

## 4. Scope

The effective certificate condition permits arbitrary genus at these growing degree/height scales and is strictly more general than supplying a rational-function parameter whenever a genuinely positive-genus component field is needed. The Kummer nontriviality condition means that the parameter extension has no power obstruction for any nontrivial character after good reduction; it is certified uniformly by the finitely many prime pullbacks of the auxiliary curve. No bound of the prescribed degree/height for an auxiliary curve or pair factor is forced on an arbitrary graph; no varying-field split-prime estimate is invoked. Much less is such a graph forced on an unrestricted genuine primitive square owner. The fixed dyadic squarefree-infinitude case of Erdős #1102 remains open.
