# Pointwise primitive regulator bounds for actual shifted-power kernels

23 December 2026. Proof note. **Scope:** unconditional pointwise restrictions on the entire power-free kernel of a fixed shifted power, with no prime-shape or multiplicative-order hypothesis. They remove a very high owner tail but do not exclude an isolated square of general height, and do not solve Erdős #1102.

## Statement

Fix integers \(b\ge2\), \(c\ne0\), and \(e\ge2\). Write \(N=em+u\), \(0\le u<e\), put
\[
 X=b^{m+u},\quad C=b^{(e-1)u}c,
 \qquad b^{(e-1)u}(b^N+c)=D y^e=X^e+C
\]
with \(D,y\) positive integers, \(D\) e-power-free. Only sufficiently large N are considered. For every divisor \(d\mid e\), define \(K_d=\mathbb Q(D^{1/d})\) using the positive real root and \(R_d\) its usual regulator (\(R_1=1\)). For fixed b,c,e, all constants below are effective and independent of D,N,y.

In every such actual row and every \(d\mid e\),
\[
 R_d\gg_{b,c,e} (N/\log N)^{\tau(d)-1},
 \qquad
 R_e/R_d\gg_{b,c,e}(N/\log N)^{\tau(e)-\tau(d)}.\tag{1}
\]
In fact each primitive divisor component of the unit lattice has covolume \(\gg N/\log N\) separately. Consequently, with \(a_e=2(\tau(e)-1)/(e-1)\),
\[
 D\gg_{b,c,e} \frac{N^{a_e}}{(\log N)^{2+a_e}},
 \qquad
 B^e\mid b^N+c\ \Longrightarrow B\ll_{b,c,e} b^{N/e}\frac{(\log N)^{(2+a_e)/e}}{N^{a_e/e}}.\tag{2}
\]
Here B may be any positive integer, including a prime owner; ordinary/Wieferich status is irrelevant. In particular for e=2 the actual squarefree part is \(\gg N^2/(\log N)^4\) up to the bounded parity multiplier, and every square divisor's root is \(O(b^{N/2}(\log N)^2/N)\). This is a pointwise, not density-one, statement.

## 1. Exact pure fields, norm elements, and primitive lattice

For large N, \(D\) is not a qth power for any prime q dividing e: otherwise \(D y^e\) and \(X^e\) are positive qth powers at a bounded nonzero difference C, impossible as X grows. It follows that \(\gcd(e,\{v_p(D)\}_p)=1\). If a monic proper factor of \(T^d-D\) had degree r, its integer constant coefficient would have absolute value \(D^{r/d}\), by multiplying r roots. Thus \(d\mid rv_p(D)\) for every p, forcing \(d\mid r\) by the gcd condition. Therefore \(T^d-D\) is irreducible for all \(d\mid e\), so \([K_d:\mathbb Q]=d\). This includes elimination of D=1. Set \(s=\operatorname{sgn}C\), \(\theta_d=D^{1/d}\), and for all divisors f define
\[
 \alpha_f=s(y^{e/f}\theta_f-X^{e/f})>0,\qquad \alpha_1=|C|.
\]
These are algebraic integers with absolute norms \(|C|\) in \(K_f\); the assertion follows directly from \(T^f-D\) (and is immediate for f=1). For any prime \(\ell\mid d\) and \(f\mid d\), the norm down from \(K_d\) to \(K_{d/\ell}\) applied to \(\alpha_f\) is \(\alpha_f^\ell\) if \(f\mid d/\ell\), and \(\pm\alpha_{f/\ell}\) otherwise. Indeed the extension has degree \(\ell\), with conjugations of \(\theta_d\) by all \(\ell\)th roots of unity. In the latter case \(\ell\nmid d/f\), so the factors cycle through every root of the degree-\(\ell\) binomial for \(\theta_f\).

For units in \(K_d\) use the unweighted archimedean vector \(L_d(z)=(\log|\sigma_j z|)_{j\bmod d}\), where \(\sigma_j(\theta_d)=\zeta_d^j\theta_d\). Coordinates satisfy \(v_j=v_{-j}\). The unit lattice \(\mathcal L_d\) is full in the zero-sum symmetric subspace by Dirichlet's unit theorem; its rank is \(r_d=\lfloor d/2\rfloor\), and its Euclidean covolume differs from the usual regulator by a fixed positive factor depending only on d (convert repeated complex coordinates to the standard weight-two coordinates and delete one column of the zero-sum hyperplane). We use units positive in the chosen real embedding without changing their log lattice; multiplying by -1 handles negative units. The log map on positive units is injective because roots of unity in a field with a real embedding are ±1.

