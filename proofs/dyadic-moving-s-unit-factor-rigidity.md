# Moving finite-S-unit factor rigidity for actual dyadic owners

AI-assisted partial proof, 27 December 2026. All conclusions concern actual divisibility, conditional on a specified representation. No fixed-shift squarefree-infinitude theorem.

## 1. Statement and what is new

Fix a finite set \(S\) of rational primes containing 2. A moving short \(S\)-unit representation at scale \(B_\alpha\to\infty\) means
\[
 V_\alpha=\sum_{i=1}^{t} a_{i,\alpha}u_{i,\alpha},\qquad
 u_{i,\alpha}\in\mathbb Z[S^{-1}]^\times,\quad
 a_{i,\alpha}\in\mathbb Q,\quad h(a_{i,\alpha})=o(B_\alpha),
\]
where \(t\) stays bounded and \(h(a/b)=\log\max(|a|,|b|)\) for a reduced nonzero rational \(a/b\). Zero terms may be omitted. Crucially, impose **no** a priori bound on the heights or exponents of the \(S\)-unit arguments. This permits arbitrary moving rational coefficients of subexponential height, not just a fixed Laurent polynomial or signed binary digits.

The following are unconditional.

**Theorem A (two moving factors, at every owner height).** Fix \(b_0\ge2\), a nonzero polynomial \(F\in\mathbb Q[X]\) with simple nonzero roots, and an infinite sequence of integers \(n\ge1\) and distinct primes \(p\to\infty\). Enlarge \(S\) by the primes dividing \(b_0\) and the fixed coefficients as needed. Suppose
\[
 F(b_0^n)=U V\ne0,\quad U,V\in\mathbb Q^\times,\quad v_p(U)>0,\quad v_p(V)>0.
\]
Then it is impossible for both \(U,V\) to admit moving short \(S\)-unit representations at scale \(B_\alpha=\log p\). In particular if \(p^2\mid 2^n+c\) for any fixed nonzero integer \(c\), neither pair \(p,(2^n+c)/p\) nor \(p,(2^n+c)/p^2\) can have such representations simultaneously along an unbounded sequence of primes. The second assertion also follows directly from the formal identity with \(p^2\), irrespective of whether the latter cofactor is divisible by \(p\). No height assumption \(p\ge e^{\epsilon n}\), and no bound on the \(S\)-unit arguments, is made.

**Theorem B (one moving owner at exponential height).** Fix any nonzero integer \(c\) and \(\epsilon>0\). An actual prime \(p\) with \(p^2\mid 2^n+c\) and \(\log p\ge\epsilon n\) cannot admit a moving short \(S\)-unit representation at scale \(n\) along an unbounded sequence \(n\). This applies to every exponent \(n\), not merely prime ranks.

**Theorem C (one moving cofactor at native prime ranks).** Fix \(P=2^s\), let \(r\to\infty\) range through odd primes, and put \(n=Pr\). For \(P\ne2\) take \(N=2^n+1\); for \(P=2\) take the owning Aurifeuillian limb \(N=2^r+1\pm2^{(r+1)/2}\). Suppose \(p^e\mid N\), where \(e\ge1\), \(p\) is prime, and \(\log p\ge\epsilon n\) for fixed \(\epsilon>0\). If
\[
 \log(N/p^e)\ge\eta n
\]
for fixed \(\eta>0\), then the actual quotient \(N/p^e\) cannot admit a moving short \(S\)-unit representation at scale \(n\) along such an infinite sequence. In the limb case the same statement holds for the whole-row quotient \((2^n+1)/p^e\), provided the stated positive-linear-height condition concerns the owning limb residual \(N/p^e\). There is no exact-depth requirement on \(e\). This applies to repeated native owners of arbitrary allowed heights satisfying the lower bound and residual-height condition, but also to simple prime factors.

