# Primitive regulators in the ratio fields of consecutive integers

23 December 2026. *Research note; no priority claim.* This is a field-structural restriction on actual power-free kernels of consecutive positive integers, including normalized shifted factorials. It does not force a lower bound on an individual kernel when the other kernel already has large prime support, and does not exclude an isolated square owner.

Let \(e\ge3\) be fixed and \(F,S\) be positive integers with \(S-F=s\in\{-1,1\}\). Write
\[
 F=A X^e,\qquad S=D y^e,
\]
with \(A,D\) positive e-power-free integers. For each \(d\mid e\), put \(L_d=\mathbb Q((D/A)^{1/d})\) using the positive real root, and let \(R_d\) be its ordinary regulator. As \(F\to\infty\), the following hold effectively and uniformly in the actual consecutive pair:
\[
 R_e\gg_e
 \frac{(\log F)^{r_e^*}}{(\log\log F)^{r_e^*-z_e}},\qquad
 r_e^*=\tau(e)-1-\mathbf1_{2\mid e},\quad
 z_e=\mathbf1_{3\mid e}+\mathbf1_{4\mid e}+\mathbf1_{6\mid e}.\tag{1}
\]
This follows componentwise: in each divisor d>2 the primitive unit lattice has covolume \(\gg_e\log F/\log\log F\), improved to \(\asymp_e\log F\) for d=3,4,6. The quadratic component, if present, is only required to have a fixed positive lower bound.

## 1. Exact fields and units

The integers F,S are coprime, so A,D are coprime. For every prime q dividing e, D/A cannot be a rational qth power. Otherwise coprimality makes A,D integer qth powers, whence F,S are both positive qth powers, and their difference 1 is impossible for large F. In particular \(\gcd(e,\{v_p(D/A)\}_p)=1\). A monic rational factor of degree r of \(T^d-D/A\) would have constant term of absolute value \((D/A)^{r/d}\), a positive rational number, forcing d to divide \(rv_p(D/A)\) for every prime p, hence d to divide r. This proves \([L_d:\mathbb Q]=d\) for every d.

For each divisor f define
\[
 \beta_f=[s(S^{1/f}-F^{1/f})]^f
        =F[s((S/F)^{1/f}-1)]^f
        \in L_f,
 \qquad \beta_1=1.
\]
Here \((S/F)^{1/f}=(D/A)^{1/f}(y/X)^{e/f}\), proving field membership. The difference of the two positive radicals is integral in their common splitting field, and is a unit there: the product of the f rotated factors \(\zeta_f^j S^{1/f}-F^{1/f}\) is \(\pm(S-F)=\pm1\), and every factor is integral. Thus the power \(\beta_f\) and its inverse are integral in \(L_f\). Its chosen real value is positive.

For any \(\ell\) prime dividing d and any f dividing d, if \(f\mid d/\ell\) then the norm of \(\beta_f\) from \(L_d\) to \(L_{d/\ell}\) is \(\beta_f^\ell\). Otherwise the conjugates in the norm rotate \((S/F)^{1/f}\) by all \(\ell\)th roots of unity, since \(\ell\nmid d/f\); therefore
\[
 N_{L_d/L_{d/\ell}}(\beta_f)=
 \pm F^\ell [(S/F)^{\ell/f}-1]^f
 =\pm\beta_{f/\ell}^\ell.
\]
This also holds for f=ℓ, since \(\beta_1=1\).

Define
\[
 \delta_d=\prod_{f\mid d}\beta_f^{\mu(d/f)}.
\]
This is a positive unit in \(L_d\), with norm \(\pm1\) to each maximal proper pure subfield: pair nonzero Möbius exponents f and f/ℓ, which are opposite, and use the displayed norm equations. Thus its archimedean log vector is primitive in the sense of the [primitive kernel regulator note, Sections 1–3](shifted-power-primitive-kernel-regulators.md): use d separate real logarithms of all embeddings, symmetric under index reversal, and orthogonal projections onto periodic subspaces by norm averaging. Since the ratio fields are pure of degree d at every divisor, exactly the same projection decomposition and bounded-index inclusions apply. Consequently
\[
 R_e\asymp_e\prod_{d\mid e,d>1}\mathscr R_d,\tag{2}
\]
where \(\mathscr R_d\) is the covolume of the primitive unit lattice in its intrinsic Euclidean metric.

