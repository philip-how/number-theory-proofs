# Actual owner height exclusions from rational-plane profiles of its cubic prime generators

AI-assisted elementary partial theorem. This concerns the generators of the **actual selected prime and its square** in the fixed cube-root fields, not only the complementary factor. It gives direct owner-height bounds whenever a balanced generator lies in a specified rational plane, and a moving-plane quantitative version. It also identifies a sharp lattice limitation that prevents converting the general existence of a short integer relation into a generic square-owner contradiction.

## 1. Set-up and multiplication parametrization of every plane

Use the notation of [the cubic cofactor theorem](dyadic-plus3-cubic-cofactor-homogeneous-profile.md) and [fixed field class-number calculation](dyadic-plus3-relative-genus-exact-halving-rank.md). Thus \(n=3k+r\), \(r\in\{0,1,2\}\), \(F=2^n\), \(X=2^{k+r}\), \(B=3\cdot2^{2r}\), \(\beta^3=B\), \(E=\mathbb Q(\beta)\); \(N=F+3\), \(\alpha=X+\beta\), and \(N_{E/\mathbb Q}\alpha=2^{2r}N=X^3+B\). The three fixed fields have class number one. At a genuine owner \(p>3\), \(p^2\mid N\), write \(P\) for the unique prime of \(E\) over \(p\) dividing \(\alpha\), of degree one, selected by \(\beta\equiv-X\bmod P\). It is unramified, and \(\alpha\in P^2\). Choose generators \((\pi)=P\), \((\rho)=P^2\) with norms \(p,p^2\) respectively, balanced by powers of a fixed positive norm-one unit so that the absolute values of all embeddings are comparable to \(p^{1/3}\) and \(p^{2/3}\), respectively. Any such fixed-balance convention works, with constants depending on its bound and the finite field menu.

Coordinates are taken in the rational power basis \(1,\beta,\beta^2\); their denominators divide a fixed positive integer \(L\) (one may take \(L=4\)). Their heights in the usual sup norm are comparable to the embedding house by a fixed invertible interpolation matrix for each \(E\).

Every rational two-dimensional plane in \(E\) is a multiplicative translate of \(W_0=\mathbb Q+\mathbb Q\beta\). More quantitatively let \(\mathbf h=(h_0,h_1,h_2)\in\mathbb Z^3\setminus\{0\}\) be a primitive integer normal vector to any plane, of sup norm \(H\ge1\). Its equation is the dot product with the displayed rational coefficient vector. By nondegeneracy of the fixed trace pairing there is a linearly corresponding element \(\delta_{\mathbf h}\in E^\times\) such that the normal functional is \(\operatorname{Tr}(\delta_{\mathbf h}\cdot)\). In particular the plane \(W_0\) is represented by a fixed \(\delta_0\ne0\). Choose a fixed positive integer \(L_*\) large enough to clear all denominators of the bilinear map
\[
                 (\mathbf h,\gamma)\longmapsto
            \xi_{\mathbf h}\gamma,\quad
       \xi_{\mathbf h}=L_*\delta_{\mathbf h}/\delta_0
\]
in the power basis for integral \(\mathbf h\) and \(\gamma\in\mathcal O_E\); this is possible from fixed integral and rational bases and their fixed multiplication matrices. We may also take \(\xi_{\mathbf h}\in\mathcal O_E\). This nonzero element has coefficients \(O(H)\), and norm
\[
             C=N_{E/\mathbb Q}(\xi_{\mathbf h})\in\mathbb Z
                     \setminus\{0\},\qquad |C|\ll H^3.       \tag{1}
\]
For any \(\gamma\) lying in the normal plane of \(\mathbf h\), the element \(\tilde\gamma=\xi_{\mathbf h}\gamma\) belongs to \(\mathbb Z+\mathbb Z\beta\), since \(\operatorname{Tr}(\delta_0\tilde\gamma)=L_*\operatorname{Tr}(\delta_{\mathbf h}\gamma)=0\). This proves the claimed plane parametrization and controls denominators uniformly even for a moving plane.

## 2. Prime generator planes