These extend the fixed-coefficient sparse torus theorem in proofs/dyadic-square-owners-sparse-factor-torus.md. The older simultaneous theorem used Laurent's fixed-torus result, and the older one-factor theorem required a fixed Laurent representation with argument heights \(O(n)\). The coefficients here may vary with the row or owner, all \(S\)-unit terms may have arbitrary heights initially, and in Theorem A coefficients may be subpower in \(p\) even when \(p\) is only polynomial or subexponential in \(n\). Neither theorem asserts that a generic actual owner or cofactor has a short representation.

## 2. Inputs: precise moving Borel and GCD statements

We use N. Grieve and J. T.-Y. Wang, *Greatest common divisors with moving targets and consequences for linear recurrence sequences*, Trans. Amer. Math. Soc., DOI https://doi.org/10.1090/tran/8220, primary preprint https://arxiv.org/pdf/1902.09109 (v2, 10 Aug 2021).

First, Lemma 3.3 (preprint pp. 12–13): for a moving zero relation
\[
 \sum_i c_{i,\alpha}v_{i,\alpha}=0
\]
among nonzero rational \(S\)-units \(v_i\), with nonzero rational coefficients satisfying \(h(c_i)=o(h([v_1:\cdots:v_m]))\), there is a pair of distinct indices with \(h(v_i/v_j)=o(h([v_1:\cdots:v_m]))\) on an infinite subsequence. The lemma is stated on a coherent infinite subset of the coefficient maps; such a subset exists by Remark 2.4(ii), or by the usual diagonal selection over countably many rational coefficient polynomials (each vanishes either throughout the chosen tail or at only finitely many indices). Restriction to further infinite subsequences preserves coherence. All uses below can first restrict to such a subset. No nondegeneracy condition on the original sum is needed for the cited lemma, but we will use minimal nonvanishing subsums.

Second, Theorem 3.1 (preprint p. 11) and its proof, specifically equations (3.20)–(3.21), (3.35)–(3.36) (pp. 18, 21): let \(\mathbf z_\alpha=(z_{1,\alpha},\ldots,z_{d,\alpha})\) be rational \(S\)-units with \(M_\alpha=\max_i h(z_i)\to\infty\). Suppose \(f_\alpha,g_\alpha\in\mathbb Q[Z_1,\ldots,Z_d]\) are coprime for each index, with fixed positive degrees and coefficient *projective* heights \(o(M_\alpha)\). If the outside-\(S\) logarithmic gcd
\[
 \operatorname{lgcd}_S(f(\mathbf z),g(\mathbf z))
 =\sum_{\ell\notin S}\max\{0,\min(v_\ell(f(\mathbf z)),v_\ell(g(\mathbf z)))\}\log\ell
\]
is at least \(\epsilon M_\alpha\) throughout an infinite index set for some fixed \(\epsilon>0\), then on an infinite subsequence a fixed nonzero vector \(\mathbf m\in\mathbb Z^d\) satisfies \(h(\mathbf z_\alpha^{\mathbf m})=o(M_\alpha)\). This is the monomial form of the exceptional moving translates proved in the cited equations: distinct homogeneous monomials of the same degree in \((1,z_1,\ldots,z_d)\) give a nonzero difference of exponents after dropping the coordinate 1. We only use this explicit conclusion, so no ambiguity about the translation notation is needed. The GCD definition above agrees with their normalized local norms over \(\mathbb Q\), since \(-\log^- \max(|f|_\ell,|g|_\ell)=\max(0,\min(v_\ell(f),v_\ell(g)))\log\ell\). The condition at the origin is not needed for Theorem 3.1 (outside-\(S\) version); our first polynomial below also has nonzero constant term. Absolute heights \(o(M)\) of each bounded number of coefficients imply their projective height condition. We pass to a fixed-degree subsequence as needed.

## 3. A multiscale moving zero-class lemma

The following elementary reduction of Lemma 3.3 is useful because the argument heights can exceed the scale of moving coefficients by arbitrarily many orders of magnitude.