For \(f\mid d\), let \(P_f\) be averaging over indices in each congruence class mod f; these are orthogonal projections onto f-periodic vectors in the symmetric space, with \(P_fP_g=P_{\gcd(f,g)}\). If \(\iota_f\) denotes periodic repetition from f to d coordinates, then for any \(z\in K_d^\times\),
\[
 P_f L_d(z)=\frac f d\,\iota_f L_f(N_{K_d/K_f}z).\tag{3}
\]
This follows from the embeddings of the binomial: the fiber over a fixed embedding of \(K_f\) consists exactly of the indices in its congruence class mod f. It is valid also at real and complex places because we use all d embeddings separately.

Define the primitive space \(H_d\) to consist of symmetric vectors orthogonal to all proper-periodic subspaces; for d>1 it lies in the zero-sum hyperplane. Put \(\mathcal L_d^{\rm prim}=\mathcal L_d\cap H_d\), with covolume \(\mathscr R_d\) measured intrinsically in \(H_d\). In e coordinates the primitive projections are \(E_f=\sum_{g\mid f}\mu(f/g)P_g\). The Fourier basis of the cyclic index group gives an orthogonal decomposition into vectors of exact character-period f, and their restrictions to the symmetric subspace preserve orthogonality. Equivalently the commuting projections and Möbius inversion give \(\sum_{f\mid e}E_f=I\). Their primitive ranks are 1 for f=2 and \(\varphi(f)/2\) for f>2.

For any \(v\in\mathcal L_e\), formula (3) shows \(eE_f v\in\iota_f\mathcal L_f\) since each summand becomes an integral multiple g of a norm-unit log vector in a subfield of \(K_f\). As it lies in the primitive space of period f, it belongs to \(\iota_f\mathcal L_f^{\rm prim}\). Also each embedded primitive unit lattice lies inside \(\mathcal L_e\). Thus
\[
 e\mathcal L_e\subseteq
 \bigoplus_{f\mid e,\ f>1}\iota_f\mathcal L_f^{\rm prim}
 \subseteq\mathcal L_e.\tag{4}
\]
The index is at most \(e^{r_e}\), in particular each primitive lattice is full rank. Euclidean scaling of the f-to-e repetition is \(\sqrt{e/f}\), so orthogonality and (4) give
\[
 R_e\asymp_e \prod_{f\mid e,\ f>1}\mathscr R_f.\tag{5}
\]
Exactly the same argument holds for each divisor d in place of e. All comparison constants depend only on the fixed degrees, not on the field.

## 2. A fixed-norm element in every primitive component

For each \(d>1\) dividing e, let
\[
 \delta_d=\prod_{f\mid d}\alpha_f^{f\mu(d/f)}\in K_d^\times.
\]
For any prime \(\ell\mid d\), the nonzero exponent factors can be paired f and \(f/\ell\), with f carrying the full \(\ell\)-adic exponent of d and \(\mu(d/f)\ne0\). Their exponents satisfy \(a_f=-\ell a_{f/\ell}\). By the norm formulas above the relative norm to \(K_{d/\ell}\) is ±1. Formula (3) then gives \(L_d(\delta_d)\in H_d\). Indeed all proper periods are contained in at least one of those maximal proper-period spaces.

The finite valuation mass is uniformly bounded:
\[
 W(\delta_d):=\sum_{\mathfrak p} |v_\mathfrak p(\delta_d)|\log N\mathfrak p
 \le\sum_{f\mid d}|f\mu(d/f)|\frac d f\log|C|
 \ll_{e,b,c}1.\tag{6}
\]
Each \(\alpha_f\) is integral and its norm in the larger field has absolute value \(|C|^{d/f}\). If \(|C|=1\) then all factors and \(\delta_d\) are units. For general C, \(\delta_d\) is a unit precisely if its finite valuations vanish; no assertion that it must be a nonunit is used.