**Theorem.** Whenever a balanced selected norm-\(p\) generator \(\pi\) lies in a rational plane of primitive integer normal height \(H\), a genuine square contact at \(p\) forces
\[
                                p\ll H^3 X.                 \tag{2}
\]
In particular, each fixed rational plane of prime-generator coefficients has no sufficiently large actual owner with \(p>C_0 F^{1/3}\), for a constant depending on the fixed plane. No restriction on the other prime factors of the row is needed.

Assume to the contrary \(p>C_2H^3X\) with a sufficiently large absolute constant. In the notation of (1), \(p\nmid C\) follows from \(|C|\ll H^3\). Since \(\tilde\pi=\xi_{\mathbf h}\pi\) lies in \(W_0\), write
\[
    \tilde\pi=a+b\beta,\qquad a,b\in\mathbb Z,\quad
      |a|,|b|\ll H p^{1/3},\qquad a^3+B b^3=Cp .
\]
The norm relation with \(p\nmid BC\) shows \(a,b\ne0\); also \(p\nmid b\), because \(P\mid a+b\beta\) would then force \(p\mid a\), contrary to the valuation one of the norm. At the selected prime, \(\xi_{\mathbf h}\) is a unit, so \(\tilde\pi\) is a uniformizer there. The defining cubic gives the exact expansion
\[
 Cp=\tilde\pi^3-3a\tilde\pi^2+3a^2\tilde\pi
            \equiv 3a^2\tilde\pi\pmod{P^2}.
\]
Since \(b\alpha=bX-a+\tilde\pi\in P^2\), we have \(bX-a=k_0p\) for some integer \(k_0\), using \(P\cap\mathbb Z=(p)\). Modulo \(P^2\), multiplication by the \(p\)-unit \(C\) in the preceding relation shows
\((3a^2 k_0+C)\tilde\pi\equiv0\bmod P^2\), hence \(3a^2 k_0+C\equiv0\bmod p\). Therefore
\[
 \begin{aligned}
 p^2&\mid 3a^2(bX-a)+Cp\\
    &=3a^2 bX-2a^3+B b^3.                                  \tag{3}
 \end{aligned}
\]
Its absolute size is \(O(H^3 p X)\). The hypothesized size of \(p\) thus makes it strictly smaller than \(p^2\), forcing exact equality to zero.