Suppose \(B_\alpha\to\infty\), rational \(S\)-units \(v_{i,\alpha}\) (a bounded finite number) and rational coefficients \(c_{i,\alpha}\) satisfy \(h(c_i)=o(B_\alpha)\) and \(\sum_i c_i v_i=0\) identically in \(\alpha\). Pass to a subsequence on which the extended real ratios \(h(v_i/v_j)/B_\alpha\) have limits in \([0,\infty]\) for each pair. Define \(i\sim j\) when that limit is 0. The triangle inequality for heights makes this an equivalence relation. Then the sum of terms in **each** equivalence class separately vanishes on a further infinite subsequence.

Proof. Merge each class into a representative \(v_i\), multiplying its coefficient by the appropriate height-\(o(B)\) ratios and adding. The merged coefficients remain of height \(o(B)\), since there are finitely many terms. If the assertion fails on infinitely many indices, pass to a subsequence where the same set of class coefficients is nonzero. Choose a smallest nonempty subset of those terms which sums to zero infinitely often (there is one, since the total sum is zero), and restrict to indices of that vanishing. Minimality and the finiteness of proper subsets allow us to discard finitely many points so that no proper nonempty subsum vanishes. There are at least two terms; for every pair in this subset, \(h(v_i/v_j)\) is bounded below by a positive constant times \(B\) eventually.

Fix one representative \(v_*\), divide all units by it, and set \(M=\max_i h(v_i/v_*)\). Then \(M\gg B\to\infty\). If \(w\) is a rational \(S\)-unit, its signed vector of rational prime valuations \((v_\ell(w))_{\ell\in S}\) has norm equivalent to \(h(w)\), with constants depending only on \(S\); the sign does not affect heights. Normalize the valuation vectors of \(v_i/v_*\) by \(M\). Pass to a subsequence with limits. There is a zero vector from \(v_*\) and at least one nonzero limiting vector because one argument achieves height \(M\). Group equal limits. Ratios within a group have height \(o(M)\), so merging again produces coefficients \(o(M)\). Each group is a proper nonempty subset of the chosen minimal zero relation, so its sum and merged coefficient are nonzero. There are at least two groups. Pairwise ratios of their representatives now have height bounded below by a positive constant times \(M\). Their projective tuple height is comparable to \(M\): it is at least each pairwise quotient height, and at most the sum of heights of all representatives divided by the first representative. This produces a zero relation of still nonzero coefficients of height \(o(M)\) among units all of whose pairwise ratios have height \(\gg M\), contradicting Lemma 3.3 after taking coherence. Thus the original height-\(o(B)\) classes all cancel on a subsequence. In fact after the preliminary convergent-ratio subsequence they must cancel eventually, since one could otherwise restart on infinitely many failures. The finite subsequence form suffices.

**Height cleanup consequence.** Suppose a moving short representation at scale \(B\) evaluates a rational \(V\) with \(h(V)=O(B)\). Delete terms summing to zero until the number of remaining terms is minimal, and by subsequence fix the pattern of retained indices. Including the term \(-V\cdot1\), there is no proper nonempty zero subsum: one not containing \(-V\) was deleted, and the complement handles any containing it. If some remaining unit heights are not \(O(B)\), take a subsequence where \(H=\max_i h(u_i)\) satisfies \(H/B\to\infty\). Now all coefficients including \(-V\) have height \(o(H)\). All \(S\)-unit ratios may be normalized by \(H\), and the zero-class lemma at scale \(H\) shows that the classes with ratio height \(o(H)\) cancel separately. One class contains the unit 1, whereas a unit achieving height \(H\) is outside that class. This contradicts the minimal zero-subsums property. Consequently the cleaned representation has \(h(u_i)=O(B)\). This step discards only actual exact-zero subsums, not approximate cancellations.

## 4. Formal Laurent compression at a chosen height scale