At the positive real embedding, \(\log\beta_f=(1-f)\log F+O_e(1)\), including f=1. Every conjugate logarithm is \(O_e(\log F)\) in absolute value, since at nonidentity embeddings of \(L_f\), \((S/F)^{1/f}\to1\) and the rotated root is bounded away from 1. Hence \(\log\delta_d=-\varphi(d)\log F+O_e(1)\) and its log vector has length \(O_e(\log F)\); in particular it is nontrivial.

## 2. The conjugate ratio cancels the entire F factor

Fix d>2 dividing e, \(\zeta=\zeta_d\) primitive, and \(t=(S/F)^{1/d}\to1\) with \(|t-1|\asymp_e F^{-1}\), \(t\ne1\). Under the embedding indexed by ζ,
\[
 \sigma(\delta_d)=\kappa_d F^{-\mu(d)}G_d(t),\quad
 \kappa_d=\prod_{f\mid d,f>1}[s(\zeta^{d/f}-1)]^{f\mu(d/f)},\quad
 G_d(T)=\prod_{f\mid d,f>1}
 \left(\frac{(\zeta T)^{d/f}-1}{\zeta^{d/f}-1}\right)^{f\mu(d/f)}.
\]
The leading F factor is as stated since \(\sum_{f\mid d}\mu(d/f)=0\); the missing f=1 is identically 1. Conjugating the embedding gives the conjugate coefficients. The ratio \(\kappa_d/\bar\kappa_d\) is a root of unity of order dividing \(2d\). The function \(G_d/\bar G_d\) is nonconstant by its order at \(T=\zeta^{-1}\): G has order \(\varphi(d)-\mu(d)\); the conjugate function has order \(2\mu(d/2)\) when d is even and zero otherwise. These orders differ for d=3,4,6 and for all other d>2 since then \(\varphi(d)-\mu(d)\ge3\). The ratio equals 1 at T=1 and is regular there, so every bounded positive power has, in some sufficiently small punctured neighborhood, nonzero difference from 1 of size \(O_e(F^{-1})\).

Compress the primitive lattice by Minkowski's second theorem as in the [kernel note, Section 3](shifted-power-primitive-kernel-regulators.md). It has only units here, so no augmented finite-valuation coordinate is necessary. Independent vectors yield positive unit generators \(\gamma_i\), index \(I=O_e(1)\), and representation \(\delta_d^I=\prod_i\gamma_i^{b_i}\) with \(|b_i|=O_e(\log F)\). The product of their modified logarithmic height parameters is \(O_e(\mathscr R_d)\). Apply the same bound to their conjugate ratios \(\sigma(\gamma_i)/\bar\sigma(\gamma_i)\): each ratio has height at most twice the original, absolute value one, and arguments bounded by \(\pi\). The field containing these numbers has degree \(\le d\varphi(d)\), and no extra F or variable rational generator enters the normalized ratio.

The resulting nonzero tiny form of size \(O_e(F^{-1})\) is subject to [Matveev II, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314), with complex logs (adjust the branch by an \(O(\log F)\) coefficient of \(i\pi\)), bounded degree and number of factors, height product \(O_e(\mathscr R_d)\), and log coefficient bound \(O(\log\log F)\). This gives \(\mathscr R_d\gg_e\log F/\log\log F\).