Let \(g=\gcd(a,b)>0\), \(a'=a/g,b'=b/g\). Equality in (3) gives
\(3a'^2 b'X=2a'^3-Bb'^3\). Reducing modulo \(b'\) yields \(b'\mid2\), and reducing modulo \(a'^2\) yields \(a'^2\mid B b'^3\), because \(\gcd(a',b')=1\). Hence both primitive coefficients are bounded by fixed constants. On the other hand \(g^3\mid Cp\) with \(p\nmid C\), so \(g^3\mid |C|\). The norm identity now implies
\[
        |C|p=g^3|a'^3+B b'^3|\le |C|\,O_B(1),
\]
giving bounded \(p\), a contradiction for all sufficiently large \(X\). Enlarging the absolute constant covers all remaining finite prime exceptions. This proves (2), using the genuine \(P^2\) condition, not just the tame contact.

## 3. Squared-prime generator planes

For a balanced norm-\(p^2\) generator \(\rho\) in a rational plane of normal height \(H\), the same construction gives
\[
    \tilde\rho=\xi_{\mathbf h}\rho=a+b\beta,\quad
     |a|,|b|\ll H p^{2/3},\quad a^3+B b^3=Cp^2 .
\]
Here we do not need \(p\nmid C\): the chosen element belongs to \(P^2\) regardless. Since \(a-bX\equiv\tilde\rho\bmod P^2\), and \(P\) unramified over the rational \(p\), we have
\[
                                 p^2\mid a-bX.
\]
Consequently either
\[
         H\gg p^{4/3}/X \quad\hbox{or}\quad
                     \tilde\rho=b\alpha.                   \tag{4}
\]
Indeed the difference has size \(O(H p^{2/3}X)\) and is a rational integer. In the equality branch \(b\ne0\) and
\[
                C = 2^{2r} b^3\,\frac{N}{p^2}.              \tag{5}
\]
This proves two actual owner constraints.

* For any **fixed rational plane**, the equality branch forces \(N/p^2\) to belong to a finite set of positive integers by (5), since \(C\ne0\) is fixed. For each fixed such value \(c'\), the equation \(2^n+3=c'p^2\) has only finitely many integral solutions of this dyadic form: choose one of the three residues \(r\), write \(2^n=2^r V^3\), \(V=2^k\), and use the classical Siegel theorem on the nonsingular genus-one affine equation \(c' p^2=2^r V^3+3\). (For example integral scaling puts it on a nonsingular short Weierstrass cubic with fixed coefficients.) Hence every sufficiently late actual square owner whose balanced norm-\(p^2\) generator lies in that plane satisfies
\[
                              p\ll_{\rm plane} X^{3/4}
                                  \asymp F^{1/4}.           \tag{6}
\]
This excludes genuine high owners in the fixed coefficient-plane sector, without a squarefree-cofactor or singleton assumption.
* For **moving planes** the equality branch forces \(H^3\gg N/p^2\) by (1),(5), so
\[
                   H\gg \min(p^{4/3}/X,\ X/p^{2/3}).       \tag{7}
\]
Only one rational normal direction can be in the equality branch: the exact relation \(\xi_{\mathbf h}\rho=b\alpha\) makes \(\xi_{\mathbf h}\) rationally proportional to the actual cofactor \(\Gamma=\alpha/\rho\). Conversely the rational line of normals with \(\xi_{\mathbf h}\propto\Gamma\) has the equality property, since its product with \(\rho\) belongs to \(W_0\). This uniqueness gives a precise geometric refinement rather than a generic contradiction.

## 4. Sharp minimum-scale limitation

For completeness, choose coefficient vectors of \(\rho,\Gamma\) cleared by the same bounded denominator \(L\) as in the linked cubic cofactor theorem. Their coordinate gcds are bounded by the same fixed denominator: if an integer \(g\) divides every coefficient of either \(L\rho\) or \(L\Gamma\), divide that vector by \(g\) in \(\mathbb Z[\beta]\) and multiply by the other integral power-basis element. This gives \(L^2\alpha/g\in\mathbb Z[\beta]\), whose coefficient of \(\beta\) is \(L^2/g\); hence \(g\mid L^2\). Their primitive integer coordinate-vector norms are therefore comparable to \(p^{2/3}\) and \(X/p^{2/3}\).

The exceptional equality normal in (4), reduced to primitive integer coefficients, has norm \(\asymp X/p^{2/3}\): the map from normals to \(\xi_{\mathbf h}\) is a fixed invertible rational linear map, so primitive rational coefficient heights change by bounded factors. Every independent normal of \(\rho\)'s plane relation lattice has \(H\gg p^{4/3}/X\) by (4). Thus when \(p\ge C_3 X\) with sufficiently large absolute \(C_3\), the exceptional direction is necessarily the first successive-minimum direction. The determinant of the entire rank-two integer lattice of relations annihilating \(\rho\) is the Euclidean norm of its primitive integer normal (the primitive cleared \(\rho\) coefficient vector), comparable to \(p^{2/3}\). Minkowski's second theorem in dimension two gives the sharp successive-minimum scales
\[
              \lambda_1\asymp X/p^{2/3},\qquad
              \lambda_2\asymp p^{4/3}/X .
\]
The product is exactly of the determinant's order. This is the dual counterpart to the cofactor relation scales in the linked theorem, and the equality direction explicitly recovers the actual cofactor, not an impossible relation.

For the norm-\(p\) generator, its primitive vector norm is comparable to \(p^{1/3}\) and its rank-two relation lattice has a shortest vector \(\ll p^{1/6}\) by Minkowski. Bound (2) only gives a lower bound \(\gg(p/X)^{1/3}\) for that vector's height. These are compatible throughout the elementary necessary range \(p\le\sqrt N\asymp X^{3/2}\). Thus although (2) and (6) genuinely exclude fixed-plane profiles of high actual owners, the ordinary existence of short moving linear relations cannot be treated as such a forbidden fixed profile. No unrestricted singleton or squarefree-infinitude conclusion follows.