Let \(\mathbf x_\alpha=(x_{0,\alpha},\ldots,x_{m,\alpha})\) be finitely many rational \(S\)-units. Fix a scale \(B_\alpha\to\infty\). After diagonal subsequence selection over the countably many \(\mathbf j\in\mathbb Z^{m+1}\), all ratios \(h(\mathbf x_\alpha^{\mathbf j})/B_\alpha\) have limits in \([0,\infty]\). Put
\[
 \mathcal L=\{\mathbf j\in\mathbb Z^{m+1}:\ h(\mathbf x_\alpha^{\mathbf j})=o(B_\alpha)\}.
\]
This is a saturated integer sublattice: it is closed under addition/inverse by height inequalities, and \(h(u^k)=|k|h(u)\) gives saturation. A \(\mathbb Z\)-basis of a saturated submodule extends to a basis of the free ambient lattice (Smith normal form). Choose such a basis. The associated fixed unimodular monomial transformation gives new coordinates \((\mathbf z_\alpha,\mathbf l_\alpha)\), where low coordinates \(l\) have height \(o(B)\), and for every fixed nonzero integer exponent vector \(\mathbf m\) on high coordinates, \(h(\mathbf z_\alpha^{\mathbf m})/B_\alpha\) has a strictly positive limit (possibly infinite). The inverse transformation writes each original coordinate as a Laurent monomial in these coordinates. In particular all are \(S\)-units.

Take any bounded-degree Laurent identity among the old coordinates at the actual points, with individual rational coefficient heights \(o(B)\). Substitution of the monomial change and evaluation of only the low coordinates turns it into a bounded-support Laurent polynomial \(R_\alpha(\mathbf Z)\) with coefficient heights \(o(B)\). Here and below "bounded" means a finite fixed support after the subsequence and fixed basis choice, not dependence on \(\alpha\). If \(R_\alpha(\mathbf z_\alpha)=0\), the zero-class lemma applied to the monomials of this polynomial says their sum in each class of quotient ratios height \(o(B)\) vanishes on a further subsequence. Distinct high monomials cannot lie in the same class, by the defining property of \(\mathbf z\). After combining equal exponent monomials, all coefficients must therefore vanish on the subsequence. We have promoted equality at actual points to an exact formal identity in \(\mathbb Q[\mathbf Z^{\pm1}]\), with moving rational coefficients \(o(B)\).

If \(h(x_0)\) is not \(o(B)\), its image in the quotient lattice is nonzero. A second fixed unimodular change of the high variables sends its exponent vector to \((b,0,\ldots,0)\), where \(b>0\) is the gcd of its entries, using Smith normal form and inversion if necessary. Thus
\[
 x_0=\lambda_\alpha T_\alpha^b,\qquad h(\lambda_\alpha)=o(B),
\]
where \(\lambda\) is an \(S\)-unit in the low coordinates. The new high coordinates retain the non-small-ratio property since the change is unimodular.

## 5. Proof of Theorem A (arbitrary owner heights)

Apply section 4 at scale \(B_\alpha=\log p\) to the coordinates consisting of \(x_0=b_0^n\) and the finitely many \(S\)-unit terms representing \(U,V\) (or \(p,Q\)). The coefficient heights of these representations are \(o(B)\), and the exact numerical product relation has bounded-support Laurent expansion with coefficients still \(o(B)\). Since \(p\mid U,V\) and \(F\) fixed rational, \(\log p\ll n\) (clear its fixed denominator, and note that \(p^2\) divides the numerator for sufficiently large \(p\)). Therefore \(h(b_0^n)=n\log b_0\) is not \(o(B)\). The same bound applies directly for an actual \(p^2\mid 2^n+c\). Compression and the formal identity lemma give, at each member of an infinite subsequence,
\[
 F(\lambda_\alpha T^b)=P_\alpha(T,\mathbf Y)Q_\alpha(T,\mathbf Y)
\]
in the rational Laurent polynomial ring, where \(P_\alpha,Q_\alpha\) evaluate to \(U,V\), both have bounded support and all coefficient heights \(o(B)\), and \(\lambda_\alpha\ne0\) has height \(o(B)\).