For each embedding, \(\log|\sigma_j\alpha_f|=O_{b,c,e}(N)\) in absolute value: at the identity on \(K_f\), the difference of fth powers gives
\[
 \alpha_f=\frac{|C|}{f(X^{e/f})^{f-1}}(1+o(1)),
\]
including f=1; at any other embedding the absolute value is comparable to \(X^{e/f}\), since the phase is a fixed nontrivial root of unity. In particular \(\|L_d(\delta_d)\|=O(N)\). At the positive real embedding, using \(\sum_{f\mid d}\mu(d/f)=0\) and \(\sum_{f\mid d} f\mu(d/f)=\varphi(d)\), one has
\[
 \log\delta_d=-e\varphi(d)\log X+O_{b,c,e}(1).
\]
Hence \(\delta_d>0\) and is not a root of unity for large N.

## 3. Compress the full primitive norm-unit lattice

If \(\delta_d\) is a unit, use \(\Gamma=\mathcal L_d^{\rm prim}\) and its positive real unit preimages. Otherwise use the lattice
\[
 \Gamma=\{(L_d(\delta_d^a\varepsilon),a):a\in\mathbb Z,\quad
 \varepsilon\in\mathcal O_{K_d}^{\times},\ \varepsilon>0,\ L_d(\varepsilon)\in H_d\}
 \subset H_d\times\mathbb R.
\]
The extra exponent coordinate makes this a full lattice, even if the projected archimedean logs of the nonunit are not discrete. Its covolume is exactly \(\mathscr R_d\) because the added vector has perpendicular component 1. The map from the indicated positive real multiplicative group onto \(\Gamma\) is injective in both cases. Denote the vector of \(\delta_d\) by v. We have \(\|v\|\ll N\).

For any vector w in \(\Gamma\) with positive algebraic preimage \(\gamma\), \(h(\gamma)\ll_{b,c,e}\|w\|\). In the nonunit case explicitly
\[
 d h(\gamma)\le\sum_{j\bmod d}\log^+|\sigma_j\gamma|+|a|W(\delta_d)\le\sqrt d\|L_d(\gamma)\|+O(|a|).
\]
In the unit case the finite term is zero. There is a uniform positive lower bound on the length of all nonzero vectors: those with nonzero exponent coordinate have length at least 1; all others come from nontrivial units of bounded degree and have height bounded below by a positive effective constant depending only on e. The latter follows, for example, from finiteness of bounded-degree monic polynomials of height at most 1, excluding roots of unity (an effective finite enumeration). This lower bound converts any added fixed height floor into a constant times the vector norm.

Apply Minkowski's second theorem to the Euclidean unit ball of the lattice dimension k. Independent vectors \(w_1,\ldots,w_k\) at its successive minima satisfy \(\prod_i\|w_i\|\le(2^k/\operatorname{vol} B_k)\mathscr R_d\). Their span sublattice has index \(I\le2^k/\operatorname{vol} B_k\) by Hadamard's determinant bound. If \(\gamma_i\) are their positive preimages, Cramer's rule gives
\[
 I v=\sum_i b_i w_i,\quad b_i\in\mathbb Z,\quad
 |b_i|\le \frac{\|v\|\prod_{j\ne i}\|w_j\|}{\mathscr R_d}
 \ll_{b,c,e} N.
\]
Injectivity gives \(\delta_d^I=\prod_i\gamma_i^{b_i}\). Moreover one may choose Matveev height parameters for these numbers at any embedding in a bounded-degree containing field with \(\prod_i A_i\ll_{b,c,e}\mathscr R_d\), since the absolute logarithm of a principal complex log is at most \(\|w_i\|+\pi\), the height is bounded as above, and the uniform positive minimum absorbs the floors.

## 4. An exponentially tiny genuine complex form

