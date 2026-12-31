# Actual polynomial factorial cofactor screening by fixed-resolvent semiregular splitting

31 December 2026. AI-assisted proof note. New generalization of the rough-sieved split-prime method from binomials/Kummer residuals to genuinely arbitrary polynomials with specified splitting-field structure. No arbitrary singleton exclusion.

## Statement

Fix a degree m≥2, fixed number field F (or fixed finite menu), and prime ℓ≥2. Let \(g=g_n\in\mathbf Z[T]\) be any separable degree-m polynomial, \(y_n\in\mathbf Z\), \(M_n|n!\), U_n≥1 integer, with
\[
 g_n(y_n)=U_n n!/M_n.
\tag{1}
\]
Let \(L=L_n\) be its splitting field over Q with Galois permutation group G on its distinct roots. Assume G has a normal subgroup H acting **semiregularly** (no nonidentity member fixes any root), with fixed field \(F_n=L^H\) isomorphic over Q to one of the fixed fields F. Suppose H admits a quotient cyclic of prime order ℓ, and let \(L_0/F_n\) be the corresponding cyclic subextension of L. Let \(Q_c\) be the norm of the conductor of any nontrivial finite-order Hecke character for \(L_0/F_n\).

Put \(R_g=|\operatorname{Res}(g,g')|>0\). For any fixed \(A<8t_\ell/3\), where \(\rho(t_\ell)=1/\ell\) (or without the Dickman refinement \(A<(8/3)e^{1-1/\ell}\)), no such equation exists at sufficiently large n provided
\[
 Q_c\le n^A,\qquad \log M_n+\log R_g\le\delta_{F,\ell,A}n\log n
\tag{2}
\]
for sufficiently small fixed positive δ. If \(F_n=\mathbf Q\), the stronger range \(A<4t_\ell\) holds by classical Burgess (or \(A<4e^{1-1/\ell}\) by the log-union-bound version). No bound on U_n is required. This is a pointwise obstruction for an actual value, not a density estimate.

## Local root makes the relative splitting complete

The integer resultant Bézout identity gives polynomials \(A_g(T),B_g(T)\in\mathbf Z[T]\) with
\[
 \pm R_g=A_g(T)g(T)+B_g(T)g'(T).
\]
This holds even for nonmonic g by the adjugate of its Sylvester matrix. Call rational prime q≤n bad if
\[
 v_q(n!)\le v_q(M_n)+2v_q(R_g).
\]
Otherwise (1) gives \(v_q(g(y_n))>2v_q(R_g)\). Evaluating the identity at y_n, if \(v_q(g'(y_n))>v_q(R_g)\), then both terms on the right have valuation greater than \(v_q(R_g)\), contradiction. Thus \(v_q(g(y_n))>2v_q(g'(y_n))\), and the strong Hensel criterion gives a root of g in \(\mathbf Z_q\). This needs only separability (R_g nonzero), not any assumption on reduction mod q or its index.

For a prime \(\mathfrak P\) of L above a good rational q, embed L in \(\overline{\mathbf Q}_q\) via the chosen place. Since g has a Q_q root, one of its roots under this embedding lies in Q_q; the local decomposition group \(D_{\mathfrak P}\le G\) fixes it. Semiregularity therefore implies \(D_{\mathfrak P}\cap H=\{1\}\). The relative decomposition group for L/F_n is this intersection, so all primes of F_n above good q split completely and unramified in L, and hence in \(L_0/F_n\). This works whether or not q ramifies or has degree one in F_n.

The local bad weighted budget is
\[
 \sum_{q\ {\rm bad}}\frac{\log q}{q}
 \le \frac2n\sum_{\rm bad}(v_q(M_n)+2v_q(R_g))\log q
 \le \frac2n(\log M_n+2\log R_g)
 \le4\delta_{F,\ell,A}\log n.
\]
We have used \(v_q(n!)\ge n/(2q)\). The bound does not merely assume primes dividing polynomial index/discriminant are rare; high factorial order forces actual Q_q roots except for a reciprocal-light set even at moving repeated discriminant factors.

## Analytic conclusion

Use the preceding rough-sieved Hecke cutoff argument in the **fixed** field \(F_n\simeq F\), with \(\chi\) primitive of order ℓ for the cyclic extension \(L_0/F_n\). All ℓ−1 nontrivial powers share the same conductor, since local kernels are identical. Their zero-extended average is 1 on split coprime ideals and \(-1/(\ell-1)\) otherwise coprime, 0 at conductor primes. Crucially all F-primes above each good rational q have \(\chi=1\) by the local argument, so the earlier proof applies verbatim: choose \(H_1=n^t\) with \(\max(1,3A/8)<t<t_\ell\); rough cutoff \(Y=n^\varepsilon\) deletes every prime ideal over q≤\(Y^{1/[F:\mathbf Q]}\). Remaining bad primes have arbitrarily small reciprocal mass by (2) and weighted budget, for δ chosen sufficiently small after epsilon. The level-controlled rough smooth count gives positive average-character sum of order \(g H_1\) (\(g\asymp_F1/\log Y\)). Then Yang's GL1 Burgess bound (critical line exponent 3/16), smoothing and divisor expansion at small level \(D_s=n^\eta\) bound it by
\[
 O_F(H_1^{1/2}Q_c^{3/16+\epsilon'}D_s^{1/2})=o(gH_1)
\]
since \(t>3A/8+\eta\) and small fixed epsilon'. Contradiction. All constants may depend on fixed F and ℓ; no uniform growing-resolvent claim. The log-union-bound alternative uses \(t<e^{1-1/\ell}\) instead of Dickman.

When \(F=\mathbf Q\), these characters are primitive Dirichlet of prime order ℓ. Their conductor is squarefree away from the fixed ℓ: local order-ℓ chars at q≠ℓ are tame, and conductor exponent at ℓ is bounded (e.g. ℓ-adic units modulo ℓth powers finite). Split into residue classes modulo this bounded ℓ-primary factor, whose remaining odd squarefree modulus supports arbitrary fixed r in the classical Burgess bound. The smoothed divisor-weight expansion is
\[
 O(H_1^{1-1/r} Q_c^{(r+1)/(4r^2)+\epsilon'} D_s^{1/r})=o(gH_1)
\]
for \(t>A(r+1)/(4r)+\eta\) with fixed sufficiently large r. Hence \(A<4t_\ell\). The same argument covers ℓ=2 and the bounded mod8 component.

## Actual square-owner cubic application

Fix nonzero signed c. Suppose an actual exterior prime-square divisor \(p^2|n!+c\) has cofactor \(J=f_n(Y)\) for integer cubic \(f_n\), arbitrary moving coefficients. Let
\[
 g_n(T)=p² f_n(T)-c,\qquad g_n(Y)=n!.
\]
If g_n is irreducible over Q, its splitting group is either A3 (cyclic cubic) or S3, and in either case H=A3 acts regularly on the three roots. Its fixed field is \(F_n=\mathbf Q(\sqrt{\operatorname{disc}(g_n)})\), with F_n=Q when discriminant square. Thus if the signed discriminant squareclass belongs to a fixed finite menu and cyclic cubic conductor over F_n satisfies \(Q_c\le n^A\), the theorem excludes every such actual owner at the stated A cutoffs (cubic \(t_3=e^{2/3}\); A about 5.193 for fixed quadratic resolvent, 7.790 for cyclic cubic over Q). It suffices that \(\log\max(2,p,\|f_n\|_\infty)=o(n\log n)\), because fixed-degree Sylvester determinant gives \(\log R_g=O_m(\log p+\log\max(2,\|f_n\|_\infty)+\log(2|c|))\). Reducible g is not claimed excluded by this argument; arbitrary growing resolvent fields or large conductor are not covered.

This is not restricted to near-binomial cofactors \(aY^\ell+b\): all cubic coefficients may move independently, subject to the stated fixed resolvent/conductor and logarithmic-height conditions. More generally every fixed-degree polynomial with the same semiregular-normal-subgroup and fixed-resolvent conditions is covered. It does not imply such conditions for arbitrary actual shifted-factorial cofactor representations.


## Prime-degree solvable affine specialization and exact conductor criterion

Fix an odd prime \(\ell\). Suppose \(g\) is irreducible of degree \ell, with its transitive permutation group \(G\subseteq\operatorname{AGL}(1,\ell)\). Then \(G=C_\ell\rtimes H_c\), \(C_\ell\) the normal translation subgroup (transitivity forces the unique order-\ell Sylow), \(H_c\) a subgroup of \(\mathbf F_\ell^\times\) of order \(h\mid\ell-1\). Set \(F=L^{C_\ell}\), so \([F:\mathbf Q]=h\), and E any degree-\ell root field. Translation by each nonzero element is fixed-point-free; the theorem therefore applies directly if F belongs to a fixed finite menu. This includes all solvable transitive prime-degree groups by their standard affine structure, but the explicit affine inclusion is enough.

There is an exact conductor reformulation, not merely a discriminant upper estimate. Let \(D_F,D_E\) denote absolute field discriminants and \(Q_c=N_{F/\mathbf Q}\mathfrak f(\chi)\) for any nontrivial character \(\chi\) of \(C_\ell\). Then
\[
 D_E=(D_F Q_c)^{(\ell-1)/h}.
\tag{3}
\]
Indeed the permutation representation on \(\mathbf F_\ell\) decomposes by discrete Fourier transform for the translations into trivial character plus one line for each nonzero additive frequency. \(H_c\) acts freely on these nonzero frequencies in orbits of size h; each orbit representation is \(\operatorname{Ind}_{C_\ell}^G\chi_j\) of dimension h. Thus the nontrivial part has \((\ell-1)/h\) induced summands. Every \(\chi_j\ne1\) has identical conductor ideal (local kernels identical for nonzero powers of prime order). The Artin conductor induction formula for \(\operatorname{Ind}_{G_F}^{G_\mathbf Q}\chi_j\) is \(D_F^{\dim\chi_j} N_{F/\mathbf Q}\mathfrak f(\chi_j)=D_F Q_c\), while the Artin conductor of the full transitive permutation representation is \(D_E\) by conductor-discriminant. Multiplying conductors gives (3).

Consequently the hypothesis \(Q_c\le n^A\) can equivalently be expressed via \(D_E\le (D_F n^A)^{(\ell-1)/h}\); for fixed F the factor \(D_F^{(\ell-1)/h}\) is harmless. This uses the root-field discriminant, not an arbitrary polynomial's discriminant. A sufficient explicit upper bound is
\[
D_E\le |a_\ell|^{(\ell-1)(\ell-2)}|\operatorname{disc}(g)|,
\]
where \(a_\ell\) is g's leading coefficient: \(\beta=a_\ell\alpha\) for a root \(\alpha\) is integral, with monic minimal polynomial obtained by multiplying \(g(T/a_\ell)\) by \(a_\ell^{\ell-1}\). Its discriminant is exactly the displayed expression with signs ignored, and field discriminant divides the monic order discriminant. This may be crude when the index is large.

Another sufficient condition for the conductor cutoff is \(\operatorname{rad}(R_g)\le c_{F,\ell} n^{A/h}\), for a sufficiently small fixed c or fixed slack in exponent. Outside primes dividing \(R_g=\lvert\operatorname{Res}(g,g')\rvert\) the leading coefficient is a unit and reduction separable, so the splitting field is unramified. At rational primes other than \ell, the relative cyclic \ell-extension is tame with local conductor exponent at most1. At the places of fixed F over \ell, its conductor exponent is uniformly bounded (finite local \ell-power classes / bounded exponent of local cyclic \ell-extensions). Therefore
\[
 Q_c\ll_{F,\ell}\operatorname{rad}(R_g)^h.
\tag{4}
\]
One may similarly use \(\operatorname{rad}(D_E)\) because the splitting field of the root field is unramified wherever the root field is unramified. Equations (3),(4) supply explicit alternative hypotheses; no requirement that they automatically hold for arbitrary moving coefficients.

### Actual exterior prime local condition

For \(g(T)=p² f(T)-c\) with \(\deg f=\ell\) odd prime, fixed c≠0, exterior p>n, and leading coefficient of f a p-unit, assume p large (so p∤c and p≠\ell). All nonconstant coefficients have p-valuation ≥2, the leading coefficient exactly2, and constant term a p-unit. The Newton polygon is a single slope \(+2/\ell\), so all roots have valuation \(-2/\ell\). Any rational Q_p irreducible factor must have degree divisible by \ell (its constant coefficient valuation of its monic normalization is degree times \(-2/\ell\), integral), hence g is irreducible over Q_p, and the root field is totally ramified of degree \ell by the denominator of the valuation. It is tame, with local discriminant exponent \ell−1.

If F is fixed and p sufficiently large, p is unramified in F. Thus inertia in L/Q lies in the translation subgroup \(C_\ell\); its action on roots is transitive of order divisible by \ell (total ramification in the root field), hence inertia equals \(C_\ell\). In the relative cyclic extension L/F every prime over p is tamely fully ramified, since L/Q is Galois, so \(p^h|Q_c\), consistent with (3). The arithmetic Frobenius of the local decomposition group modulo inertia acts on tame cyclic inertia by \(\tau\mapsto\tau^p\) (standard tame local-field presentation). Under the canonical affine action embedding \(G/C_\ell=H_c\subseteq \mathbf F_\ell^\times\), this means
\[
 \iota(\operatorname{Frob}_p(F/\mathbf Q))=p\bmod\ell.
\tag{5}
\]
Here \(\iota\) is the conjugation action on translation kernel; it is well-defined on the quotient, and arithmetic Frobenius convention is used. As F/Q is abelian, the element is independent of prime above p. In particular \(p\bmod\ell\in H_c\), the residue degree in F equals \(\operatorname{ord}_\ell(p)\), and if F=Q, then \(p\equiv1\bmod\ell\). This is a genuine necessary local prime split condition for the stated polynomial family (independent of the global factorial argument); no such condition is asserted for arbitrary polynomials outside this affine-resolvent class. The conductor cap also necessarily gives \(p\le n^{A/h}\).

## Semiregular quotient actually suffices; general derangement subgroup

Normality of H in G and semiregularity of every nonidentity H member can both be weakened. Suppose any subgroup \(H\le G\) has normal \(K\triangleleft H\) with \(H/K\simeq C_\ell\), and every element of \(H\setminus K\) is fixed-point-free on the roots. Put \(F=L^H\), \(L_0=L^K\). Then \(L_0/F\) is cyclic of prime degree (whether or not F/Q Galois). At any good rational q, as before the full decomposition group D fixes a root, so \(D\cap H\subseteq K\). Its image in H/K is trivial; this is exactly the relative decomposition group in \(L_0/F\). Hence every prime of F above good q splits there and the analytic proof is unchanged, provided F belongs to the same fixed finite menu and its cyclic conductor satisfies the cap. We do not assume a polynomial discriminant bound implies a fixed F.

For any transitive G of degree>1, the Fein–Kantor–Schacher prime-power derangement theorem ([Relative Brauer groups II, 1981](https://doi.org/10.1515/crll.1981.328.39)) furnishes a derangement g of order \(\ell^s\) for some prime ℓ. Take \(H=\langle g\rangle\), \(K=\langle g^\ell\rangle\). Each member \(g^a\) outside K has \(\gcd(a,\ell)=1\), so has exactly the same cycle lengths as g and is also a derangement. The quotient condition holds. This supplies a formal cyclic relative field for every irreducible polynomial, but **does not ensure its base field F remains fixed as n varies**; therefore the theorem only restricts sequences in which an admissible such subfield lies in a fixed menu and the conductor/log-height conditions hold. In particular it is not a global theorem excluding arbitrary irreducible cofactor polynomials or arbitrary square owners.