The nonzero roots of the left side are simple: at \(T\ne0\), the substitution \(T\mapsto\lambda_\alpha T^b\) has nonzero derivative, and the nonzero roots of \(F\) are simple. Thus \(P_\alpha,Q_\alpha\) are Laurent units times coprime ordinary polynomials in \(T\) alone. Indeed the rational univariate irreducible factors corresponding to nonzero roots remain irreducible after adjoining independent invertible variables, by unique factorization and extension of the associated prime ideals. Strip a Laurent monomial from each factor, leaving coefficients unchanged up to shifting exponents. Nonunit ordinary polynomial factors have fixed degree bounds because supports were bounded. They have rational coefficients of height \(o(B)\) (these are the coefficients of \(P_\alpha,Q_\alpha\) after monomial shift; no extra scalars are needed). Since \(p\to\infty\) and \(S\) fixed, all evaluated Laurent monomials are \(p\)-units eventually. All rational coefficients have numerator and denominator of size \(e^{o(\log p)}<p\) eventually if nonzero. Hence the remaining two polynomials in \(T\) have values divisible by \(p\) at the actual rational \(S\)-unit \(T_\alpha\), and \(p\) is outside their coefficient denominators. If either polynomial is constant nonzero its height immediately contradicts this. Otherwise the nonzero resultant of the coprime univariate polynomials is a rational of height \(o(B)\), by the fixed-dimensional Sylvester determinant and elementary height inequalities. Its resultant Bézout identity is \(p\)-integral, so \(p\) divides its rational numerator. This is impossible for height \(o(\log p)\).

For \(p^2 Q=2^n+c\) and representations of \(p,Q\), use the same compression on the exact identity and obtain \(\lambda_\alpha T^b+c=P_\alpha^2Q_\alpha\). Its Laurent squarefreeness implies \(P_\alpha\) itself is a Laurent unit; its single rational coefficient has height \(o(\log p)\), so \(v_p(P_\alpha(\mathbf z))=0\), contrary to \(P_\alpha(\mathbf z)=p\). This proves the stated second case even if \(Q\) is coprime to \(p\). More generally a fixed exponent \(e\ge2\) works in place of 2.

## 6. One-factor proof via moving GCD at exponential height

For Theorem B or C use scale \(B=n\). The target represented value is \(p\) or the actual integer cofactor; its height is \(O(n)\) since \(p,Q\le2^n+|c|\) for large \(n\). Apply height cleanup from section 3. Thus the \(S\)-unit term heights are \(O(n)\) after omitting exact zero subsums. Include one additional coordinate \(x_0=2^h\), where \(h=n\) for Theorem B, \(h=r\) for Theorem C with \(P\ne2\), and \(h=(r-1)/2\) for Theorem C with \(P=2\). In each case \(h\asymp_P n\). All coordinates have heights \(O(n)\).