Take the embedding \(\theta_d\mapsto\zeta_d\theta_d\) with \(\zeta_d\) primitive. Set \(t=(1+C/X^e)^{1/d}\), so \(t>0\), \(t\ne1\), and \(|t-1|\asymp_{b,c,e} b^{-N}\). For \(f\mid d,f>1\), the image of \(\alpha_f\) is \(sX^{e/f}((\zeta_d t)^{d/f}-1)\). Define the fixed algebraic constant and rational function
\[
 \kappa_d=|C|^{\mu(d)}\prod_{f\mid d,f>1}
 [s(\zeta_d^{d/f}-1)]^{f\mu(d/f)},\quad
 F_d(T)=\prod_{f\mid d,f>1}
 \left(\frac{(\zeta_d T)^{d/f}-1}{\zeta_d^{d/f}-1}\right)^{f\mu(d/f)}.
\]
Then the image of \(\delta_d\) equals \(\kappa_d X^{-e\mu(d)}F_d(t)\) exactly. Each denominator at T=1 is nonzero, \(F_d(1)=1\), and \(F_d\) is nonconstant: its order at \(T=\zeta_d^{-1}\) is \(\sum_{f\mid d,f>1}f\mu(d/f)=\varphi(d)-\mu(d)>0\). Thus for every bounded positive integer I, in a sufficiently small neighborhood of 1 the only root of \(F_d(T)^I=1\) is 1. Since I lies in a fixed finite set, for large N,
\[
 0<|F_d(t)^I-1|\ll_{b,c,e}b^{-N}.\tag{7}
\]

The exact multiplicative representation in Section 3 expresses \(F_d(t)^I\) as a product of the images of \(\gamma_i\) with exponents \(b_i=O(N)\), the fixed \(\kappa_d\) with exponent -I, and b with exponent \(e\mu(d)I(m+u)=O(N)\). These numbers lie in \(\mathbb Q(\theta_d,\zeta_d)\) of degree at most \(d\varphi(d)\). For complex logs take the principal branches for these factors and subtract an even integer multiple of \(\log(-1)=i\pi\) so that the sum equals the small principal log of \(F_d(t)^I\). The adjusting coefficient is \(O(N)\), since each argument has size at most \(\pi\). This gives a nonzero homogeneous linear form with absolute size \(O(b^{-N})\) and all coefficients \(O(N)\).

Use the complex-place version of Matveev, [An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314): its field is embedded in C, it allows complex logarithms, and the parameter may be the maximal absolute coefficient B* in (1.4). With bounded number of terms and degree it gives \(\log|\Lambda|\ge-O_{b,c,e}((\prod_i A_i)\log N)\), adding only fixed height parameters for b, \(\kappa_d\), and -1. Comparison with (7) yields
\[
 \mathscr R_d\gg_{b,c,e} N/\log N\quad(d>1,d\mid e).
\]
This applies also when \(|C|=1\), since then the unit-case lattice was used. No conjectural height result is involved. Equation (5) proves (1).

## 5. Power-tail corollary

The field discriminant divides the polynomial discriminant \(|\operatorname{disc}(T^e-D)|=e^e D^{e-1}\). The analytic class number formula and Louboutin's [Explicit Bounds for Residues of Dedekind Zeta Functions, Values of L-Functions at s=1, and Relative Class Numbers, Theorem 1](https://doi.org/10.1006/jnth.2000.2545) (residue bound \((\mathrm e\log |\Delta_K|/(2(e-1)))^{e-1}\)) give
\[
 h_{K_e}R_e\ll_e D^{(e-1)/2}(\log(2D))^{e-1}.
\]
Combining with (1), we obtain the useful class-number-sensitive inequality
\[
 D^{(e-1)/2}(\log(2D))^{e-1}\gg_{b,c,e} h_{K_e}(N/\log N)^{\tau(e)-1}.\tag{8}
\]
Dropping the class number, if \(D>N^{a_e+1}\) the required lower bound in (2) is automatic; otherwise \(\log(2D)\ll_e\log N\), and (8) gives the first bound of (2). For a genuine \(B^e\mid b^N+c\), necessarily \(B\mid y\), because y is the full e-power-part root of the parity-adjusted row. Hence \(D\le b^{(e-1)u}(b^N+c)/B^e\), proving the second bound. For e=2, the ordinary squarefree kernel of \(b^N+c\) differs from D by at most a bounded factor from b, since u=0 or 1. If desired the genus-theory inequality \(h_{K_2}\ge2^{\omega(D)-2}\) for real quadratic fields supplies the additional exact relation \(\sqrt D\log(2D)\gg 2^{\omega(D)}N/\log N\); this uses narrow class number at most twice ordinary and prime-discriminant factor count at least \(\omega(D)\).

The primitive decomposition improvement over the single full regulator bound is the factor \(\tau(e)-1\) in its exponent; e=2 already has one primitive component. The numerical constants can be very large, and the estimate does not touch the usual polynomial or subexponential-height square owners. In particular it is not a fixed-shift squarefree-infinitude theorem.