When d=3,4,6 this primitive unit lattice has rank one. The preceding normalized ratio has just one unit-circle algebraic number to a power \(k=O_e(\log F/\mathscr R_d)\). Raise it by the bounded multiplier order to remove the fixed root of unity. The actual difference from 1 is still tiny and nonzero; therefore this algebraic number cannot be torsion of bounded degree. By [Voutier, Lemma 2 and proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf), the unit-circle lower bound yields
\[
 \log F\ll_e\mathscr R_d(1+\log^+(\log F/\mathscr R_d))^2,
\]
so \(\mathscr R_d\gg_e\log F\). Conversely the nontrivial actual unit has length \(O_e(\log F)\), giving \(\mathscr R_d\ll_e\log F\). The quadratic primitive lattice has its usual fixed positive unit minimum. Combining these statements with (2) proves (1).

## 3. Consecutive power-free kernels and factorial specialization

For clarity one can extract a mixed discriminant restriction. Choose an e-power-free integer P representing the positive rational class D/A modulo rational eth powers; it has prime support precisely \(\operatorname{rad}(AD)\). The field \(L_e=\mathbb Q(P^{1/e})\). For primes p not dividing e, the extension is tame: in the local splitting field, adjoining roots of unity of order e is unramified and adjoining the e-th root of the unit part of P is likewise unramified after that extension. The uniformizer factor has tame ramification index \(e/\gcd(e,v_p(P))\), so the discriminant exponent in the degree-e field is \(e-\gcd(e,v_p(P))\le e-1\) (sum the local tame different exponents over all local factors). At p dividing e, the polynomial discriminant bound \(e^eP^{e-1}\) has bounded p-adic exponent depending on e since P is e-power-free. Thus
\[
 |\Delta(L_e)|\ll_e \operatorname{rad}(AD)^{e-1}.
\]
By the same class number formula and [Louboutin residue bound](https://doi.org/10.1006/jnth.2000.2545) used in the kernel note,
\[
 \operatorname{rad}(AD)^{(e-1)/2}
 (\log(2\operatorname{rad}(AD)))^{e-1}
 \gg_e h_{L_e}\frac{(\log F)^{r_e^*}}{(\log\log F)^{r_e^*-z_e}}.
\tag{3}
\]
For instance, after dropping the class number and bounding the logarithm (if \(\operatorname{rad}(AD)\) is already larger than a fixed higher power of \(\log F\), the desired conclusion is automatic), (3) implies
\[
 \operatorname{rad}(AD)\gg_e
 \frac{(\log F)^{2r_e^*/(e-1)}}
 {(\log\log F)^{2+2(r_e^*-z_e)/(e-1)}}.
\]

For a fixed shifted factorial \(n!+c\), let \(F=n!/|c|\), \(S=F+\operatorname{sgn}c\), using sufficiently large n so F is integral. These are exactly consecutive and coprime, and their power-free kernels A,D determine the genuine normalized ratio field above. This gives (1) with \(\log F\asymp n\log n\), and in particular every cubic primitive ratio regulator satisfies \(\mathscr R_3\asymp n\log n\). An actual square or higher-power divisor of S may occur while A already has enormous smooth-prime support; neither the regulator bound nor the mixed radical inequality alone controls D independently. The result is distinct from the explicit high-rank units in the falling-factorial polynomial field: here the degree is the fixed e and the bound is on primitive components of the full maximal-order unit lattice. No fixed-shift squarefree-infinitude claim is made.

## 4. Global injectivity in primitive rank-one degrees

There is a further exact consequence for the three small degrees. For each fixed \(d\in\{3,4,6\}\), the real fields
\[
 \mathbb Q(((F+1)/F)^{1/d})
\]
are pairwise nonisomorphic over \(\mathbb Q\) for all sufficiently large distinct positive integers F (effective threshold depending only on d). We orient each consecutive pair with the smaller entry F; reversing the pair just replaces its generating radical by the inverse and does not affect the field.

Suppose two such fields are isomorphic. They can be identified as real subfields: the image of the positive radical in an isomorphism to the other real field must be the positive root of its binomial, or its negative when d is even (then changing sign gives the positive root in the same field). Thus write \(K=\mathbb Q(t_F)=\mathbb Q(t_G)\) with \(t_F=(1+1/F)^{1/d}\), \(t_G=(1+1/G)^{1/d}\). Since \(\mathbb Q(\zeta_d)\) is imaginary quadratic and K is real, adjoining \(\zeta_d\) gives degree two over K. Hence \(1,t_F,\ldots,t_F^{d-1}\) are linearly independent over \(\mathbb Q(\zeta_d)\). An embedding sending \(t_F\) to \(\zeta_dt_F\) and fixing \(\zeta_d\) is an automorphism of the splitting field; it must send \(t_G\) to \(\zeta_d^a t_G\) for some a mod d. Expanding \(t_G\) in the rational power basis of \(t_F\) then shows that it is a rational multiple of \(t_F^a\). Since \(t_G\) has degree d, \(\gcd(a,d)=1\). Reindexing embeddings by multiplication by a preserves all proper-periodic subspaces and the primitive log lattice. For d=3,4,6 the only possible a are ±1.

The primitive positive unit generator \(\varepsilon\) of this common rank-one lattice is therefore shared by the two pairs. By the proof of Section 2,
\(\delta(F)=\varepsilon^{k_F}\), \(\delta(G)=\varepsilon^{k_G}\) with both nonzero integers k bounded absolutely in terms of d (since the generator length is \(\asymp\log F\), and the actual vector is \(O(\log F)\); similarly for G). The chosen real logarithms of both deltas are negative for sufficiently large arguments, so the two k have the same sign.

For s=+1 define \(\lambda(t)\) to be the small principal angle of \((G_d(t)/\overline{G_d}(t))^{2d}\) for real t>1 close to 1. This power removes the fixed root-of-unity multiplier. The angle is real-analytic, vanishes at 1, and is not identically zero by nonconstancy of the rational function established in Section 2. Thus its first nonzero Taylor term has form \(a_0(t-1)^j\), \(a_0\ne0,j\ge1\); its sign is fixed and its absolute value strictly increasing for t>1 sufficiently close to 1.

Under the common primitive embedding indexed by \(\zeta_d\) relative to \(t_F\), the corresponding embedding for \(t_G\) is indexed by \(\zeta_d^a\). Using the multiplicative power expressions for the deltas and raising to 2d to remove torsion multipliers yields
\[
 k_G\lambda(t_F)\equiv a\,k_F\lambda(t_G)\pmod {2\pi},\qquad a=\pm1.
\]
Here a=-1 conjugates the normalized ratio and negates its principal angle. As k are bounded and the small angles tend to zero, this congruence is an equality for sufficiently large F,G. The fixed nonzero sign of the angles and the common sign of k force a=1.

The real logarithm of the actual primitive unit, viewed as a function of \(t>1\), has the exact expression
\[
 L(t)=\mu(d)\log(t^d-1)
       +\sum_{f\mid d,f>1}f\mu(d/f)\log(t^{d/f}-1),
\]
because \(F=1/(t^d-1)\). As t decreases toward 1, \(L(t)=\varphi(d)\log(t-1)+O(1)\) and \(L'(t)=\varphi(d)/(t-1)+O(1)>0\). Thus L is negative there and its absolute value is strictly decreasing with t. The common real unit power relation gives \(k_G L(t_F)=k_F L(t_G)\). Combining with the exact angle relation gives
\[
 \frac{|\lambda(t_F)|}{|L(t_F)|}=\frac{|\lambda(t_G)|}{|L(t_G)|}.
\]
But this ratio is strictly increasing with t>1 sufficiently close to 1, by the two monotonicities just proved. Hence \(t_F=t_G\), which forces F=G.

In particular the normalized factorial pairs from Section 3, for a fixed finite menu of shifts, give pairwise distinct cubic, quartic and sextic ratio fields at all sufficiently large distinct labels (rather than simply a bounded field multiplicity). Indeed the smaller entry of each pair is \(n!/|c|\) or \(n!/|c|-1\); for different indices their ratios before the ±1 offsets eventually exceed any bound from the finite normalization menu, and at a shared index different normalization magnitudes give differences tending to infinity. The two signs at the same magnitude give different smaller entries. This is global separation of the **ratio** fields, not of the shifted-factorial kernel D in isolation.