Compress via section 4. Here the high-coordinate heights are \(O(n)\) and \(T\) (below) has height \(\gg n\); every fixed nonzero high monomial exponent gives height \(\gg_{\mathbf m} n\). Write \(2^h=\lambda_\alpha T_\alpha^b\). Pass to an infinite subsequence with \(h\equiv h_0\bmod b,\ 0\le h_0<b\). Replace \(T_\alpha\) by the exact rational \(S\)-unit
\[
 T'_\alpha=2^{(h-h_0)/b}.
\]
Indeed \((T'_\alpha/T_\alpha)^b=\lambda_\alpha/2^{h_0}\) gives \(h(T'_\alpha/T_\alpha)=o(n)\); adjusting all occurrences of \(T\) in the moving Laurent polynomial absorbs only small-height coefficients. This new first coordinate, renamed \(T\), has logarithmic height \((h-h_0)\log2/b\asymp n\), and the other high coordinates still have \(O(n)\) heights and no fixed monomial ratio of height \(o(n)\): multiplication by fixed powers of \(T'/T\) changes the height by \(o(n)\).

The actual represented value \(V\) (owner \(p\), or cofactor) is the value of a moving bounded-support Laurent polynomial \(G_\alpha(T,\mathbf Y)\) whose individual rational coefficient heights are \(o(n)\). Multiplying by a fixed Laurent monomial in \(T,\mathbf Y\) produces an ordinary polynomial \(G'_\alpha\) with bounded degree and coefficients still \(o(n)\). Its actual value differs from \(V\) by an \(S\)-unit. This is harmless for local valuations outside \(S\).

### 6a. Fixed ordinary polynomial containing the square owner

For Theorem B, \(2^n+c=F_0(T)=2^{h_0}T^b+c\), a fixed rational polynomial with simple nonzero roots. For sufficiently large \(p\), outside the fixed coefficient denominators, leading scalars and pairwise nonzero resultants of distinct irreducible factors, its \(p\)-adic valuation lies in exactly one irreducible factor \(H(T)\). Pass to a fixed such factor on a subsequence. Choose \(H\) primitive integral by scaling a fixed rational constant. Then \(v_p(H(T))=v_p(2^n+c)\ge2\).

For Theorem C with \(P\ne2\), the full polynomial \(H(T)=2^{P h_0}T^{P b}+1\) is irreducible over \(\mathbb Q\) (up to scalar), and \(\log |H(T)|=n\log2+O(1)\). Here \(\gcd(h_0,b)=1\) for large primes \(r=h_0+bt\) since any common divisor would divide every \(r\), and \(P\) is dyadic. This follows from Capelli's binomial criterion on the radicand \(-2^{-P h_0}\): it is negative, hence not a rational square; an odd prime divisor \(q\mid Pb\) divides \(b\), and cannot divide its 2-adic valuation because \(q\nmid P h_0\). If \(4\mid Pb\), the exception \(-4\) times a rational fourth power would require \(-P h_0\equiv2\pmod4\), impossible for \(P\ge4\), or for \(P=1\) because in that case \(4\mid b\) yields \(h_0\) odd. This also covers \(b=1,h_0=0\), where any exponent primes are dyadic and the radicand is \(-1\). Reference for standard Capelli criterion: A. Schinzel, "On reducible trinomials, IV", Acta Arith. 70 (1995), p. 149, https://bibliotekanauki.pl/articles/1359644.pdf (same criterion as earlier torus note).

For Theorem C with \(P=2\), \(h=(r-1)/2\), and the actual owning limb is
\[
 H(T)=2^{2h_0+1}T^{2b}\pm2^{h_0+1}T^b+1 .
\]
It is irreducible over \(\mathbb Q\): over \(\mathbb Q(i)\) factor it into \(1+2^{h_0}(\pm1+i)T^b\) and its conjugate. The coefficient has valuation \(2h_0+1\) at the Gaussian prime \(1+i\). Because \(r=2h_0+1+2bt\) is an unbounded prime, \(\gcd(2h_0+1,b)=1\). A root of either binomial has valuation denominator \(b\), so its degree over \(\mathbb Q(i)\) is at least \(b\) and equals \(b\). Its \(b\)-th power generates \(i\) over \(\mathbb Q\), so its rational degree is \(2b\). The limb polynomials are coprime at their integer arguments: any common odd divisor divides a power of 2 by their difference. Hence the exact \(p\)-adic depth in the owning limb equals that in the full row. Also \(\log |H(T)|=r\log2+O(1)\).

### 6b. Formal divisibility forbidden by actual depth

At each index, \(H\) is irreducible over \(\mathbb Q\) and hence over the polynomial ring with the extra independent variables \(\mathbf Y\) (its quotient by \(H\) is a polynomial ring over a number field). If \(H\mid G'_\alpha\), the quotient polynomial has bounded degree and coefficients of height \(o(n)\). For instance divide as polynomial in \(T\) over \(\mathbb Q[\mathbf Y]\) by the fixed leading coefficient of \(H\); the bounded number of division steps uses fixed rational linear combinations of the original coefficients. As \(\log p\ge\epsilon n\), every nonzero quotient coefficient has numerator and denominator of size \(e^{o(n)}<p\) eventually, so is \(p\)-integral. Evaluation at the actual \(S\)-units shows \(v_p(V)=v_p(G'_\alpha(\mathbf z))\ge v_p(H(T))\). In the owner case \(V=p\), the left side is 1, the right side at least 2. In the cofactor case \(V=N/p^e\) (or whole-row quotient with owning limb \(N\)), the left side is \(v_p(H(T))-e\), strictly smaller than the right side for every \(e\ge1\). Thus formal divisibility is impossible for all sufficiently large indices. Consequently \(H,G'_\alpha\) are coprime.

### 6c. Actual logarithmic gcd lower bounds and contradiction

For Theorem B, the actual outside-\(S\) logarithmic gcd of \(H(T)\) and \(G'_\alpha(\mathbf z)\) is at least \(\log p\ge\epsilon n\), since \(p\) eventually lies outside \(S\).

For Theorem C, the actual outside-\(S\) gcd has logarithm
\[
 \operatorname{lgcd}_S(H(T),G'_\alpha(\mathbf z))
 \ge \log|H(T)|-e\log p-O_{P,S}(\log(n+2)).
\]
Indeed \(H(T)=N\) is the actual whole row or owning limb; every rational prime factor of \(N\) other than \(p\) survives in the chosen quotient, and at \(p\) exactly \(e\) copies are removed. The evaluated monomial is an \(S\)-unit. At a fixed odd prime \(\ell\in S\), the valuation of \(2^n+1\) is \(O_\ell(\log(n+2))\): if \(-1\) is not a power of 2 modulo \(\ell\) it is zero; otherwise let \(d\) be the smallest exponent with \(2^d\equiv-1\pmod\ell\), so any divisible row has \(n/d\) odd and LTE gives \(v_\ell(2^n+1)=v_\ell(2^d+1)+v_\ell(n/d)\). Each limb valuation is at most that of the product, and the prime 2 never divides. Taking the finite sum over \(S\) gives the loss above. The cofactor-height assumption makes the lower bound at least \(\eta n-O(\log n)\), hence eventually at least \((\eta/2)n\).

In either case, the lower bound is a fixed positive multiple of \(n\). If \(G'_\alpha\) is constant on infinitely many indices, its single rational coefficient has height \(o(n)\); the outside-\(S\) gcd cannot exceed the log magnitude of its numerator, contradiction. Otherwise pass to an infinite subsequence of fixed positive polynomial degree (bounded support). The polynomials \(H,G'_\alpha\) are coprime, their projective coefficient heights are \(o(n)\), and all high arguments are \(S\)-units with maximum height \(M\asymp n\). Apply the moving GCD statement in section 2 to this infinite set. The lower bound forces a fixed nonzero monomial exponent \(\mathbf m\) with height \(o(M)=o(n)\) along an infinite subset, contrary to the high-coordinate construction. This completes both proofs.

## 7. Concrete implications and limits

For example, Theorem B excludes any actual \(p\ge e^{\epsilon n}\) which is a bounded sum of terms each of the shape \(a_{i,n}b_i^{k_{i,n}}\), with fixed rational bases whose numerator and denominator primes all lie in \(S\), arbitrary integer exponents (no height restriction), and moving rational coefficients/offset of height \(o(n)\). No assumption of independence between the bases and 2 is needed. In particular a high owner cannot lie within \(e^{o(n)}\) of any fixed-base integer power times a subexponential rational multiplier, even with moving subexponential numerator/denominator and signed offset, or near any bounded multibase sum of that kind. Theorem C gives the analogous obstruction for actual cofactors at exponential native owner heights when the owning cofactor retains positive linear logarithmic height.

Theorem A is stronger at polynomial owners if both factors are so representable: with \(\log p\asymp\log n\), it still permits coefficient sizes \(n^{o(1)}\) and arbitrary exponent arguments, and prohibits the simultaneous profile. This is not an unconditional regularity theorem for actual prime factors. Arbitrary prime owners and their arbitrary dense cofactors need not admit bounded-length \(S\)-unit representations, and coefficients of height comparable to \(\log p\) or \(n\) respectively are not allowed. No unrestricted singleton square owner has been excluded.


## Optional counting corollary at smaller native heights

The height cleanup proof in section 3 works even if the initial coefficient heights are \(O(B)\), rather than \(o(B)\): on an alleged counterexample \(H/B\to\infty\), they still become \(o(H)\). It also gives a uniform \(O(B)\) bound for the cleaned units in a family satisfying uniform coefficient and value height bounds. Otherwise choose counterexamples with cleaned maximum height divided by \(B\) tending to infinity, and apply the same proof. This is qualitative; no effective uniform constant is claimed.

Fix \(P=2^s\), \(t\ge1\), finite \(S\) containing 2, and a dyad of prime ranks \(r\in[X,2X]\). Fix \(\beta>0,\delta\ge0\), and consider any actual native prime divisor \(p\) of \(2^{Pr}+1\), of any depth, with
\[
 p\le \exp(X^\beta),\qquad
 p=\sum_{i=1}^{t'}a_i u_i,\quad t'\le t,\quad
 h(a_i)\le\delta\log X,\quad u_i\in\mathbb Z[S^{-1}]^\times .
\]
Take \(B=X^\beta\) in height cleanup, so the units after discarding exact zero subsums satisfy \(h(u_i)\le C X^\beta\) uniformly (with \(C\) depending on fixed parameters and the family). For fixed coefficients the exponent vector of each remaining \(u_i\) has coordinates in an interval of length \(O(X^\beta)\).

Since \(p\) is native, \(p>2Pr\) and hence is outside \(S\) eventually; therefore \(v_\ell(p)=0\) for every \(\ell\in S\). Write \(u_i=\pm\prod_{\ell\in S}\ell^{k_{i,\ell}}\). For each \(\ell\) and fixed choice of nonzero coefficients, consider the smallest valuation among \(v_\ell(a_i)+k_{i,\ell}\). It cannot exceed zero. If it equals zero, one of the exponents is fixed as \(-v_\ell(a_i)\). If the minimum is negative, it must occur at least twice, since a unique minimum would give that negative valuation to the sum. Thus two exponents satisfy a fixed difference equation, leaving at most \(t'-1\) free exponents at this \(\ell\). In both cases there are \(O_t((X^\beta+1)^{t'-1})\) choices for the \(\ell\)-exponent tuple, uniformly in coefficients, and at most \(2^{t'}\) choices for signs. The number of rational coefficient choices is at most \(O(X^{2\delta t'})\), by counting reduced numerators and denominators of size at most \(X^\delta\). Summing \(t'\le t\), the number of possible primes is therefore
\[
 O_{P,S,t,\beta,\delta}\left(X^{\beta |S|(t-1)+2\delta t}\right).
\]
The uniform cleanup constant depends on the fixed coefficient and value height bounds, not on \(X\). Every such prime \(p\) has exact order \(2Pr\) for base 2 (nonseed native qualifier), and so determines its rank \(r\) uniquely for fixed \(P\). Consequently the exceptional prime-rank proportion tends to zero whenever \(\beta |S|(t-1)+2\delta t<1\).

For polynomial prime height \(p\le X^A\) with fixed \(A\), take \(B=\log X\) in cleanup to obtain count \(O(X^{2\delta t}(\log X)^{|S|(t-1)})\). This tends to zero relative to the prime ranks when \(2\delta t<1\); in particular coefficients of height \(o(\log X)\) give \(X^{o(1)}\) candidates. This small/intermediate-height count, complementary to Theorem B's exponential-height exclusion, works for the stated sparse owner profile alone, not for arbitrary owners. No unconditional statement in the intermediate region beyond the specific height and representation constraints is asserted.

## Positive coefficient-height threshold

For each fixed choice of parameters in Theorems A, B and C, the little-o conclusions also imply a positive (ineffective) fixed threshold for the coefficient heights divided by the relevant scale. Otherwise, for each positive integer j one could choose a sufficiently late counterexample with all coefficient heights at most 1/j of the scale, and form a diagonal sequence contradicting the theorem. This does not give an effective numerical threshold.