## 6. Arbitrary input, and why only the quadratic component needs a smooth input

The preceding primitive regulator result extends beyond shifted powers. Fix \(e\ge2\), \(C\ne0\), and suppose arbitrary growing positive integral \(X\) satisfies \(D y^e=X^e+C\), with e-power-free positive D. All of Sections 1–3 are unchanged with every \(O(N)\) replaced by \(O_{e,C}(\log X)\). For every divisor \(d>2\), it is possible to remove the rational power of X from the linear form altogether. In Section 4 take the ratio of the two embeddings with \(\zeta_d\) and \(\zeta_d^{-1}\), and let \(F(T)\) and \(\bar F(T)\) be their rational functions (complex conjugate coefficients). Their leading rational powers of X cancel. The algebraic multiplicative form becomes
\[
 \left(\frac{F(t)}{\bar F(t)}\right)^I
 =\left(\frac{\bar\kappa_d}{\kappa_d}\right)^I
 \prod_i\left(\frac{\sigma(\gamma_i)}{\bar\sigma(\gamma_i)}\right)^{b_i}.
\]
Here \(\sigma,\bar\sigma\) denote the two corresponding embeddings; the image of \(\bar\sigma\) is the complex conjugate of the first. The new ratio numbers have heights at most twice the original heights, and principal logarithms bounded in absolute value by \(\pi\) because they lie on the unit circle. Thus there is still only one height parameter per lattice vector, with product \(O_{e,C}(\mathscr R_d)\).

The function \(F/\bar F\) is nonconstant. At \(T=\zeta_d^{-1}\), the order of F is \(\varphi(d)-\mu(d)\). In the conjugate function only the f=2 factor (if \(2\mid d\)) can vanish or contribute a pole, since \((\zeta_d^{-1}T)^{d/f}=1\) at that point if and only if \(f\mid2\). Its order is then \(2\mu(d/2)\); otherwise the order is zero. The two orders differ for d=3,4,6 by direct substitution, and for every other d>2 the first is at least 3 while the absolute value of the second is at most 2. The ratio equals 1 at T=1 and is regular there. Therefore after any bounded positive power I it is still nonconstant, and a sufficiently small punctured neighborhood of 1 contains no roots of the equation \((F/\bar F)^I=1\), uniformly in the finite set of I. Its value at the actual t is nonzero after subtracting 1, and this difference is \(O_{e,C}(X^{-e})\).

Adjust logarithm branches as in Section 4; the maximal coefficient is now \(O(\log X)\). Matveev implies
\[
 \mathscr R_d\gg_{e,C}\frac{\log X}{\log\log X}\quad(d\mid e,\ d>2).
\tag{9}
\]
The quadratic primitive component \(\mathscr R_2\) has at least a positive absolute lower bound by the unit minimum. Consequently, for arbitrary X and e≥3,
\[
 R_e\gg_{e,C}\left(\frac{\log X}{\log\log X}\right)^{\tau(e)-1-\mathbf 1_{2\mid e}}.
\tag{10}
\]
The discriminant and class-number argument gives the analogous power-free kernel bound with \(a'_e=2(\tau(e)-1-\mathbf1_{2\mid e})/(e-1)\) and N replaced by \(\log X\). For odd e, this yields the entire primitive-component exponent without any restriction on X.

The quadratic component cannot obey (9) for arbitrary X: a fixed Pell field has arbitrarily large positive integral solutions of \(D y^2=X^2+C\) for many fixed norm constants C. For a fixed finite prime set S and S-smooth X, however, Section 4 applies directly after expressing X in its fixed rational prime generators, giving (9) also at d=2. More generally if the number of distinct primes in X is bounded by a fixed h, use as extra Matveev numbers those primes with parameters \(O(\log(2q))\) and coefficients \(O(\log X)\). This gives
\[
 \mathscr R_2\prod_{q\mid X}\log(2q)\gg_{e,C,h}\frac{\log X}{\log\log X}\quad(2\mid e).
\]
Thus (10) can be multiplied by the maximum of 1 and this additional lower factor for the quadratic component. No assertion that arbitrary X is smooth, or that an arbitrary square owner has a small residual kernel, is used.
